package com.example.moviereviewplatform.repository;

import com.example.moviereviewplatform.entity.Movie;
import com.example.moviereviewplatform.entity.Review;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import java.time.LocalDateTime;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;
import java.util.function.Function;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

/**
 * Handles movie browsing, searching, details and reviews.
 * It queries movie data through JPA, maps entities to response records, and returns
 * lists of results in pages where needed.
 */

@Repository
@Transactional(readOnly = true)
public class MovieSearchRepository {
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

    @PersistenceContext
    private EntityManager em;

    /**
     * Retrieves a page of movie summaries ordered by ID.
     *
     * @return a page of movie summaries and the total movie count
     */
    public Page<MovieSummary> browse(int page, int size) {
        return findMovies(null, page, size);
    }

    /**
     * Searches titles, descriptions, actor names, creator names and genre names,
     * ignoring case. A blank keyword returns the browse results. Wildcard characters
     * in the keyword are treated literally.
     *
     * @return a page of matching movie summaries ordered by ID and the total match count
     */
    public Page<MovieSummary> search(String keyword, int page, int size) {
        if (keyword == null || keyword.isBlank()) {
            return browse(page, size);
        }
        String value = keyword.strip().replace("!", "!!").replace("%", "!%").replace("_", "!_");
        return findMovies(value, page, size);
    }

    private Page<MovieSummary> findMovies(String keyword, int page, int size) {
        PageRequest request = PageRequest.of(page, size);
        String where = keyword == null ? "" : " where " + SEARCH_CONDITION;
        TypedQuery<Long> countQuery = em.createQuery("select count(m) from Movie m" + where, Long.class);
        TypedQuery<Movie> movieQuery = em.createQuery(
                "select m from Movie m" + where + " order by m.id", Movie.class);

        if (keyword != null) {
            countQuery.setParameter("keyword", keyword);
            movieQuery.setParameter("keyword", keyword);
        }
        return toPage(movieQuery, countQuery.getSingleResult(), request, MovieSearchRepository::toSummary);
    }

    /**
     * Retrieves movie details and its actors, creators and genres, with related names
     * sorted alphabetically. The returned records do not expose lazy-loaded entities.
     *
     * @return the movie details, or empty if no movie has the requested ID
     */
    public Optional<MovieDetails> findDetails(int movieId) {
        return Optional.ofNullable(em.find(Movie.class, movieId)).map(movie -> new MovieDetails(
                movie.getId(), movie.getTitle(), movie.getReleaseYear(),
                movie.getDescription(), movie.getPosterUrl(), movie.getTrailerUrl(), movie.getDurationMinutes(),
                movie.getActors().stream().map(actor -> new Person(actor.getId(), actor.getName(), actor.getImageUrl()))
                        .sorted(Comparator.comparing(Person::name).thenComparing(Person::id)).toList(),
                movie.getCreators().stream()
                        .map(creator -> new Person(creator.getId(), creator.getName(), creator.getImageUrl()))
                        .sorted(Comparator.comparing(Person::name).thenComparing(Person::id)).toList(),
                movie.getGenres().stream().map(genre -> new Genre(genre.getId(), genre.getName()))
                        .sorted(Comparator.comparing(Genre::name).thenComparing(Genre::id)).toList()));
    }

    /**
     * Retrieves a page of a movie's reviews, ordered by creation time and review ID,
     * both descending, with each reviewer's ID and username.
     *
     * @return the review page and total count, or empty if no movie has the requested ID
     */
    public Optional<Page<MovieReview>> findReviews(int movieId, int page, int size) {
        PageRequest request = PageRequest.of(page, size);
        if (em.find(Movie.class, movieId) == null) {
            return Optional.empty();
        }
        long total = em.createQuery("select count(r) from Review r where r.movie.id = :movieId", Long.class)
                .setParameter("movieId", movieId)
                .getSingleResult();
        TypedQuery<Review> query = em.createQuery("""
                select r from Review r join fetch r.user
                where r.movie.id = :movieId order by r.createdAt desc, r.id desc
                """, Review.class).setParameter("movieId", movieId);
        return Optional.of(toPage(query, total, request, review -> new MovieReview(
                review.getId(), review.getUser().getId(), review.getUser().getUsername(),
                review.getRating(), review.getText(), review.getCreatedAt(), review.getUpdatedAt())));
    }

    // Converts an entity to the smaller shape returned by browse and search.
    private static MovieSummary toSummary(Movie movie) {
        return new MovieSummary(movie.getId(), movie.getTitle(), movie.getReleaseYear(), movie.getPosterUrl());
    }

    // Returns only the requested slice of results (page and page size), then maps
    // each result to the response record.
    private static <T, R> Page<R> toPage(
            TypedQuery<T> query, long total, PageRequest request, Function<T, R> mapper) {
        List<R> content = query.setFirstResult(Math.toIntExact(request.getOffset()))
                .setMaxResults(request.getPageSize())
                .getResultList()
                .stream()
                .map(mapper)
                .toList();
        return new PageImpl<>(content, request, total);
    }

    public record MovieSummary(Integer id, String title, Integer releaseYear, String posterUrl) {
    }

    public record MovieDetails(Integer id, String title, Integer releaseYear, String description,
                               String posterUrl, String trailerUrl, Integer durationMinutes,
                               List<Person> actors, List<Person> creators, List<Genre> genres) {
    }

    public record Person(Integer id, String name, String imageUrl) {
    }

    public record Genre(Integer id, String name) {
    }

    public record MovieReview(Integer id, Integer userId, String username, Integer rating, String text,
                              LocalDateTime createdAt, LocalDateTime updatedAt) {
    }
}
