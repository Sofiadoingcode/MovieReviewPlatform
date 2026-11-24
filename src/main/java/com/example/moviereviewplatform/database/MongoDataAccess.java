package com.example.moviereviewplatform.database;

import com.example.moviereviewplatform.dto.CreateMovieRequest;
import com.example.moviereviewplatform.dto.PageResponse;
import com.example.moviereviewplatform.dto.ReviewResponse;
import com.example.moviereviewplatform.dto.SubscriptionPlanDto;
import com.example.moviereviewplatform.dto.UserSubscriptionDto;
import com.example.moviereviewplatform.dto.WatchlistMovieResponse;
import com.example.moviereviewplatform.entity.Role;
import com.example.moviereviewplatform.entity.SubscriptionStatus;
import com.mongodb.client.model.IndexOptions;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.ZoneOffset;
import java.time.temporal.ChronoUnit;
import java.util.Collection;
import java.util.Comparator;
import java.util.Date;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.function.Function;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import org.bson.Document;
import org.bson.types.Decimal128;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.data.domain.Sort;
import org.springframework.data.mongodb.core.FindAndModifyOptions;
import org.springframework.data.mongodb.core.MongoTemplate;
import org.springframework.data.mongodb.core.query.Criteria;
import org.springframework.data.mongodb.core.query.Query;
import org.springframework.data.mongodb.core.query.Update;
import org.springframework.stereotype.Repository;

import static org.springframework.data.mongodb.core.query.Criteria.where;

@Repository
public class MongoDataAccess implements DataAccess, ApplicationRunner {
    private static final Logger log = LoggerFactory.getLogger(MongoDataAccess.class);

    private final MongoTemplate mongo;
    private final boolean initSchema;

    public MongoDataAccess(MongoTemplate mongo, @Value("${app.nosql.init-schema:true}") boolean initSchema) {
        this.mongo = mongo;
        this.initSchema = initSchema;
    }

    @Override
    public DatabaseType type() {
        return DatabaseType.mongo;
    }

    @Override
    public void run(ApplicationArguments args) {
        if (!initSchema) {
            return;
        }
        try {
            IndexOptions unique = new IndexOptions().unique(true);
            for (String collection : List.of("users", "movies", "reviews", "userSubscriptions")) {
                mongo.getCollection(collection).createIndex(new Document("id", 1), unique);
            }
            mongo.getCollection("users").createIndex(new Document("username", 1), unique);
            mongo.getCollection("reviews").createIndex(new Document("userId", 1).append("movieId", 1), unique);
            mongo.getCollection("movieWatchlists")
                    .createIndex(new Document("watchlistId", 1).append("movieId", 1), unique);
        } catch (RuntimeException e) {
            log.warn("Could not create MongoDB indexes; /api/mongo endpoints may fail: {}", e.getMessage());
        }
    }

    @Override
    public PageResponse<MovieSummary> findMovies(String keyword, int page, int size) {
        Criteria criteria = new Criteria();
        if (keyword != null && !keyword.isBlank()) {
            Pattern pattern = Pattern.compile(Pattern.quote(keyword.strip()), Pattern.CASE_INSENSITIVE);
            Set<Integer> linked = new HashSet<>();
            linked.addAll(moviesLinkedByName("actors", "movieActors", "actorId", pattern));
            linked.addAll(moviesLinkedByName("creators", "movieCreators", "creatorId", pattern));
            linked.addAll(moviesLinkedByName("genres", "movieGenres", "genreId", pattern));
            criteria = new Criteria().orOperator(
                    where("title").regex(pattern),
                    where("description").regex(pattern),
                    where("id").in(linked));
        }
        Query query = Query.query(criteria);
        long total = mongo.count(query, "movies");
        query.with(Sort.by("id")).skip((long) page * size).limit(size);
        List<MovieSummary> content = mongo.find(query, Document.class, "movies").stream()
                .map(MongoDataAccess::toSummary)
                .toList();
        return PageResponse.of(content, page, size, total);
    }

    private Set<Integer> moviesLinkedByName(String collection, String links, String linkField, Pattern pattern) {
        Set<Integer> ids = ints(collection, where("name").regex(pattern), "id");
        return ids.isEmpty() ? Set.of() : ints(links, where(linkField).in(ids), "movieId");
    }

    @Override
    public Optional<MovieDetails> findMovie(int movieId) {
        Document movie = findById("movies", movieId);
        if (movie == null) {
            return Optional.empty();
        }
        Comparator<Person> byName = Comparator.comparing(Person::name).thenComparing(Person::id);
        List<Person> actors = linkedToMovie("movieActors", "actorId", "actors", movieId).stream()
                .map(MongoDataAccess::toPerson).sorted(byName).toList();
        List<Person> creators = linkedToMovie("movieCreators", "creatorId", "creators", movieId).stream()
                .map(MongoDataAccess::toPerson).sorted(byName).toList();
        List<Genre> genres = linkedToMovie("movieGenres", "genreId", "genres", movieId).stream()
                .map(doc -> new Genre(intOf(doc, "id"), doc.getString("name")))
                .sorted(Comparator.comparing(Genre::name).thenComparing(Genre::id))
                .toList();
        return Optional.of(toDetails(movie, actors, creators, genres));
    }

    private List<Document> linkedToMovie(String links, String linkField, String collection, int movieId) {
        Set<Integer> ids = ints(links, where("movieId").is(movieId), linkField);
        return ids.isEmpty() ? List.of() : mongo.find(Query.query(where("id").in(ids)), Document.class, collection);
    }

    @Override
    public boolean movieExists(int movieId) {
        return existsById("movies", movieId);
    }

    @Override
    public MovieDetails createMovie(CreateMovieRequest request) {
        Date now = toDate(now());
        Document movie = new Document("id", nextId("movies"))
                .append("title", request.title())
                .append("releaseYear", request.releaseYear())
                .append("description", request.description())
                .append("posterUrl", request.posterUrl())
                .append("trailerUrl", request.trailerUrl())
                .append("durationMinutes", request.durationMinutes())
                .append("createdAt", now)
                .append("updatedAt", now);
        mongo.insert(movie, "movies");
        return toDetails(movie, List.of(), List.of(), List.of());
    }

    @Override
    public boolean deleteMovie(int movieId) {
        if (!movieExists(movieId)) {
            return false;
        }
        Set<Integer> id = Set.of(movieId);
        for (String dependants : List.of("movieActors", "movieCreators", "movieGenres", "movieWatchlists", "reviews")) {
            deleteWhere(dependants, "movieId", id);
        }
        deleteWhere("movies", "id", id);
        return true;
    }

    @Override
    public Optional<Person> findActor(int actorId) {
        return Optional.ofNullable(findById("actors", actorId)).map(MongoDataAccess::toPerson);
    }

    @Override
    public List<MovieSummary> findActorMovies(int actorId) {
        return moviesLinkedTo("movieActors", "actorId", actorId);
    }

    @Override
    public Optional<Person> findCreator(int creatorId) {
        return Optional.ofNullable(findById("creators", creatorId)).map(MongoDataAccess::toPerson);
    }

    @Override
    public List<MovieSummary> findCreatorMovies(int creatorId) {
        return moviesLinkedTo("movieCreators", "creatorId", creatorId);
    }

    private List<MovieSummary> moviesLinkedTo(String links, String linkField, int personId) {
        Set<Integer> movieIds = ints(links, where(linkField).is(personId), "movieId");
        return mongo.find(Query.query(where("id").in(movieIds)).with(Sort.by("id")), Document.class, "movies")
                .stream().map(MongoDataAccess::toSummary).toList();
    }

    @Override
    public PageResponse<MovieReview> findReviews(int movieId, int page, int size) {
        Query query = Query.query(where("movieId").is(movieId));
        long total = mongo.count(query, "reviews");
        query.with(Sort.by(Sort.Direction.DESC, "createdAt", "id")).skip((long) page * size).limit(size);
        List<Document> reviews = mongo.find(query, Document.class, "reviews");

        Set<Integer> userIds = reviews.stream().map(r -> intOf(r, "userId")).collect(Collectors.toSet());
        Map<Integer, String> usernames = mongo.find(Query.query(where("id").in(userIds)), Document.class, "users")
                .stream().collect(Collectors.toMap(u -> intOf(u, "id"), u -> u.getString("username")));

        List<MovieReview> content = reviews.stream()
                .map(r -> new MovieReview(intOf(r, "id"), intOf(r, "userId"), usernames.get(intOf(r, "userId")),
                        intOf(r, "rating"), r.getString("text"), timeOf(r, "createdAt"), timeOf(r, "updatedAt")))
                .toList();
        return PageResponse.of(content, page, size, total);
    }

    @Override
    public Optional<ReviewResponse> findReview(int movieId, int reviewId) {
        Document review = mongo.findOne(Query.query(where("id").is(reviewId).and("movieId").is(movieId)),
                Document.class, "reviews");
        return Optional.ofNullable(review).map(MongoDataAccess::toReview);
    }

    @Override
    public boolean reviewExists(int userId, int movieId) {
        return mongo.exists(Query.query(where("userId").is(userId).and("movieId").is(movieId)), "reviews");
    }

    @Override
    public ReviewResponse createReview(int userId, int movieId, int rating, String text) {
        Date now = toDate(now());
        Document review = new Document("id", nextId("reviews"))
                .append("userId", userId)
                .append("movieId", movieId)
                .append("rating", rating)
                .append("text", text)
                .append("createdAt", now)
                .append("updatedAt", now);
        mongo.insert(review, "reviews");
        return toReview(review);
    }

    @Override
    public Optional<UserAccount> findUser(int userId) {
        return Optional.ofNullable(findById("users", userId)).map(MongoDataAccess::toAccount);
    }

    @Override
    public Optional<UserAccount> findUserByUsername(String username) {
        return Optional.ofNullable(mongo.findOne(Query.query(where("username").is(username)), Document.class, "users"))
                .map(MongoDataAccess::toAccount);
    }

    @Override
    public boolean usernameExists(String username) {
        return mongo.exists(Query.query(where("username").is(username)), "users");
    }

    @Override
    public UserAccount createUser(String username, String passwordHash) {
        Date now = toDate(now());
        Document user = new Document("id", nextId("users"))
                .append("username", username)
                .append("passwordHash", passwordHash)
                .append("role", Role.USER.name())
                .append("createdAt", now)
                .append("updatedAt", now);
        mongo.insert(user, "users");
        return toAccount(user);
    }

    @Override
    public UserAccount updateUser(int userId, String username, String passwordHash) {
        mongo.updateFirst(Query.query(where("id").is(userId)), new Update()
                .set("username", username)
                .set("passwordHash", passwordHash)
                .set("updatedAt", toDate(now())), "users");
        return findUser(userId).orElseThrow();
    }

    @Override
    public boolean deleteUser(int userId) {
        if (!existsById("users", userId)) {
            return false;
        }
        Set<Integer> id = Set.of(userId);
        deleteWhere("movieWatchlists", "watchlistId", ints("watchlists", where("userId").is(userId), "id"));
        deleteWhere("watchlists", "userId", id);
        deleteWhere("reviews", "userId", id);
        deleteWhere("userSubscriptions", "userId", id);
        deleteWhere("users", "id", id);
        return true;
    }

    @Override
    public List<SubscriptionPlanDto> findPlans() {
        return mongo.find(new Query().with(Sort.by("id")), Document.class, "subscriptionPlans")
                .stream().map(MongoDataAccess::toPlan).toList();
    }

    @Override
    public Optional<SubscriptionPlanDto> findPlan(int planId) {
        return Optional.ofNullable(findById("subscriptionPlans", planId)).map(MongoDataAccess::toPlan);
    }

    @Override
    public UserSubscriptionDto createSubscription(int userId, int planId, LocalDateTime startedAt,
                                                  LocalDateTime expiresAt, SubscriptionStatus status) {
        Document subscription = new Document("id", nextId("userSubscriptions"))
                .append("userId", userId)
                .append("planId", planId)
                .append("startedAt", toDate(startedAt))
                .append("expiresAt", toDate(expiresAt))
                .append("status", status.name())
                .append("createdAt", toDate(now()));
        mongo.insert(subscription, "userSubscriptions");
        return toSubscriptions(List.of(subscription)).get(0);
    }

    @Override
    public List<UserSubscriptionDto> findSubscriptions(int userId, SubscriptionStatus status) {
        Criteria criteria = where("userId").is(userId);
        if (status != null) {
            criteria = criteria.and("status").is(status.name());
        }
        Query query = Query.query(criteria).with(Sort.by(Sort.Direction.DESC, "startedAt", "id"));
        return toSubscriptions(mongo.find(query, Document.class, "userSubscriptions"));
    }

    @Override
    public Optional<UserSubscriptionDto> findSubscription(int userId, int subscriptionId) {
        Query query = Query.query(where("id").is(subscriptionId).and("userId").is(userId));
        return toSubscriptions(mongo.find(query, Document.class, "userSubscriptions")).stream().findFirst();
    }

    @Override
    public Optional<Integer> findWatchlistOwnerId(int watchlistId) {
        return Optional.ofNullable(findById("watchlists", watchlistId)).map(w -> intOf(w, "userId"));
    }

    @Override
    public boolean watchlistContains(int watchlistId, int movieId) {
        return mongo.exists(watchlistEntry(watchlistId, movieId), "movieWatchlists");
    }

    @Override
    public WatchlistMovieResponse addMovieToWatchlist(int watchlistId, int movieId) {
        Document entry = new Document("watchlistId", watchlistId)
                .append("movieId", movieId)
                .append("addedAt", toDate(now()));
        mongo.insert(entry, "movieWatchlists");
        return new WatchlistMovieResponse(watchlistId, movieId, timeOf(entry, "addedAt"));
    }

    @Override
    public boolean removeMovieFromWatchlist(int watchlistId, int movieId) {
        return mongo.remove(watchlistEntry(watchlistId, movieId), "movieWatchlists").getDeletedCount() > 0;
    }

    private static Query watchlistEntry(int watchlistId, int movieId) {
        return Query.query(where("watchlistId").is(watchlistId).and("movieId").is(movieId));
    }

    private List<UserSubscriptionDto> toSubscriptions(List<Document> subscriptions) {
        Set<Integer> planIds = subscriptions.stream().map(s -> intOf(s, "planId")).collect(Collectors.toSet());
        Map<Integer, SubscriptionPlanDto> plans = mongo
                .find(Query.query(where("id").in(planIds)), Document.class, "subscriptionPlans").stream()
                .map(MongoDataAccess::toPlan)
                .collect(Collectors.toMap(SubscriptionPlanDto::getId, Function.identity()));
        return subscriptions.stream()
                .map(s -> new UserSubscriptionDto(intOf(s, "id"), intOf(s, "userId"), intOf(s, "planId"),
                        timeOf(s, "startedAt"), timeOf(s, "expiresAt"),
                        SubscriptionStatus.valueOf(s.getString("status")), timeOf(s, "createdAt"),
                        plans.get(intOf(s, "planId"))))
                .toList();
    }

    private int nextId(String collection) {
        Document top = mongo.findOne(new Query().with(Sort.by(Sort.Direction.DESC, "id")).limit(1),
                Document.class, collection);
        int currentMax = top == null ? 0 : intOf(top, "id");
        Query counter = Query.query(where("_id").is(collection));
        mongo.upsert(counter, new Update().max("seq", currentMax), "counters");
        Document next = mongo.findAndModify(counter, new Update().inc("seq", 1),
                FindAndModifyOptions.options().returnNew(true), Document.class, "counters");
        return intOf(next, "seq");
    }

    private Document findById(String collection, int id) {
        return mongo.findOne(Query.query(where("id").is(id)), Document.class, collection);
    }

    private boolean existsById(String collection, int id) {
        return mongo.exists(Query.query(where("id").is(id)), collection);
    }

    private Set<Integer> ints(String collection, Criteria criteria, String field) {
        Query query = Query.query(criteria);
        query.fields().include(field);
        return mongo.find(query, Document.class, collection).stream()
                .map(doc -> intOf(doc, field))
                .collect(Collectors.toSet());
    }

    private void deleteWhere(String collection, String field, Collection<Integer> values) {
        if (!values.isEmpty()) {
            mongo.remove(Query.query(where(field).in(values)), collection);
        }
    }

    private static Integer intOf(Document doc, String field) {
        Object value = doc.get(field);
        return value == null ? null : ((Number) value).intValue();
    }

    private static LocalDateTime timeOf(Document doc, String field) {
        Date date = doc.getDate(field);
        return date == null ? null : LocalDateTime.ofInstant(date.toInstant(), ZoneOffset.UTC);
    }

    private static BigDecimal decimalOf(Document doc, String field) {
        Object value = doc.get(field);
        if (value instanceof Decimal128 decimal) {
            return decimal.bigDecimalValue();
        }
        return value == null ? null : new BigDecimal(value.toString());
    }

    private static Date toDate(LocalDateTime time) {
        return time == null ? null : Date.from(time.toInstant(ZoneOffset.UTC));
    }

    private static LocalDateTime now() {
        return LocalDateTime.now().truncatedTo(ChronoUnit.MILLIS);
    }

    private static MovieSummary toSummary(Document m) {
        return new MovieSummary(intOf(m, "id"), m.getString("title"), intOf(m, "releaseYear"), m.getString("posterUrl"));
    }

    private static MovieDetails toDetails(Document m, List<Person> actors, List<Person> creators,
                                          List<Genre> genres) {
        return new MovieDetails(intOf(m, "id"), m.getString("title"), intOf(m, "releaseYear"),
                m.getString("description"), m.getString("posterUrl"), m.getString("trailerUrl"),
                intOf(m, "durationMinutes"), actors, creators, genres);
    }

    private static Person toPerson(Document p) {
        return new Person(intOf(p, "id"), p.getString("name"), p.getString("imageUrl"));
    }

    private static ReviewResponse toReview(Document r) {
        return new ReviewResponse(intOf(r, "id"), intOf(r, "movieId"), intOf(r, "userId"), intOf(r, "rating"),
                r.getString("text"), timeOf(r, "createdAt"), timeOf(r, "updatedAt"));
    }

    private static UserAccount toAccount(Document u) {
        return new UserAccount(intOf(u, "id"), u.getString("username"), u.getString("passwordHash"),
                Role.fromStored(u.getString("role")),
                timeOf(u, "createdAt"), timeOf(u, "updatedAt"));
    }

    private static SubscriptionPlanDto toPlan(Document p) {
        return new SubscriptionPlanDto(intOf(p, "id"), p.getString("name"), decimalOf(p, "price"),
                intOf(p, "durationDays"), timeOf(p, "createdAt"), timeOf(p, "updatedAt"));
    }
}
