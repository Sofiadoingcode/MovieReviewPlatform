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
import com.example.moviereviewplatform.entity.Role;
import com.example.moviereviewplatform.entity.SubscriptionStatus;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.model.Accumulators;
import com.mongodb.client.model.Aggregates;
import com.mongodb.client.model.Filters;
import com.mongodb.client.model.FindOneAndUpdateOptions;
import com.mongodb.client.model.IndexOptions;
import com.mongodb.client.model.Indexes;
import com.mongodb.client.model.Projections;
import com.mongodb.client.model.ReturnDocument;
import com.mongodb.client.model.Sorts;
import com.mongodb.client.model.UpdateOptions;
import com.mongodb.client.model.Updates;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.ZoneOffset;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.function.Function;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import org.bson.Document;
import org.bson.conversions.Bson;
import org.bson.types.Decimal128;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.data.mongodb.core.MongoTemplate;
import org.springframework.data.mongodb.core.query.Query;
import org.springframework.data.mongodb.core.query.Update;
import org.springframework.stereotype.Repository;

import static com.mongodb.client.model.Filters.and;
import static com.mongodb.client.model.Filters.elemMatch;
import static com.mongodb.client.model.Filters.eq;
import static com.mongodb.client.model.Filters.in;
import static com.mongodb.client.model.Filters.ne;
import static org.springframework.data.mongodb.core.query.Criteria.where;

@Repository
public class MongoDataAccess implements DataAccess, ApplicationRunner {
    private static final Logger log = LoggerFactory.getLogger(MongoDataAccess.class);

    private static final Bson SUMMARY_FIELDS = Projections.include("id", "title", "releaseYear", "posterUrl");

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
            if (!mongo.collectionExists("movies") || !mongo.collectionExists("users")) {
                log.warn("MongoDB is empty; run the PostgreSQL to MongoDB migration before using /api/mongo");
                return;
            }
            IndexOptions unique = new IndexOptions().unique(true);
            collection("users").createIndex(Indexes.ascending("id"), unique);
            collection("users").createIndex(Indexes.ascending("username"), unique);
            collection("users").createIndex(Indexes.ascending("watchlists.id"));
            collection("movies").createIndex(Indexes.ascending("id"), unique);
            collection("movieAiSummaries").createIndex(Indexes.ascending("movieId"), unique);
            // Multikey indexes: MongoDB indexes every element of the embedded arrays.
            collection("movies").createIndex(Indexes.ascending("reviews.id"));
            collection("movies").createIndex(Indexes.ascending("reviews.userId"));
            collection("movies").createIndex(Indexes.ascending("movieActors.actorId"));
            collection("movies").createIndex(Indexes.ascending("movieCreators.creatorId"));
            collection("movies").createIndex(Indexes.ascending("movieGenres.genreId"));
        } catch (RuntimeException e) {
            log.warn("Could not create MongoDB indexes; /api/mongo endpoints may fail: {}", e.getMessage());
        }
    }

    // ---------------------------------------------------------------- movies

    @Override
    public PageResponse<MovieSummary> findMovies(String keyword, int page, int size) {
        Bson filter = new Document();
        if (keyword != null && !keyword.isBlank()) {
            // Pattern.quote escapes regex characters, so user input is matched as plain
            // text.
            Pattern pattern = Pattern.compile(Pattern.quote(keyword.strip()), Pattern.CASE_INSENSITIVE);
            // Names are embedded in the movie, so one query searches all of them (no
            // joins).
            filter = Filters.or(
                    Filters.regex("title", pattern),
                    Filters.regex("description", pattern),
                    Filters.regex("movieActors.name", pattern),
                    Filters.regex("movieCreators.name", pattern),
                    Filters.regex("movieGenres.name", pattern));
        }
        long total = collection("movies").countDocuments(filter);
        List<MovieSummary> content = collection("movies").find(filter)
                .projection(SUMMARY_FIELDS)
                .sort(Sorts.ascending("id"))
                .skip(page * size)
                .limit(size)
                .map(MongoDataAccess::toSummary)
                .into(new ArrayList<>());
        return PageResponse.of(content, page, size, total);
    }

    @Override
    public Optional<MovieDetails> findMovie(int movieId) {

        Document movie = collection("movies").find(eq("id", movieId))
                .projection(Projections.exclude("reviews"))
                .first();
        if (movie == null) {
            return Optional.empty();
        }
        Comparator<Person> byName = Comparator.comparing(Person::name).thenComparing(Person::id);
        List<Person> actors = embedded(movie, "movieActors").stream()
                .map(a -> new Person(intOf(a, "actorId"), a.getString("name"), a.getString("imageUrl")))
                .sorted(byName).toList();
        List<Person> creators = embedded(movie, "movieCreators").stream()
                .map(c -> new Person(intOf(c, "creatorId"), c.getString("name"), c.getString("imageUrl")))
                .sorted(byName).toList();
        List<Genre> genres = embedded(movie, "movieGenres").stream()
                .map(g -> new Genre(intOf(g, "genreId"), g.getString("name")))
                .sorted(Comparator.comparing(Genre::name).thenComparing(Genre::id))
                .toList();
        String aiSummary = findAiSummary(intOf(movie, "id")).orElse(null);
        return Optional.of(toDetails(movie, actors, creators, genres, aiSummary));
    }

    private Optional<String> findAiSummary(int movieId) {
        Document summary = collection("movieAiSummaries").find(eq("movieId", movieId)).first();
        return Optional.ofNullable(summary).map(s -> s.getString("summary"));
    }

    @Override
    public boolean movieExists(int movieId) {
        return collection("movies").countDocuments(eq("id", movieId)) > 0;
    }

    @Override
    public Optional<AverageRating> findAverageRating(int movieId) {
        Document result = collection("movies").aggregate(List.of(
                Aggregates.match(eq("id", movieId)),
                Aggregates.project(Projections.fields(
                        Projections.include("id"),
                        Projections.computed("averageRating", new Document("$avg", "$reviews.rating"))))))
                .first();
        return result == null ? Optional.empty()
                : Optional.of(new AverageRating(intOf(result, "id"), decimalOf(result, "averageRating")));
    }

    @Override
    public MovieDetails createMovie(CreateMovieRequest request) {
        Date now = toDate(now());
        Document movie = new Document("id", nextId("movies", "movies", null))
                .append("title", request.title())
                .append("releaseYear", request.releaseYear())
                .append("description", request.description())
                .append("posterUrl", request.posterUrl())
                .append("trailerUrl", request.trailerUrl())
                .append("durationMinutes", request.durationMinutes())
                .append("createdAt", now)
                .append("updatedAt", now)
                .append("reviews", List.of())
                .append("movieActors", List.of())
                .append("movieCreators", List.of())
                .append("movieGenres", List.of());
        mongo.insert(movie, "movies");
        return toDetails(movie, List.of(), List.of(), List.of(), null);
    }

    @Override
    public boolean saveAiSummary(int movieId, String summary, String model) {
        if (!movieExists(movieId)) {
            return false;
        }
        Date now = toDate(now());
        Bson filter = eq("movieId", movieId);
        if (collection("movieAiSummaries").countDocuments(filter) == 0) {
            collection("movieAiSummaries").insertOne(new Document("id", nextId("movieAiSummaries", "movieAiSummaries", null))
                    .append("movieId", movieId)
                    .append("summary", summary)
                    .append("model", model)
                    .append("createdAt", now)
                    .append("updatedAt", now));
        } else {
            collection("movieAiSummaries").updateOne(filter, Updates.combine(
                    Updates.set("summary", summary),
                    Updates.set("model", model),
                    Updates.set("updatedAt", now)));
        }
        return true;
    }

    /**
     * Reviews and actor/creator/genre links are embedded, so they are deleted
     * together with the
     * movie document. Watchlists live in user documents and only reference the
     * movie id, so the
     * movie is pulled out of them first. The two steps are not one transaction (see
     * report 3.4).
     */
    @Override
    public boolean deleteMovie(int movieId) {
        if (!movieExists(movieId)) {
            return false;
        }
        collection("users").updateMany(eq("watchlists.movies.movieId", movieId),
                Updates.pull("watchlists.$[].movies", new Document("movieId", movieId)));
        collection("movieAiSummaries").deleteOne(eq("movieId", movieId));
        collection("movies").deleteOne(eq("id", movieId));
        return true;
    }

    // ------------------------------------------------------- actors & creators

    @Override
    public Optional<Person> findActor(int actorId) {
        return Optional.ofNullable(findById("actors", actorId)).map(MongoDataAccess::toPerson);
    }

    @Override
    public List<MovieSummary> findActorMovies(int actorId) {
        return moviesWhere(eq("movieActors.actorId", actorId));
    }

    @Override
    public Optional<Person> findCreator(int creatorId) {
        return Optional.ofNullable(findById("creators", creatorId)).map(MongoDataAccess::toPerson);
    }

    @Override
    public List<MovieSummary> findCreatorMovies(int creatorId) {
        return moviesWhere(eq("movieCreators.creatorId", creatorId));
    }

    private List<MovieSummary> moviesWhere(Bson filter) {
        return collection("movies").find(filter)
                .projection(SUMMARY_FIELDS)
                .sort(Sorts.ascending("id"))
                .map(MongoDataAccess::toSummary)
                .into(new ArrayList<>());
    }

    @Override
    public PageResponse<MovieReview> findReviews(int movieId, int page, int size) {
        long total = reviewCount(movieId);
        List<Document> reviews = collection("movies").aggregate(List.of(
                Aggregates.match(eq("id", movieId)),
                Aggregates.unwind("$reviews"),
                Aggregates.replaceRoot("$reviews"),
                Aggregates.sort(Sorts.descending("createdAt", "id")),
                Aggregates.skip(page * size),
                Aggregates.limit(size))).into(new ArrayList<>());

        // The review only stores userId (a reference), so the usernames are fetched in
        // one query.
        Set<Integer> userIds = reviews.stream().map(r -> intOf(r, "userId")).collect(Collectors.toSet());
        Map<Integer, String> usernames = collection("users").find(in("id", userIds))
                .projection(Projections.include("id", "username"))
                .into(new ArrayList<>()).stream()
                .collect(Collectors.toMap(u -> intOf(u, "id"), u -> u.getString("username")));

        List<MovieReview> content = reviews.stream()
                .map(r -> new MovieReview(intOf(r, "id"), intOf(r, "userId"), usernames.get(intOf(r, "userId")),
                        intOf(r, "rating"), r.getString("text"), timeOf(r, "createdAt"), timeOf(r, "updatedAt")))
                .toList();
        return PageResponse.of(content, page, size, total);
    }

    private long reviewCount(int movieId) {
        Document result = collection("movies").aggregate(List.of(
                Aggregates.match(eq("id", movieId)),
                Aggregates.project(Projections.computed("count",
                        new Document("$size", new Document("$ifNull", List.of("$reviews", List.of())))))))
                .first();
        return result == null ? 0 : intOf(result, "count");
    }

    @Override
    public Optional<ReviewResponse> findReview(int movieId, int reviewId) {
        // $elemMatch in the projection returns only the matching review, not the whole
        // array.
        Document movie = collection("movies").find(eq("id", movieId))
                .projection(Projections.elemMatch("reviews", eq("id", reviewId)))
                .first();
        if (movie == null) {
            return Optional.empty();
        }
        return embedded(movie, "reviews").stream().findFirst().map(r -> toReview(movieId, r));
    }

    @Override
    public boolean reviewExists(int userId, int movieId) {
        return collection("movies").countDocuments(and(eq("id", movieId), eq("reviews.userId", userId))) > 0;
    }

    @Override
    public ReviewResponse createReview(int userId, int movieId, int rating, String text) {
        Date now = toDate(now());
        Document review = new Document("id", nextId("reviews", "movies", "reviews"))
                .append("userId", userId)
                .append("rating", rating)
                .append("text", text)
                .append("createdAt", now)
                .append("updatedAt", now);
        long matched = collection("movies").updateOne(
                and(eq("id", movieId), ne("reviews.userId", userId)),
                Updates.push("reviews", review)).getMatchedCount();
        if (matched == 0) {
            throw new DataIntegrityViolationException("User " + userId + " already reviewed movie " + movieId);
        }
        return toReview(movieId, review);
    }

    // ------------------------------------------------------------------ users

    @Override
    public Optional<UserAccount> findUser(int userId) {
        return Optional.ofNullable(userDocument(eq("id", userId))).map(MongoDataAccess::toAccount);
    }

    @Override
    public Optional<UserAccount> findUserByUsername(String username) {
        return Optional.ofNullable(userDocument(eq("username", username))).map(MongoDataAccess::toAccount);
    }

    private Document userDocument(Bson filter) {
        return collection("users").find(filter)
                .projection(Projections.exclude("watchlists", "userSubscriptions"))
                .first();
    }

    @Override
    public boolean usernameExists(String username) {
        return collection("users").countDocuments(eq("username", username)) > 0;
    }

    @Override
    public UserAccount createUser(String username, String passwordHash) {
        Date now = toDate(now());
        Document user = new Document("id", nextId("users", "users", null))
                .append("username", username)
                .append("passwordHash", passwordHash)
                .append("role", Role.USER.name())
                .append("createdAt", now)
                .append("updatedAt", now)
                .append("watchlists", List.of())
                .append("userSubscriptions", List.of());
        // MongoTemplate turns a duplicate username (unique index) into
        // DuplicateKeyException,
        // which the service already handles as 409 Conflict.
        mongo.insert(user, "users");
        return toAccount(user);
    }

    @Override
    public UserAccount updateUser(int userId, String username, String passwordHash) {
        // MongoTemplate is used here so a duplicate username becomes
        // DuplicateKeyException (409).
        mongo.updateFirst(Query.query(where("id").is(userId)),
                new Update()
                        .set("username", username)
                        .set("passwordHash", passwordHash)
                        .set("updatedAt", toDate(now())),
                "users");
        return findUser(userId).orElseThrow();
    }

    @Override
    public boolean deleteUser(int userId) {
        if (collection("users").countDocuments(eq("id", userId)) == 0) {
            return false;
        }
        collection("movies").updateMany(eq("reviews.userId", userId),
                Updates.pull("reviews", new Document("userId", userId)));
        collection("users").deleteOne(eq("id", userId));
        return true;
    }

    @Override
    public List<SubscriptionPlanDto> findPlans() {
        return collection("subscriptionPlans").find()
                .sort(Sorts.ascending("id"))
                .map(MongoDataAccess::toPlan)
                .into(new ArrayList<>());
    }

    @Override
    public Optional<SubscriptionPlanDto> findPlan(int planId) {
        return Optional.ofNullable(findById("subscriptionPlans", planId)).map(MongoDataAccess::toPlan);
    }

    @Override
    public UserSubscriptionDto createSubscription(int userId, int planId, LocalDateTime startedAt,
            LocalDateTime expiresAt, SubscriptionStatus status) {
        Document subscription = new Document("id", nextId("userSubscriptions", "users", "userSubscriptions"))
                .append("planId", planId)
                .append("startedAt", toDate(startedAt))
                .append("expiresAt", toDate(expiresAt))
                .append("status", status.name())
                .append("createdAt", toDate(now()));
        collection("users").updateOne(eq("id", userId), Updates.push("userSubscriptions", subscription));
        return toSubscriptions(userId, List.of(subscription)).get(0);
    }

    @Override
    public List<UserSubscriptionDto> findSubscriptions(int userId, SubscriptionStatus status) {
        Bson filter = status == null ? new Document() : eq("status", status.name());
        return toSubscriptions(userId, subscriptionsOf(userId, filter));
    }

    @Override
    public Optional<UserSubscriptionDto> findSubscription(int userId, int subscriptionId) {
        return toSubscriptions(userId, subscriptionsOf(userId, eq("id", subscriptionId))).stream().findFirst();
    }

    /**
     * Unwinds the user's embedded subscriptions so they can be filtered and sorted
     * like documents.
     */
    private List<Document> subscriptionsOf(int userId, Bson filter) {
        return collection("users").aggregate(List.of(
                Aggregates.match(eq("id", userId)),
                Aggregates.unwind("$userSubscriptions"),
                Aggregates.replaceRoot("$userSubscriptions"),
                Aggregates.match(filter),
                Aggregates.sort(Sorts.descending("startedAt", "id")))).into(new ArrayList<>());
    }

    private List<UserSubscriptionDto> toSubscriptions(int userId, List<Document> subscriptions) {
        // Plans are a separate collection (referenced by planId), so price etc. is
        // stored once.
        Set<Integer> planIds = subscriptions.stream().map(s -> intOf(s, "planId")).collect(Collectors.toSet());
        Map<Integer, SubscriptionPlanDto> plans = collection("subscriptionPlans").find(in("id", planIds))
                .map(MongoDataAccess::toPlan)
                .into(new ArrayList<>()).stream()
                .collect(Collectors.toMap(SubscriptionPlanDto::getId, Function.identity()));
        return subscriptions.stream()
                .map(s -> new UserSubscriptionDto(intOf(s, "id"), userId, intOf(s, "planId"),
                        timeOf(s, "startedAt"), timeOf(s, "expiresAt"),
                        SubscriptionStatus.valueOf(s.getString("status")), timeOf(s, "createdAt"),
                        plans.get(intOf(s, "planId"))))
                .toList();
    }

    @Override
    public Optional<Integer> findWatchlistOwnerId(int watchlistId) {
        // The owner is simply the user document that contains the watchlist.
        Document owner = collection("users").find(eq("watchlists.id", watchlistId))
                .projection(Projections.include("id"))
                .first();
        return Optional.ofNullable(owner).map(u -> intOf(u, "id"));
    }

    @Override
    public boolean watchlistContains(int watchlistId, int movieId) {
        return collection("users").countDocuments(
                elemMatch("watchlists", and(eq("id", watchlistId), eq("movies.movieId", movieId)))) > 0;
    }

    @Override
    public WatchlistMovieResponse addMovieToWatchlist(int watchlistId, int movieId) {
        Date addedAt = toDate(now());
        long matched = collection("users").updateOne(
                elemMatch("watchlists", and(eq("id", watchlistId), ne("movies.movieId", movieId))),
                Updates.push("watchlists.$[w].movies", new Document("movieId", movieId).append("addedAt", addedAt)),
                new UpdateOptions().arrayFilters(List.of(eq("w.id", watchlistId)))).getMatchedCount();
        if (matched == 0) {
            throw new DataIntegrityViolationException("Movie " + movieId + " is already in watchlist " + watchlistId);
        }
        return new WatchlistMovieResponse(watchlistId, movieId, toLocal(addedAt));
    }

    @Override
    public boolean removeMovieFromWatchlist(int watchlistId, int movieId) {
        return collection("users").updateOne(
                eq("watchlists.id", watchlistId),
                Updates.pull("watchlists.$[w].movies", new Document("movieId", movieId)),
                new UpdateOptions().arrayFilters(List.of(eq("w.id", watchlistId)))).getModifiedCount() > 0;
    }

    @Override
    public boolean watchlistNameExists(int userId, String name) {
        return collection("users").countDocuments(and(eq("id", userId), eq("watchlists.name", name))) > 0;
    }

    @Override
    public WatchlistResponse createWatchlist(int userId, String name) {
        int id = nextId("watchlists", "users", "watchlists");
        Date createdAt = toDate(now());
        Document watchlist = new Document("id", id).append("name", name)
                .append("createdAt", createdAt).append("updatedAt", createdAt)
                .append("movies", List.of());
        // the name filter makes the check and the push one atomic step
        long matched = collection("users").updateOne(
                and(eq("id", userId), ne("watchlists.name", name)),
                Updates.push("watchlists", watchlist)).getMatchedCount();
        if (matched == 0) {
            throw new DataIntegrityViolationException("User " + userId + " already has a watchlist named " + name);
        }
        return new WatchlistResponse(id, name, toLocal(createdAt));
    }

    @Override
    public List<WatchlistSummaryResponse> findWatchlists(int userId) {
        Document user = collection("users").find(eq("id", userId))
                .projection(Projections.include("watchlists"))
                .first();
        return watchlistsOf(user).stream()
                .map(w -> new WatchlistSummaryResponse(intOf(w, "id"), w.getString("name"),
                        timeOf(w, "createdAt"), w.getList("movies", Document.class, List.of()).size()))
                .sorted(Comparator.comparing(WatchlistSummaryResponse::id))
                .toList();
    }

    @Override
    public Optional<WatchlistDetailResponse> findWatchlist(int watchlistId) {
        Document user = collection("users").find(eq("watchlists.id", watchlistId))
                .projection(Projections.include("watchlists"))
                .first();
        return watchlistsOf(user).stream()
                .filter(w -> Integer.valueOf(watchlistId).equals(intOf(w, "id")))
                .findFirst()
                .map(w -> {
                    List<Document> entries = w.getList("movies", Document.class, List.of());
                    Map<Integer, String> titles = new HashMap<>();
                    collection("movies").find(in("id", entries.stream().map(e -> intOf(e, "movieId")).toList()))
                            .projection(Projections.include("id", "title"))
                            .forEach(m -> titles.put(intOf(m, "id"), m.getString("title")));
                    List<WatchlistEntryResponse> movies = entries.stream()
                            .map(e -> new WatchlistEntryResponse(intOf(e, "movieId"),
                                    titles.get(intOf(e, "movieId")), timeOf(e, "addedAt")))
                            .sorted(Comparator.comparing(WatchlistEntryResponse::addedAt,
                                            Comparator.nullsLast(Comparator.naturalOrder()))
                                    .thenComparing(WatchlistEntryResponse::movieId))
                            .toList();
                    return new WatchlistDetailResponse(intOf(w, "id"), w.getString("name"),
                            timeOf(w, "createdAt"), movies);
                });
    }

    private static List<Document> watchlistsOf(Document user) {
        return user == null ? List.of() : user.getList("watchlists", Document.class, List.of());
    }

    private int nextId(String sequence, String collectionName, String arrayField) {
        MongoCollection<Document> counters = collection("counters");
        FindOneAndUpdateOptions returnNew = new FindOneAndUpdateOptions().returnDocument(ReturnDocument.AFTER);
        Document next = counters.findOneAndUpdate(eq("_id", sequence), Updates.inc("seq", 1), returnNew);
        if (next == null) {
            int currentMax = maxId(collectionName, arrayField);
            counters.updateOne(eq("_id", sequence), Updates.max("seq", currentMax), new UpdateOptions().upsert(true));
            next = counters.findOneAndUpdate(eq("_id", sequence), Updates.inc("seq", 1), returnNew);
        }
        return intOf(next, "seq");
    }

    private int maxId(String collectionName, String arrayField) {
        List<Bson> pipeline = new ArrayList<>();
        String idPath = "$id";
        if (arrayField != null) {
            pipeline.add(Aggregates.unwind("$" + arrayField));
            idPath = "$" + arrayField + ".id";
        }
        pipeline.add(Aggregates.group(null, Accumulators.max("max", idPath)));
        Document result = collection(collectionName).aggregate(pipeline).first();
        Integer max = result == null ? null : intOf(result, "max");
        return max == null ? 0 : max;
    }

    private MongoCollection<Document> collection(String name) {
        return mongo.getCollection(name);
    }

    private Document findById(String collectionName, int id) {
        return collection(collectionName).find(eq("id", id)).first();
    }

    private static List<Document> embedded(Document parent, String field) {
        List<Document> list = parent.getList(field, Document.class);
        return list == null ? List.of() : list;
    }

    private static Integer intOf(Document doc, String field) {
        Object value = doc.get(field);
        return value == null ? null : ((Number) value).intValue();
    }

    private static LocalDateTime timeOf(Document doc, String field) {
        return toLocal(doc.getDate(field));
    }

    private static LocalDateTime toLocal(Date date) {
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
        return new MovieSummary(intOf(m, "id"), m.getString("title"), intOf(m, "releaseYear"),
                m.getString("posterUrl"));
    }

    private static MovieDetails toDetails(Document m, List<Person> actors, List<Person> creators,
            List<Genre> genres, String aiSummary) {
        return new MovieDetails(intOf(m, "id"), m.getString("title"), intOf(m, "releaseYear"),
                m.getString("description"), m.getString("posterUrl"), m.getString("trailerUrl"),
                intOf(m, "durationMinutes"), actors, creators, genres, aiSummary);
    }

    private static Person toPerson(Document p) {
        return new Person(intOf(p, "id"), p.getString("name"), p.getString("imageUrl"));
    }

    private static ReviewResponse toReview(int movieId, Document r) {
        return new ReviewResponse(intOf(r, "id"), movieId, intOf(r, "userId"), intOf(r, "rating"),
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