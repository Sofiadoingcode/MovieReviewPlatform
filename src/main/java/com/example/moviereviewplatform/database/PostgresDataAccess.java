package com.example.moviereviewplatform.database;

import com.example.moviereviewplatform.dto.CreateMovieRequest;
import com.example.moviereviewplatform.dto.PageResponse;
import com.example.moviereviewplatform.dto.ReviewResponse;
import com.example.moviereviewplatform.dto.SubscriptionPlanDto;
import com.example.moviereviewplatform.dto.UserSubscriptionDto;
import com.example.moviereviewplatform.dto.WatchlistMovieResponse;
import com.example.moviereviewplatform.dto.WatchlistResponse;
import com.example.moviereviewplatform.dto.WatchlistDetailResponse;
import com.example.moviereviewplatform.dto.WatchlistEntryResponse;
import com.example.moviereviewplatform.dto.WatchlistSummaryResponse;
import com.example.moviereviewplatform.entity.Actor;
import com.example.moviereviewplatform.entity.Creator;
import com.example.moviereviewplatform.entity.Movie;
import com.example.moviereviewplatform.entity.MovieAiSummary;
import com.example.moviereviewplatform.entity.Review;
import com.example.moviereviewplatform.entity.SubscriptionPlan;
import com.example.moviereviewplatform.entity.SubscriptionStatus;
import com.example.moviereviewplatform.entity.User;
import com.example.moviereviewplatform.entity.UserSubscription;
import com.example.moviereviewplatform.entity.Watchlist;
import com.example.moviereviewplatform.entity.WatchlistMovie;
import com.example.moviereviewplatform.entity.WatchlistMovieId;
import com.example.moviereviewplatform.repository.MovieAiSummaryRepository;
import com.example.moviereviewplatform.repository.MovieRepository;
import com.example.moviereviewplatform.repository.ReviewRepository;
import com.example.moviereviewplatform.repository.SubscriptionPlanRepository;
import com.example.moviereviewplatform.repository.UserRepository;
import com.example.moviereviewplatform.repository.UserSubscriptionRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import java.time.LocalDateTime;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
@Transactional(readOnly = true)
public class PostgresDataAccess implements DataAccess {
    // EXISTS matches related names without duplicating movies in search results.
    private static final String SEARCH_CONDITION = """
            lower(m.title) like lower(concat('%', :keyword, '%')) escape '!'
            or lower(m.description) like lower(concat('%', :keyword, '%')) escape '!'
            or exists (select a.id from Movie candidate join candidate.actors a
                       where candidate.id = m.id
                         and lower(a.name) like lower(concat('%', :keyword, '%')) escape '!')
            or exists (select c.id from Movie candidate join candidate.creators c
                       where candidate.id = m.id
                         and lower(c.name) like lower(concat('%', :keyword, '%')) escape '!')
            or exists (select g.id from Movie candidate join candidate.genres g
                       where candidate.id = m.id
                         and lower(g.name) like lower(concat('%', :keyword, '%')) escape '!')
            """;
    private static final Comparator<Person> BY_NAME = Comparator.comparing(Person::name).thenComparing(Person::id);

    @PersistenceContext
    private EntityManager em;

    private final MovieRepository movies;
    private final MovieAiSummaryRepository summaries;
    private final ReviewRepository reviews;
    private final UserRepository users;
    private final SubscriptionPlanRepository plans;
    private final UserSubscriptionRepository subscriptions;
    private final JdbcTemplate jdbc;

    public PostgresDataAccess(MovieRepository movies, MovieAiSummaryRepository summaries,
                              ReviewRepository reviews, UserRepository users,
                              SubscriptionPlanRepository plans, UserSubscriptionRepository subscriptions,
                              JdbcTemplate jdbc) {
        this.movies = movies;
        this.summaries = summaries;
        this.reviews = reviews;
        this.users = users;
        this.plans = plans;
        this.subscriptions = subscriptions;
        this.jdbc = jdbc;
    }

    @Override
    public DatabaseType type() {
        return DatabaseType.postgres;
    }

    @Override
    public PageResponse<MovieSummary> findMovies(String keyword, int page, int size) {
        boolean filtered = keyword != null && !keyword.isBlank();
        String where = filtered ? " where " + SEARCH_CONDITION : "";
        TypedQuery<Long> countQuery = em.createQuery("select count(m) from Movie m" + where, Long.class);
        TypedQuery<Movie> movieQuery = em.createQuery("select m from Movie m" + where + " order by m.id", Movie.class);
        if (filtered) {
            String value = keyword.strip().replace("!", "!!").replace("%", "!%").replace("_", "!_");
            countQuery.setParameter("keyword", value);
            movieQuery.setParameter("keyword", value);
        }
        List<MovieSummary> content = movieQuery.setFirstResult(page * size).setMaxResults(size)
                .getResultList().stream().map(PostgresDataAccess::toSummary).toList();
        return PageResponse.of(content, page, size, countQuery.getSingleResult());
    }

    @Override
    public Optional<MovieDetails> findMovie(int movieId) {
        return Optional.ofNullable(em.find(Movie.class, movieId))
                .map(movie -> toDetails(movie, summaryOf(movieId)));
    }

    private String summaryOf(int movieId) {
        return summaries.findByMovieId(movieId).map(MovieAiSummary::getSummary).orElse(null);
    }

    @Override
    public boolean movieExists(int movieId) {
        return movies.existsById(movieId);
    }

    @Override
    public Optional<AverageRating> findAverageRating(int movieId) {
        return jdbc.query("""
                SELECT id, moviereview.calculateRatingOnMovie(id) AS average_rating
                FROM moviereview.movies WHERE id = ?
                """, (rs, rowNum) -> new AverageRating(rs.getInt("id"), rs.getBigDecimal("average_rating")), movieId)
                .stream().findFirst();
    }

    @Override
    @Transactional
    public MovieDetails createMovie(CreateMovieRequest request) {
        Movie movie = new Movie();
        movie.setTitle(request.title());
        movie.setReleaseYear(request.releaseYear());
        movie.setDescription(request.description());
        movie.setPosterUrl(request.posterUrl());
        movie.setTrailerUrl(request.trailerUrl());
        movie.setDurationMinutes(request.durationMinutes());
        return toDetails(movies.saveAndFlush(movie), null);
    }

    @Override
    @Transactional
    public boolean saveAiSummary(int movieId, String summary, String model) {
        Movie movie = em.find(Movie.class, movieId);
        if (movie == null) {
            return false;
        }
        MovieAiSummary stored = summaries.findByMovieId(movieId).orElseGet(MovieAiSummary::new);
        stored.setMovie(movie);
        stored.setSummary(summary);
        stored.setModel(model);
        summaries.saveAndFlush(stored);
        return true;
    }

    @Override
    @Transactional
    public boolean deleteMovie(int movieId) {
        Movie movie = em.find(Movie.class, movieId);
        if (movie == null) {
            return false;
        }
        em.remove(movie);
        return true;
    }

    @Override
    public Optional<Person> findActor(int actorId) {
        return Optional.ofNullable(em.find(Actor.class, actorId))
                .map(a -> new Person(a.getId(), a.getName(), a.getImageUrl()));
    }

    @Override
    public List<MovieSummary> findActorMovies(int actorId) {
        return moviesJoinedOn("m.actors", actorId);
    }

    @Override
    public Optional<Person> findCreator(int creatorId) {
        return Optional.ofNullable(em.find(Creator.class, creatorId))
                .map(c -> new Person(c.getId(), c.getName(), c.getImageUrl()));
    }

    @Override
    public List<MovieSummary> findCreatorMovies(int creatorId) {
        return moviesJoinedOn("m.creators", creatorId);
    }

    private List<MovieSummary> moviesJoinedOn(String join, int personId) {
        return em.createQuery("select m from Movie m join " + join + " p where p.id = :id order by m.id", Movie.class)
                .setParameter("id", personId)
                .getResultList().stream()
                .map(PostgresDataAccess::toSummary)
                .toList();
    }

    @Override
    public PageResponse<MovieReview> findReviews(int movieId, int page, int size) {
        long total = em.createQuery("select count(r) from Review r where r.movie.id = :movieId", Long.class)
                .setParameter("movieId", movieId)
                .getSingleResult();
        List<MovieReview> content = em.createQuery("""
                        select r from Review r join fetch r.user
                        where r.movie.id = :movieId order by r.createdAt desc, r.id desc
                        """, Review.class)
                .setParameter("movieId", movieId)
                .setFirstResult(page * size)
                .setMaxResults(size)
                .getResultList().stream()
                .map(r -> new MovieReview(r.getId(), r.getUser().getId(), r.getUser().getUsername(),
                        r.getRating(), r.getText(), r.getCreatedAt(), r.getUpdatedAt()))
                .toList();
        return PageResponse.of(content, page, size, total);
    }

    @Override
    public Optional<ReviewResponse> findReview(int movieId, int reviewId) {
        return reviews.findById(reviewId)
                .filter(review -> review.getMovie().getId() == movieId)
                .map(PostgresDataAccess::toResponse);
    }

    @Override
    public boolean reviewExists(int userId, int movieId) {
        return reviews.existsByUserIdAndMovieId(userId, movieId);
    }

    @Override
    @Transactional
    public ReviewResponse createReview(int userId, int movieId, int rating, String text) {
        Review review = new Review();
        review.setUser(em.getReference(User.class, userId));
        review.setMovie(em.getReference(Movie.class, movieId));
        review.setRating(rating);
        review.setText(text);
        return toResponse(reviews.saveAndFlush(review));
    }

    @Override
    public Optional<UserAccount> findUser(int userId) {
        return users.findById(userId).map(PostgresDataAccess::toAccount);
    }

    @Override
    public Optional<UserAccount> findUserByUsername(String username) {
        return users.findByUsername(username).map(PostgresDataAccess::toAccount);
    }

    @Override
    public boolean usernameExists(String username) {
        return users.existsByUsername(username);
    }

    @Override
    @Transactional
    public UserAccount createUser(String username, String passwordHash) {
        User user = new User();
        user.setUsername(username);
        user.setPasswordHash(passwordHash);
        return toAccount(users.saveAndFlush(user));
    }

    @Override
    @Transactional
    public UserAccount updateUser(int userId, String username, String passwordHash) {
        User user = users.findById(userId).orElseThrow();
        user.setUsername(username);
        user.setPasswordHash(passwordHash);
        return toAccount(users.saveAndFlush(user));
    }

    @Override
    @Transactional
    public boolean deleteUser(int userId) {
        if (!users.existsById(userId)) {
            return false;
        }
        users.deleteById(userId);
        return true;
    }

    @Override
    public List<SubscriptionPlanDto> findPlans() {
        return plans.findAll(Sort.by("id")).stream().map(SubscriptionPlanDto::new).toList();
    }

    @Override
    public Optional<SubscriptionPlanDto> findPlan(int planId) {
        return plans.findById(planId).map(SubscriptionPlanDto::new);
    }

    @Override
    @Transactional
    public UserSubscriptionDto createSubscription(int userId, int planId, LocalDateTime startedAt,
                                                  LocalDateTime expiresAt, SubscriptionStatus status) {
        UserSubscription subscription = new UserSubscription();
        subscription.setUser(em.getReference(User.class, userId));
        subscription.setPlan(em.find(SubscriptionPlan.class, planId));
        subscription.setStartedAt(startedAt);
        subscription.setExpiresAt(expiresAt);
        subscription.setStatus(status);
        return new UserSubscriptionDto(subscriptions.saveAndFlush(subscription));
    }

    @Override
    public List<UserSubscriptionDto> findSubscriptions(int userId, SubscriptionStatus status) {
        return em.createQuery("""
                        select s from UserSubscription s join fetch s.plan
                        where s.user.id = :userId and (:status is null or s.status = :status)
                        order by s.startedAt desc, s.id desc
                        """, UserSubscription.class)
                .setParameter("userId", userId)
                .setParameter("status", status)
                .getResultList().stream()
                .map(UserSubscriptionDto::new)
                .toList();
    }

    @Override
    public Optional<UserSubscriptionDto> findSubscription(int userId, int subscriptionId) {
        return subscriptions.findById(subscriptionId)
                .filter(s -> s.getUser().getId() == userId)
                .map(UserSubscriptionDto::new);
    }

    @Override
    public Optional<Integer> findWatchlistOwnerId(int watchlistId) {
        return Optional.ofNullable(em.find(Watchlist.class, watchlistId)).map(w -> w.getUser().getId());
    }

    @Override
    public boolean watchlistContains(int watchlistId, int movieId) {
        return em.find(WatchlistMovie.class, new WatchlistMovieId(watchlistId, movieId)) != null;
    }

    @Override
    @Transactional
    public WatchlistMovieResponse addMovieToWatchlist(int watchlistId, int movieId) {
        WatchlistMovie entry = new WatchlistMovie();
        entry.setWatchlist(em.getReference(Watchlist.class, watchlistId));
        entry.setMovie(em.getReference(Movie.class, movieId));
        em.persist(entry);
        em.flush();
        return new WatchlistMovieResponse(watchlistId, movieId, entry.getAddedAt());
    }

    @Override
    @Transactional
    public boolean removeMovieFromWatchlist(int watchlistId, int movieId) {
        return em.createQuery("""
                        delete from WatchlistMovie e
                        where e.id.watchlistId = :watchlistId and e.id.movieId = :movieId
                        """)
                .setParameter("watchlistId", watchlistId)
                .setParameter("movieId", movieId)
                .executeUpdate() > 0;
    }

    @Override
    public boolean watchlistNameExists(int userId, String name) {
        return em.createQuery("""
                        select count(w) from Watchlist w
                        where w.user.id = :userId and w.name = :name
                        """, Long.class)
                .setParameter("userId", userId)
                .setParameter("name", name)
                .getSingleResult() > 0;
    }

    @Override
    @Transactional
    public WatchlistResponse createWatchlist(int userId, String name) {
        Watchlist watchlist = new Watchlist();
        watchlist.setUser(em.getReference(User.class, userId));
        watchlist.setName(name);
        em.persist(watchlist);
        em.flush(); 
        return new WatchlistResponse(watchlist.getId(), watchlist.getName(), watchlist.getCreatedAt());
    }

    @Override
    public List<WatchlistSummaryResponse> findWatchlists(int userId) {
        return em.createQuery("""
                        select w.id, w.name, w.createdAt, count(e.id.movieId) from Watchlist w
                        left join w.movies e
                        where w.user.id = :userId
                        group by w.id, w.name, w.createdAt
                        order by w.id
                        """, Object[].class)
                .setParameter("userId", userId)
                .getResultList().stream()
                .map(row -> new WatchlistSummaryResponse((Integer) row[0], (String) row[1],
                        (LocalDateTime) row[2], ((Number) row[3]).intValue()))
                .toList();
    }

    @Override
    public Optional<WatchlistDetailResponse> findWatchlist(int watchlistId) {
        return Optional.ofNullable(em.find(Watchlist.class, watchlistId)).map(w -> {
            List<WatchlistEntryResponse> movies = em.createQuery("""
                            select new com.example.moviereviewplatform.dto.WatchlistEntryResponse(
                                e.movie.id, e.movie.title, e.addedAt)
                            from WatchlistMovie e
                            where e.watchlist.id = :watchlistId
                            order by e.addedAt, e.movie.id
                            """, WatchlistEntryResponse.class)
                    .setParameter("watchlistId", watchlistId)
                    .getResultList();
            return new WatchlistDetailResponse(w.getId(), w.getName(), w.getCreatedAt(), movies);
        });
    }

    private static MovieSummary toSummary(Movie movie) {
        return new MovieSummary(movie.getId(), movie.getTitle(), movie.getReleaseYear(), movie.getPosterUrl());
    }

    private static MovieDetails toDetails(Movie movie, String aiSummary) {
        return new MovieDetails(
                movie.getId(), movie.getTitle(), movie.getReleaseYear(),
                movie.getDescription(), movie.getPosterUrl(), movie.getTrailerUrl(), movie.getDurationMinutes(),
                movie.getActors().stream().map(a -> new Person(a.getId(), a.getName(), a.getImageUrl()))
                        .sorted(BY_NAME).toList(),
                movie.getCreators().stream().map(c -> new Person(c.getId(), c.getName(), c.getImageUrl()))
                        .sorted(BY_NAME).toList(),
                movie.getGenres().stream().map(g -> new Genre(g.getId(), g.getName()))
                        .sorted(Comparator.comparing(Genre::name).thenComparing(Genre::id))
                        .toList(),
                aiSummary);
    }

    private static ReviewResponse toResponse(Review review) {
        return new ReviewResponse(review.getId(), review.getMovie().getId(), review.getUser().getId(),
                review.getRating(), review.getText(), review.getCreatedAt(), review.getUpdatedAt());
    }

    private static UserAccount toAccount(User user) {
        return new UserAccount(user.getId(), user.getUsername(), user.getPasswordHash(),
                user.getRole(),
                user.getCreatedAt(), user.getUpdatedAt());
    }
}
