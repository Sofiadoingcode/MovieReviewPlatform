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
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.neo4j.driver.Driver;
import org.neo4j.driver.Record;
import org.neo4j.driver.Session;
import org.neo4j.driver.SessionConfig;
import org.neo4j.driver.TransactionCallback;
import org.neo4j.driver.TransactionContext;
import org.neo4j.driver.Value;
import org.neo4j.driver.exceptions.ClientException;
import org.neo4j.driver.types.MapAccessor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Repository;

@Repository
public class Neo4jDataAccess implements DataAccess, ApplicationRunner {
    private static final Logger log = LoggerFactory.getLogger(Neo4jDataAccess.class);

    private static final String MOVIE_FILTER = """
            MATCH (m:movie)
            WHERE $q IS NULL
               OR toLower(m.title) CONTAINS $q
               OR toLower(coalesce(m.description, '')) CONTAINS $q
               OR EXISTS { MATCH (a:actor)-[:acted_in]->(m) WHERE toLower(a.name) CONTAINS $q }
               OR EXISTS { MATCH (c:creator)-[:created]->(m) WHERE toLower(c.name) CONTAINS $q }
               OR EXISTS { MATCH (m)-[:in_genre]->(g:genre) WHERE toLower(g.name) CONTAINS $q }
            """;

    private final Driver driver;
    private final SessionConfig sessionConfig;
    private final boolean initSchema;

    public Neo4jDataAccess(Driver driver,
                           @org.springframework.beans.factory.annotation.Value("${spring.data.neo4j.database:neo4j}") String database,
                           @org.springframework.beans.factory.annotation.Value("${app.nosql.init-schema:true}") boolean initSchema) {
        this.driver = driver;
        this.sessionConfig = SessionConfig.forDatabase(database);
        this.initSchema = initSchema;
    }

    @Override
    public DatabaseType type() {
        return DatabaseType.neo4j;
    }

    @Override
    public void run(ApplicationArguments args) {
        if (!initSchema) {
            return;
        }
        List<String> constraints = List.of(
                "CREATE CONSTRAINT IF NOT EXISTS FOR (n:user) REQUIRE n.id IS UNIQUE",
                "CREATE CONSTRAINT IF NOT EXISTS FOR (n:movie) REQUIRE n.id IS UNIQUE",
                "CREATE CONSTRAINT IF NOT EXISTS FOR (n:review) REQUIRE n.id IS UNIQUE",
                "CREATE CONSTRAINT IF NOT EXISTS FOR (n:movieAiSummary) REQUIRE n.id IS UNIQUE",
                "CREATE CONSTRAINT IF NOT EXISTS FOR (n:user) REQUIRE n.username IS UNIQUE",
                "CREATE CONSTRAINT IF NOT EXISTS FOR (n:review) REQUIRE (n.userId, n.movieId) IS UNIQUE",
                "CREATE CONSTRAINT IF NOT EXISTS FOR (n:idSequence) REQUIRE n.name IS UNIQUE");
        try (Session session = driver.session(sessionConfig)) {
            constraints.forEach(cypher -> session.run(cypher).consume());
        } catch (RuntimeException e) {
            log.warn("Could not create Neo4j constraints; /api/neo4j endpoints may fail: {}", e.getMessage());
        }
    }

    @Override
    public PageResponse<MovieSummary> findMovies(String keyword, int page, int size) {
        String q = keyword == null || keyword.isBlank() ? null : keyword.strip().toLowerCase();
        return read(tx -> {
            long total = tx.run(MOVIE_FILTER + "RETURN count(m) AS total", params("q", q))
                    .single().get("total").asLong();
            List<MovieSummary> content = tx.run(MOVIE_FILTER + "RETURN m ORDER BY m.id SKIP $skip LIMIT $limit",
                            params("q", q, "skip", (long) page * size, "limit", size))
                    .list(r -> toSummary(r.get("m")));
            return PageResponse.of(content, page, size, total);
        });
    }

    @Override
    public Optional<MovieDetails> findMovie(int movieId) {
        return read(tx -> tx.run("""
                        MATCH (m:movie {id: $id})
                        RETURN m,
                               [(a:actor)-[:acted_in]->(m) | a] AS actors,
                               [(c:creator)-[:created]->(m) | c] AS creators,
                               [(m)-[:in_genre]->(g:genre) | g] AS genres,
                               head([(m)-[:has_summary]->(s:movieAiSummary) | s.summary]) AS aiSummary
                        """, params("id", movieId))
                .stream().findFirst()
                .map(r -> {
                    Comparator<Person> byName = Comparator.comparing(Person::name).thenComparing(Person::id);
                    return toDetails(r.get("m"),
                            r.get("actors").asList(Neo4jDataAccess::toPerson).stream().sorted(byName).toList(),
                            r.get("creators").asList(Neo4jDataAccess::toPerson).stream().sorted(byName).toList(),
                            r.get("genres").asList(g -> new Genre(integer(g.get("id")), text(g.get("name"))))
                                    .stream()
                                    .sorted(Comparator.comparing(Genre::name).thenComparing(Genre::id))
                                    .toList(),
                            text(r.get("aiSummary")));
                }));
    }

    @Override
    public boolean movieExists(int movieId) {
        return exists("MATCH (n:movie {id: $id}) RETURN count(n) > 0 AS found", params("id", movieId));
    }

    @Override
    public Optional<AverageRating> findAverageRating(int movieId) {
        return read(tx -> tx.run("""
                        MATCH (m:movie {id: $id})
                        OPTIONAL MATCH (r:review)-[:reviews_a]->(m)
                        RETURN m.id AS movieId, avg(r.rating) AS averageRating
                        """, params("id", movieId))
                .stream().findFirst().map(record -> {
                    Value average = record.get("averageRating");
                    return new AverageRating(record.get("movieId").asInt(),
                            average.isNull() ? null : BigDecimal.valueOf(average.asDouble()));
                }));
    }

    @Override
    public MovieDetails createMovie(CreateMovieRequest request) {
        return write(tx -> {
            Record r = tx.run("""
                    CREATE (m:movie {id: $id, title: $title, releaseYear: $releaseYear,
                                     description: $description, posterUrl: $posterUrl, trailerUrl: $trailerUrl,
                                     durationMinutes: $durationMinutes, createdAt: $now, updatedAt: $now})
                    RETURN m
                    """, params("id", nextId(tx, "movie"), "title", request.title(),
                    "releaseYear", request.releaseYear(), "description", request.description(),
                    "posterUrl", request.posterUrl(), "trailerUrl", request.trailerUrl(),
                    "durationMinutes", request.durationMinutes(), "now", LocalDateTime.now())).single();
            return toDetails(r.get("m"), List.of(), List.of(), List.of(), null);
        });
    }

    @Override
    public boolean saveAiSummary(int movieId, String summary, String model) {
        if (!movieExists(movieId)) {
            return false;
        }
        write(tx -> tx.run("""
                        MATCH (m:movie {id: $movieId})
                        MERGE (s:movieAiSummary {movieId: $movieId})
                        ON CREATE SET s.id = $id, s.createdAt = $now
                        SET s.summary = $summary, s.model = $model, s.updatedAt = $now
                        MERGE (m)-[:has_summary]->(s)
                        """, params("movieId", movieId, "id", nextId(tx, "movieAiSummary"),
                "summary", summary, "model", model, "now", LocalDateTime.now())).consume());
        return true;
    }

    @Override
    public boolean deleteMovie(int movieId) {
        return write(tx -> tx.run("""
                MATCH (m:movie {id: $id})
                OPTIONAL MATCH (r:review)-[:reviews_a]->(m)
                OPTIONAL MATCH (m)-[:has_summary]->(s:movieAiSummary)
                DETACH DELETE r, s, m
                """, params("id", movieId)).consume().counters().nodesDeleted() > 0);
    }

    @Override
    public Optional<Person> findActor(int actorId) {
        return findPerson("actor", actorId);
    }

    @Override
    public List<MovieSummary> findActorMovies(int actorId) {
        return read(tx -> tx.run("MATCH (:actor {id: $id})-[:acted_in]->(m:movie) RETURN m ORDER BY m.id",
                        params("id", actorId))
                .list(r -> toSummary(r.get("m"))));
    }

    @Override
    public Optional<Person> findCreator(int creatorId) {
        return findPerson("creator", creatorId);
    }

    @Override
    public List<MovieSummary> findCreatorMovies(int creatorId) {
        return read(tx -> tx.run("MATCH (:creator {id: $id})-[:created]->(m:movie) RETURN m ORDER BY m.id",
                        params("id", creatorId))
                .list(r -> toSummary(r.get("m"))));
    }

    private Optional<Person> findPerson(String label, int personId) {
        return read(tx -> tx.run("MATCH (p:" + label + " {id: $id}) RETURN p", params("id", personId))
                .stream().findFirst()
                .map(r -> toPerson(r.get("p"))));
    }

    @Override
    public PageResponse<MovieReview> findReviews(int movieId, int page, int size) {
        String match = "MATCH (u:user)-[:writes_a]->(r:review)-[:reviews_a]->(:movie {id: $movieId}) ";
        return read(tx -> {
            long total = tx.run(match + "RETURN count(r) AS total", params("movieId", movieId))
                    .single().get("total").asLong();
            List<MovieReview> content = tx.run(match + """
                            RETURN r, u.username AS username
                            ORDER BY r.createdAt DESC, r.id DESC SKIP $skip LIMIT $limit
                            """, params("movieId", movieId, "skip", (long) page * size, "limit", size))
                    .list(rec -> {
                        Value r = rec.get("r");
                        return new MovieReview(integer(r.get("id")), integer(r.get("userId")),
                                text(rec.get("username")), integer(r.get("rating")), text(r.get("text")),
                                time(r.get("createdAt")), time(r.get("updatedAt")));
                    });
            return PageResponse.of(content, page, size, total);
        });
    }

    @Override
    public Optional<ReviewResponse> findReview(int movieId, int reviewId) {
        return read(tx -> tx.run("MATCH (r:review {id: $reviewId})-[:reviews_a]->(:movie {id: $movieId}) RETURN r",
                        params("reviewId", reviewId, "movieId", movieId))
                .stream().findFirst()
                .map(r -> toReview(r.get("r"))));
    }

    @Override
    public boolean reviewExists(int userId, int movieId) {
        return exists("MATCH (r:review {userId: $userId, movieId: $movieId}) RETURN count(r) > 0 AS found",
                params("userId", userId, "movieId", movieId));
    }

    @Override
    public ReviewResponse createReview(int userId, int movieId, int rating, String text) {
        return write(tx -> toReview(tx.run("""
                MATCH (u:user {id: $userId}), (m:movie {id: $movieId})
                CREATE (u)-[:writes_a]->(r:review {id: $id, userId: $userId, movieId: $movieId, rating: $rating,
                                                   text: $text, createdAt: $now, updatedAt: $now})-[:reviews_a]->(m)
                RETURN r
                """, params("id", nextId(tx, "review"), "userId", userId, "movieId", movieId,
                "rating", rating, "text", text, "now", LocalDateTime.now())).single().get("r")));
    }

    @Override
    public Optional<UserAccount> findUser(int userId) {
        return findUserWhere("{id: $value}", userId);
    }

    @Override
    public Optional<UserAccount> findUserByUsername(String username) {
        return findUserWhere("{username: $value}", username);
    }

    private Optional<UserAccount> findUserWhere(String properties, Object value) {
        return read(tx -> tx.run("MATCH (u:user " + properties + ") RETURN u", params("value", value))
                .stream().findFirst()
                .map(r -> toAccount(r.get("u"))));
    }

    @Override
    public boolean usernameExists(String username) {
        return exists("MATCH (u:user {username: $username}) RETURN count(u) > 0 AS found",
                params("username", username));
    }

    @Override
    public UserAccount createUser(String username, String passwordHash) {
        return write(tx -> toAccount(tx.run("""
                CREATE (u:user {id: $id, username: $username, passwordHash: $passwordHash,
                                role: $role, createdAt: $now, updatedAt: $now})
                RETURN u
                """, params("id", nextId(tx, "user"), "username", username, "passwordHash", passwordHash,
                "role", Role.USER.name(), "now", LocalDateTime.now())).single().get("u")));
    }

    @Override
    public UserAccount updateUser(int userId, String username, String passwordHash) {
        return write(tx -> toAccount(tx.run("""
                MATCH (u:user {id: $id})
                SET u.username = $username, u.passwordHash = $passwordHash, u.updatedAt = $now
                RETURN u
                """, params("id", userId, "username", username, "passwordHash", passwordHash,
                "now", LocalDateTime.now())).single().get("u")));
    }

    @Override
    public boolean deleteUser(int userId) {
        return write(tx -> tx.run("""
                MATCH (u:user {id: $id})
                OPTIONAL MATCH (u)-[:writes_a]->(r:review)
                OPTIONAL MATCH (u)-[:has_a]->(w:watchlist)
                DETACH DELETE r, w, u
                """, params("id", userId)).consume().counters().nodesDeleted() > 0);
    }

    @Override
    public List<SubscriptionPlanDto> findPlans() {
        return read(tx -> tx.run("MATCH (p:subscriptionPlan) RETURN p ORDER BY p.id")
                .list(r -> toPlan(r.get("p"))));
    }

    @Override
    public Optional<SubscriptionPlanDto> findPlan(int planId) {
        return read(tx -> tx.run("MATCH (p:subscriptionPlan {id: $id}) RETURN p", params("id", planId))
                .stream().findFirst()
                .map(r -> toPlan(r.get("p"))));
    }

    @Override
    public UserSubscriptionDto createSubscription(int userId, int planId, LocalDateTime startedAt,
                                                  LocalDateTime expiresAt, SubscriptionStatus status) {
        return write(tx -> toSubscription(tx.run("""
                MATCH (u:user {id: $userId}), (p:subscriptionPlan {id: $planId})
                CREATE (u)-[s:is_subscribed {id: $id, userId: $userId, planId: $planId, startedAt: $startedAt,
                                             expiresAt: $expiresAt, status: $status, createdAt: $now}]->(p)
                RETURN s, p
                """, params("id", nextId(tx, "is_subscribed"), "userId", userId, "planId", planId,
                "startedAt", startedAt, "expiresAt", expiresAt, "status", status.name(),
                "now", LocalDateTime.now())).single()));
    }

    @Override
    public List<UserSubscriptionDto> findSubscriptions(int userId, SubscriptionStatus status) {
        return read(tx -> tx.run("""
                        MATCH (:user {id: $userId})-[s:is_subscribed]->(p:subscriptionPlan)
                        WHERE $status IS NULL OR s.status = $status
                        RETURN s, p ORDER BY s.startedAt DESC, s.id DESC
                        """, params("userId", userId, "status", status == null ? null : status.name()))
                .list(Neo4jDataAccess::toSubscription));
    }

    @Override
    public Optional<UserSubscriptionDto> findSubscription(int userId, int subscriptionId) {
        return read(tx -> tx.run("""
                        MATCH (:user {id: $userId})-[s:is_subscribed {id: $id}]->(p:subscriptionPlan)
                        RETURN s, p
                        """, params("userId", userId, "id", subscriptionId))
                .stream().findFirst()
                .map(Neo4jDataAccess::toSubscription));
    }

    @Override
    public Optional<Integer> findWatchlistOwnerId(int watchlistId) {
        return read(tx -> tx.run("MATCH (u:user)-[:has_a]->(:watchlist {id: $id}) RETURN u.id AS userId",
                        params("id", watchlistId))
                .stream().findFirst()
                .map(r -> integer(r.get("userId"))));
    }

    @Override
    public boolean watchlistContains(int watchlistId, int movieId) {
        return exists("""
                MATCH (:watchlist {id: $watchlistId})-[c:contains_a]->(:movie {id: $movieId})
                RETURN count(c) > 0 AS found
                """, params("watchlistId", watchlistId, "movieId", movieId));
    }

    @Override
    public WatchlistMovieResponse addMovieToWatchlist(int watchlistId, int movieId) {
        // MERGE never creates a second relationship, even if two requests race
        return write(tx -> {
            Record r = tx.run("""
                    MATCH (w:watchlist {id: $watchlistId}), (m:movie {id: $movieId})
                    MERGE (w)-[c:contains_a {watchlistId: $watchlistId, movieId: $movieId}]->(m)
                    ON CREATE SET c.addedAt = $now
                    RETURN c.addedAt AS addedAt
                    """, params("watchlistId", watchlistId, "movieId", movieId,
                    "now", LocalDateTime.now())).single();
            return new WatchlistMovieResponse(watchlistId, movieId, time(r.get("addedAt")));
        });
    }

    @Override
    public boolean removeMovieFromWatchlist(int watchlistId, int movieId) {
        return write(tx -> tx.run("""
                MATCH (:watchlist {id: $watchlistId})-[c:contains_a]->(:movie {id: $movieId})
                DELETE c
                """, params("watchlistId", watchlistId, "movieId", movieId))
                .consume().counters().relationshipsDeleted() > 0);
    }

    @Override
    public boolean watchlistNameExists(int userId, String name) {
        return exists("""
                MATCH (:user {id: $userId})-[h:has_a]->(:watchlist {name: $name})
                RETURN count(h) > 0 AS found
                """, params("userId", userId, "name", name));
    }

    @Override
    public WatchlistResponse createWatchlist(int userId, String name) {
        // the NOT EXISTS guard makes the check and the create one transaction
        return write(tx -> {
            int id = nextId(tx, "watchlist");
            Record r = tx.run("""
                    MATCH (u:user {id: $userId})
                    WHERE NOT EXISTS { (u)-[:has_a]->(:watchlist {name: $name}) }
                    CREATE (u)-[:has_a]->(w:watchlist {id: $id, userId: $userId, name: $name,
                                                       createdAt: $now, updatedAt: $now})
                    RETURN w.createdAt AS createdAt
                    """, params("userId", userId, "name", name, "id", id, "now", LocalDateTime.now()))
                    .stream().findFirst()
                    .orElseThrow(() -> new DataIntegrityViolationException(
                            "User " + userId + " already has a watchlist named " + name));
            return new WatchlistResponse(id, name, time(r.get("createdAt")));
        });
    }

    @Override
    public List<WatchlistSummaryResponse> findWatchlists(int userId) {
        return read(tx -> tx.run("""
                        MATCH (:user {id: $userId})-[:has_a]->(w:watchlist)
                        OPTIONAL MATCH (w)-[c:contains_a]->(:movie)
                        RETURN w, count(c) AS movieCount
                        ORDER BY w.id
                        """, params("userId", userId))
                .list(r -> new WatchlistSummaryResponse(integer(r.get("w").get("id")),
                        text(r.get("w").get("name")), time(r.get("w").get("createdAt")),
                        r.get("movieCount").asInt())));
    }

    @Override
    public Optional<WatchlistDetailResponse> findWatchlist(int watchlistId) {
        return read(tx -> {
            List<Record> rows = tx.run("""
                    MATCH (w:watchlist {id: $id})
                    OPTIONAL MATCH (w)-[c:contains_a]->(m:movie)
                    RETURN w, m.id AS movieId, m.title AS title, c.addedAt AS addedAt
                    ORDER BY c.addedAt, m.id
                    """, params("id", watchlistId)).list();
            if (rows.isEmpty()) {
                return Optional.empty();
            }
            Value w = rows.get(0).get("w");
            List<WatchlistEntryResponse> movies = rows.stream()
                    .filter(r -> !r.get("movieId").isNull())
                    .map(r -> new WatchlistEntryResponse(integer(r.get("movieId")), text(r.get("title")),
                            time(r.get("addedAt"))))
                    .toList();
            return Optional.of(new WatchlistDetailResponse(integer(w.get("id")), text(w.get("name")),
                    time(w.get("createdAt")), movies));
        });
    }

    private static int nextId(TransactionContext tx, String name) {
        String currentMax = name.equals("is_subscribed")
                ? "MATCH ()-[x:is_subscribed]->() RETURN coalesce(max(x.id), 0) AS maxId"
                : "MATCH (x:" + name + ") RETURN coalesce(max(x.id), 0) AS maxId";
        return tx.run("CALL { " + currentMax + " } "
                        + "MERGE (s:idSequence {name: $name}) "
                        + "WITH s, maxId, coalesce(s.value, 0) AS current "
                        + "SET s.value = CASE WHEN current < maxId THEN maxId ELSE current END + 1 "
                        + "RETURN s.value AS id",
                params("name", name)).single().get("id").asInt();
    }

    private <T> T read(TransactionCallback<T> work) {
        try (Session session = driver.session(sessionConfig)) {
            return session.executeRead(work);
        }
    }

    private <T> T write(TransactionCallback<T> work) {
        try (Session session = driver.session(sessionConfig)) {
            return session.executeWrite(work);
        } catch (ClientException e) {
            if ("Neo.ClientError.Schema.ConstraintValidationFailed".equals(e.code())) {
                throw new DataIntegrityViolationException(e.getMessage(), e);
            }
            throw e;
        }
    }

    private boolean exists(String cypher, Map<String, Object> params) {
        return read(tx -> tx.run(cypher, params).single().get("found").asBoolean());
    }

    private static Map<String, Object> params(Object... keysAndValues) {
        Map<String, Object> params = new HashMap<>();
        for (int i = 0; i < keysAndValues.length; i += 2) {
            params.put((String) keysAndValues[i], keysAndValues[i + 1]);
        }
        return params;
    }

    private static Integer integer(Value v) {
        return v.isNull() ? null : v.asInt();
    }

    private static String text(Value v) {
        return v.isNull() ? null : v.asString();
    }

    private static LocalDateTime time(Value v) {
        return v.isNull() ? null : v.asLocalDateTime();
    }

    private static MovieSummary toSummary(MapAccessor m) {
        return new MovieSummary(integer(m.get("id")), text(m.get("title")), integer(m.get("releaseYear")),
                text(m.get("posterUrl")));
    }

    private static MovieDetails toDetails(MapAccessor m, List<Person> actors, List<Person> creators,
                                          List<Genre> genres, String aiSummary) {
        return new MovieDetails(integer(m.get("id")), text(m.get("title")), integer(m.get("releaseYear")),
                text(m.get("description")), text(m.get("posterUrl")), text(m.get("trailerUrl")),
                integer(m.get("durationMinutes")), actors, creators, genres, aiSummary);
    }

    private static Person toPerson(MapAccessor p) {
        return new Person(integer(p.get("id")), text(p.get("name")), text(p.get("imageUrl")));
    }

    private static ReviewResponse toReview(MapAccessor r) {
        return new ReviewResponse(integer(r.get("id")), integer(r.get("movieId")), integer(r.get("userId")),
                integer(r.get("rating")), text(r.get("text")), time(r.get("createdAt")), time(r.get("updatedAt")));
    }

    private static UserAccount toAccount(MapAccessor u) {
        return new UserAccount(integer(u.get("id")), text(u.get("username")), text(u.get("passwordHash")),
                Role.fromStored(text(u.get("role"))),
                time(u.get("createdAt")), time(u.get("updatedAt")));
    }

    private static SubscriptionPlanDto toPlan(MapAccessor p) {
        Value price = p.get("price");
        return new SubscriptionPlanDto(integer(p.get("id")), text(p.get("name")),
                price.isNull() ? null : new BigDecimal(price.asObject().toString()),
                integer(p.get("durationDays")), time(p.get("createdAt")), time(p.get("updatedAt")));
    }

    private static UserSubscriptionDto toSubscription(Record r) {
        Value s = r.get("s");
        return new UserSubscriptionDto(integer(s.get("id")), integer(s.get("userId")), integer(s.get("planId")),
                time(s.get("startedAt")), time(s.get("expiresAt")),
                SubscriptionStatus.valueOf(s.get("status").asString()), time(s.get("createdAt")),
                toPlan(r.get("p")));
    }
}
