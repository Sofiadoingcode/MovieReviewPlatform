package com.example.moviereviewplatform.migration;

import com.mongodb.ConnectionString;
import com.mongodb.MongoClientSettings;
import com.mongodb.ReadPreference;
import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import com.mongodb.client.model.CreateCollectionOptions;
import com.mongodb.client.model.IndexOptions;
import com.mongodb.client.model.ValidationOptions;
import org.bson.Document;
import org.bson.types.Decimal128;
import org.bson.types.ObjectId;

import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.time.LocalDateTime;
import java.time.ZoneOffset;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

public final class PostgresToMongoMigration {
    private static final int BATCH_SIZE = 500;
    private static final Path SCHEMA_DIRECTORY = Path.of("infra", "mongo");
    private static final List<Table> TABLES = List.of(
            table("users", "users", "id username password_hash role created_at updated_at", "id"),
            table("movies", "movies",
                    "id title release_year description poster_url trailer_url duration_minutes created_at updated_at",
                    "id"),
            table("movie_ai_summaries", "movieAiSummaries",
                    "id movie_id summary model created_at updated_at", "movie_id"),
            table("actors", "actors", "id name image_url created_at updated_at", "id"),
            table("creators", "creators", "id name image_url created_at updated_at", "id"),
            table("genres", "genres", "id name", "id"),
            table("subscription_plans", "subscriptionPlans",
                    "id name price duration_days created_at updated_at", "id"));

    private PostgresToMongoMigration() {
    }

    private record Table(String sqlName, String collection, List<String> columns, List<String> keys) {
    }

    private static Table table(String sqlName, String collection, String columns, String keys) {
        return new Table(sqlName, collection, List.of(columns.split(" ")), List.of(keys.split(" ")));
    }

    public static void main(String[] args) {
        try {
            run();
            System.out.println("Migration complete. PostgreSQL was not modified.");
        } catch (Exception e) {
            System.err.println("Migration failed: " + e.getMessage());
            System.err.println("The destination may contain a partial copy; do not use it as a complete migration.");
            System.exit(1);
        }
    }

    private static String requiredEnvironment(String name) {
        String value = System.getenv(name);
        if (value == null || value.isBlank()) {
            throw new IllegalArgumentException("Set environment variable " + name);
        }
        return value;
    }

    private static String camelCase(String value) {
        StringBuilder result = new StringBuilder();
        boolean capitalize = false;
        for (char character : value.toCharArray()) {
            if (character == '_') {
                capitalize = true;
            } else {
                result.append(capitalize ? Character.toUpperCase(character) : character);
                capitalize = false;
            }
        }
        return result.toString();
    }

    static boolean destinationIsEmpty() {
        String database = requiredEnvironment("MONGO_DATABASE");
        if (Set.of("admin", "config", "local").contains(database)) {
            throw new IllegalArgumentException("A MongoDB system database cannot be used as the destination");
        }
        try (MongoClient client = MongoClients.create(MongoClientSettings.builder()
                .applyConnectionString(new ConnectionString(requiredEnvironment("MONGO_URI"))).build())) {
            return client.getDatabase(database).listCollectionNames().first() == null;
        }
    }

    static void run() throws Exception {
        String databaseName = requiredEnvironment("MONGO_DATABASE");
        if (!destinationIsEmpty()) {
            throw new IllegalStateException("Destination database is not empty");
        }
        MongoClientSettings settings = MongoClientSettings.builder()
                .applyConnectionString(new ConnectionString(requiredEnvironment("MONGO_URI")))
                .readPreference(ReadPreference.primary())
                .build();
        if (!settings.getWriteConcern().isAcknowledged()) {
            throw new IllegalArgumentException("MongoDB requires acknowledged writes");
        }

        try (Connection source = DriverManager.getConnection(requiredEnvironment("POSTGRES_URL"),
                requiredEnvironment("POSTGRES_USER"), requiredEnvironment("POSTGRES_PASSWORD"));
                MongoClient client = MongoClients.create(settings)) {
            source.setReadOnly(true);
            source.setTransactionIsolation(Connection.TRANSACTION_REPEATABLE_READ);
            source.setAutoCommit(false);
            MongoDatabase destination = client.getDatabase(databaseName);
            checkSourceSchema(source);
            Map<String, Document> schemas = readSchemas();
            for (Table table : TABLES) {
                migrateTable(source, destination, table, schemas.get(table.collection()));
            }
            source.rollback();
        }
    }

    private static Map<String, Document> readSchemas() throws Exception {
        Map<String, Document> schemas = new HashMap<>();
        for (Table table : TABLES) {
            Path file = SCHEMA_DIRECTORY.resolve(table.collection() + "_MongoDBSchema.json");
            schemas.put(table.collection(), Document.parse(Files.readString(file)));
        }
        return schemas;
    }

    private static void checkSourceSchema(Connection source) throws Exception {
        Map<String, Map<String, String>> actual = new LinkedHashMap<>();
        String query = """
                SELECT c.table_name, c.column_name, c.data_type
                FROM information_schema.columns c
                JOIN information_schema.tables t
                  ON t.table_schema = c.table_schema AND t.table_name = c.table_name
                WHERE c.table_schema = 'moviereview' AND t.table_type = 'BASE TABLE'
                ORDER BY c.table_name, c.ordinal_position
                """;
        try (Statement statement = source.createStatement(); ResultSet result = statement.executeQuery(query)) {
            while (result.next()) {
                actual.computeIfAbsent(result.getString(1), ignored -> new LinkedHashMap<>())
                        .put(result.getString(2), result.getString(3));
            }
        }

        List<String> expectedTables = List.of("users", "movies", "movie_ai_summaries", "actors", "creators",
                "genres", "subscription_plans", "reviews", "watchlists", "movie_watchlists",
                "movie_actors", "movie_creators", "movie_genres", "user_subscriptions");

        Set<String> missingTables = new java.util.HashSet<>(expectedTables);
        missingTables.removeAll(actual.keySet());
        if (!missingTables.isEmpty()) {
            throw new IllegalStateException("Missing PostgreSQL tables: " + missingTables);
        }

        Map<String, List<String>> expectedColumns = Map.ofEntries(
                Map.entry("users", List.of("id", "username", "password_hash", "role", "created_at", "updated_at")),
                Map.entry("movies",
                        List.of("id", "title", "release_year", "description", "poster_url", "trailer_url",
                                "duration_minutes", "created_at", "updated_at")),
                Map.entry("movie_ai_summaries",
                        List.of("id", "movie_id", "summary", "model", "created_at", "updated_at")),
                Map.entry("actors", List.of("id", "name", "image_url", "created_at", "updated_at")),
                Map.entry("creators", List.of("id", "name", "image_url", "created_at", "updated_at")),
                Map.entry("genres", List.of("id", "name")),
                Map.entry("subscription_plans",
                        List.of("id", "name", "price", "duration_days", "created_at", "updated_at")),
                Map.entry("reviews",
                        List.of("id", "user_id", "movie_id", "rating", "text", "created_at", "updated_at")),
                Map.entry("watchlists", List.of("id", "user_id", "name", "created_at", "updated_at")),
                Map.entry("movie_watchlists", List.of("watchlist_id", "movie_id", "added_at")),
                Map.entry("movie_actors", List.of("movie_id", "actor_id")),
                Map.entry("movie_creators", List.of("movie_id", "creator_id")),
                Map.entry("movie_genres", List.of("movie_id", "genre_id")),
                Map.entry("user_subscriptions",
                        List.of("id", "user_id", "plan_id", "started_at", "expires_at", "status", "created_at")));

        for (Map.Entry<String, List<String>> entry : expectedColumns.entrySet()) {
            String tableName = entry.getKey();
            Set<String> expected = new java.util.HashSet<>(entry.getValue());
            Set<String> actualColumns = actual.getOrDefault(tableName, new HashMap<>()).keySet();
            if (!actualColumns.equals(expected)) {
                throw new IllegalStateException("Unexpected columns in " + tableName + ": " + actualColumns
                        + "; expected: " + expected);
            }
        }
    }

    private static void migrateTable(Connection source, MongoDatabase destination, Table table, Document schema)
            throws Exception {
        destination.createCollection(table.collection(), new CreateCollectionOptions()
                .validationOptions(new ValidationOptions().validator(schema)));
        MongoCollection<Document> collection = destination.getCollection(table.collection());
        Document index = new Document();
        table.keys().forEach(key -> index.append(camelCase(key), 1));
        collection.createIndex(index, new IndexOptions().unique(true));

        long count = switch (table.collection()) {
            case "movies" -> migrateMoviesWithEmbeddedData(source, collection, table);
            case "users" -> migrateUsersWithEmbeddedData(source, collection, table);
            default -> migrateSimpleTable(source, collection, table);
        };

        long sourceCount;
        try (Statement statement = source.createStatement();
                ResultSet result = statement.executeQuery("SELECT count(*) FROM moviereview." + table.sqlName())) {
            result.next();
            sourceCount = result.getLong(1);
        }
        long destinationCount = collection.countDocuments();
        if (count != sourceCount || count != destinationCount) {
            throw new IllegalStateException("Count mismatch for " + table.sqlName()
                    + ": read=" + count + ", PostgreSQL=" + sourceCount + ", MongoDB=" + destinationCount);
        }
        System.out.println(table.sqlName() + " -> " + table.collection() + ": " + count + " rows verified");
    }

    private static long migrateSimpleTable(Connection source, MongoCollection<Document> collection, Table table)
            throws Exception {
        String query = "SELECT " + String.join(", ", table.columns()) + " FROM moviereview." + table.sqlName()
                + " ORDER BY " + String.join(", ", table.keys());
        return processBatch(source, collection, query, table, (doc, row) -> {
        });
    }

    private static long migrateMoviesWithEmbeddedData(Connection source, MongoCollection<Document> collection,
            Table table)
            throws Exception {
        Map<Integer, List<Document>> movieReviews = loadMovieReviews(source);
        Map<Integer, List<Document>> movieCreators = loadMovieCreators(source);
        Map<Integer, List<Document>> movieActors = loadMovieActors(source);
        Map<Integer, List<Document>> movieGenres = loadMovieGenres(source);

        String query = "SELECT " + String.join(", ", table.columns()) + " FROM moviereview.movies ORDER BY id";
        return processBatch(source, collection, query, table, (doc, row) -> {
            int movieId = row.getInt("id");
            if (movieReviews.containsKey(movieId)) {
                doc.put("reviews", movieReviews.get(movieId));
            }
            if (movieCreators.containsKey(movieId)) {
                doc.put("movieCreators", movieCreators.get(movieId));
            }
            if (movieActors.containsKey(movieId)) {
                doc.put("movieActors", movieActors.get(movieId));
            }
            if (movieGenres.containsKey(movieId)) {
                doc.put("movieGenres", movieGenres.get(movieId));
            }
        });
    }

    private static long migrateUsersWithEmbeddedData(Connection source, MongoCollection<Document> collection,
            Table table)
            throws Exception {
        Map<Integer, List<Document>> userWatchlists = loadUserWatchlists(source);
        Map<Integer, List<Document>> userSubscriptions = loadUserSubscriptions(source);

        String query = "SELECT " + String.join(", ", table.columns()) + " FROM moviereview.users ORDER BY id";
        return processBatch(source, collection, query, table, (doc, row) -> {
            int userId = row.getInt("id");
            if (userWatchlists.containsKey(userId)) {
                doc.put("watchlists", userWatchlists.get(userId));
            }
            if (userSubscriptions.containsKey(userId)) {
                doc.put("userSubscriptions", userSubscriptions.get(userId));
            }
        });
    }

    @FunctionalInterface
    private interface DocumentEnricher {
        void enrich(Document doc, ResultSet row) throws Exception;
    }

    private static long processBatch(Connection source, MongoCollection<Document> collection, String query, Table table,
            DocumentEnricher enricher) throws Exception {
        long count = 0;
        try (PreparedStatement statement = source.prepareStatement(query)) {
            statement.setFetchSize(BATCH_SIZE);
            try (ResultSet rows = statement.executeQuery()) {
                List<Document> batch = new ArrayList<>(BATCH_SIZE);
                while (rows.next()) {
                    Document doc = convertRow(table, rows);
                    enricher.enrich(doc, rows);
                    batch.add(doc);
                    if (batch.size() == BATCH_SIZE) {
                        writeAndVerify(collection, batch);
                        count += batch.size();
                        batch.clear();
                    }
                }
                if (!batch.isEmpty()) {
                    writeAndVerify(collection, batch);
                    count += batch.size();
                }
            }
        }
        return count;
    }

    private static Map<Integer, List<Document>> loadMovieReviews(Connection source) throws Exception {
        Map<Integer, List<Document>> result = new HashMap<>();
        String query = "SELECT id, movie_id, user_id, rating, text, created_at, updated_at FROM moviereview.reviews ORDER BY movie_id, id";
        try (Statement statement = source.createStatement(); ResultSet rows = statement.executeQuery(query)) {
            while (rows.next()) {
                int movieId = rows.getInt("movie_id");
                Document review = new Document()
                        .append("id", rows.getInt("id"))
                        .append("userId", rows.getInt("user_id"))
                        .append("rating", rows.getInt("rating"))
                        .append("text", rows.getObject("text"));

                LocalDateTime createdAt = rows.getObject("created_at", LocalDateTime.class);
                LocalDateTime updatedAt = rows.getObject("updated_at", LocalDateTime.class);
                if (createdAt != null) {
                    review.append("createdAt", Date.from(createdAt.toInstant(ZoneOffset.UTC)));
                }
                if (updatedAt != null) {
                    review.append("updatedAt", Date.from(updatedAt.toInstant(ZoneOffset.UTC)));
                }

                result.computeIfAbsent(movieId, k -> new ArrayList<>()).add(review);
            }
        }
        return result;
    }

    private static Map<Integer, List<Document>> loadMovieCreators(Connection source) throws Exception {
        Map<Integer, List<Document>> result = new HashMap<>();
        String query = """
                SELECT mc.movie_id, c.id, c.name, c.image_url, c.created_at, c.updated_at
                FROM moviereview.movie_creators mc
                JOIN moviereview.creators c ON mc.creator_id = c.id
                ORDER BY mc.movie_id, c.id""";
        try (Statement statement = source.createStatement(); ResultSet rows = statement.executeQuery(query)) {
            while (rows.next()) {
                int movieId = rows.getInt("movie_id");
                Document creator = new Document()
                        .append("creatorId", rows.getInt("id"))
                        .append("name", rows.getObject("name"))
                        .append("imageUrl", rows.getObject("image_url"));

                LocalDateTime createdAt = rows.getObject("created_at", LocalDateTime.class);
                LocalDateTime updatedAt = rows.getObject("updated_at", LocalDateTime.class);
                if (createdAt != null) {
                    creator.append("createdAt", Date.from(createdAt.toInstant(ZoneOffset.UTC)));
                }
                if (updatedAt != null) {
                    creator.append("updatedAt", Date.from(updatedAt.toInstant(ZoneOffset.UTC)));
                }

                result.computeIfAbsent(movieId, k -> new ArrayList<>()).add(creator);
            }
        }
        return result;
    }

    private static Map<Integer, List<Document>> loadMovieActors(Connection source) throws Exception {
        Map<Integer, List<Document>> result = new HashMap<>();
        String query = """
                SELECT ma.movie_id, a.id, a.name, a.image_url, a.created_at, a.updated_at
                FROM moviereview.movie_actors ma
                JOIN moviereview.actors a ON ma.actor_id = a.id
                ORDER BY ma.movie_id, a.id""";
        try (Statement statement = source.createStatement(); ResultSet rows = statement.executeQuery(query)) {
            while (rows.next()) {
                int movieId = rows.getInt("movie_id");
                Document actor = new Document()
                        .append("actorId", rows.getInt("id"))
                        .append("name", rows.getObject("name"))
                        .append("imageUrl", rows.getObject("image_url"));

                LocalDateTime createdAt = rows.getObject("created_at", LocalDateTime.class);
                LocalDateTime updatedAt = rows.getObject("updated_at", LocalDateTime.class);
                if (createdAt != null) {
                    actor.append("createdAt", Date.from(createdAt.toInstant(ZoneOffset.UTC)));
                }
                if (updatedAt != null) {
                    actor.append("updatedAt", Date.from(updatedAt.toInstant(ZoneOffset.UTC)));
                }

                result.computeIfAbsent(movieId, k -> new ArrayList<>()).add(actor);
            }
        }
        return result;
    }

    private static Map<Integer, List<Document>> loadMovieGenres(Connection source) throws Exception {
        Map<Integer, List<Document>> result = new HashMap<>();
        String query = """
                SELECT mg.movie_id, g.id, g.name
                FROM moviereview.movie_genres mg
                JOIN moviereview.genres g ON mg.genre_id = g.id
                ORDER BY mg.movie_id, g.id""";
        try (Statement statement = source.createStatement(); ResultSet rows = statement.executeQuery(query)) {
            while (rows.next()) {
                int movieId = rows.getInt("movie_id");
                Document genre = new Document()
                        .append("genreId", rows.getInt("id"))
                        .append("name", rows.getObject("name"));

                result.computeIfAbsent(movieId, k -> new ArrayList<>()).add(genre);
            }
        }
        return result;
    }

    static Map<Integer, List<Document>> loadUserWatchlists(Connection source) throws Exception {
        Map<Integer, List<Document>> result = new HashMap<>();

        Map<Integer, List<Document>> watchlistMovies = new HashMap<>();
        String movieQuery = "SELECT watchlist_id, movie_id, added_at FROM moviereview.movie_watchlists ORDER BY watchlist_id, movie_id";
        try (Statement stmt = source.createStatement(); ResultSet rows = stmt.executeQuery(movieQuery)) {
            while (rows.next()) {
                int watchlistId = rows.getInt("watchlist_id");
                Document entry = new Document("movieId", rows.getInt("movie_id"));
                LocalDateTime addedAt = rows.getObject("added_at", LocalDateTime.class);
                if (addedAt != null) {
                    entry.append("addedAt", Date.from(addedAt.toInstant(ZoneOffset.UTC)));
                }
                watchlistMovies.computeIfAbsent(watchlistId, k -> new ArrayList<>()).add(entry);
            }
        }

        String query = """
                SELECT w.user_id, w.id, w.name, w.created_at, w.updated_at
                FROM moviereview.watchlists w
                ORDER BY w.user_id, w.id""";
        try (Statement statement = source.createStatement(); ResultSet rows = statement.executeQuery(query)) {
            while (rows.next()) {
                int userId = rows.getInt("user_id");
                int watchlistId = rows.getInt("id");

                Document watchlist = new Document()
                        .append("id", watchlistId)
                        .append("name", rows.getObject("name"));

                LocalDateTime createdAt = rows.getObject("created_at", LocalDateTime.class);
                LocalDateTime updatedAt = rows.getObject("updated_at", LocalDateTime.class);
                if (createdAt != null) {
                    watchlist.append("createdAt", Date.from(createdAt.toInstant(ZoneOffset.UTC)));
                }
                if (updatedAt != null) {
                    watchlist.append("updatedAt", Date.from(updatedAt.toInstant(ZoneOffset.UTC)));
                }

                watchlist.append("movies", watchlistMovies.getOrDefault(watchlistId, new ArrayList<>()));

                result.computeIfAbsent(userId, k -> new ArrayList<>()).add(watchlist);
            }
        }
        return result;
    }

    private static Map<Integer, List<Document>> loadUserSubscriptions(Connection source) throws Exception {
        Map<Integer, List<Document>> result = new HashMap<>();
        String query = """
                SELECT user_id, id, plan_id, started_at, expires_at, status, created_at
                FROM moviereview.user_subscriptions
                ORDER BY user_id, id""";
        try (Statement statement = source.createStatement(); ResultSet rows = statement.executeQuery(query)) {
            while (rows.next()) {
                int userId = rows.getInt("user_id");
                Document subscription = new Document()
                        .append("id", rows.getInt("id"))
                        .append("planId", rows.getInt("plan_id"))
                        .append("status", rows.getObject("status"));

                LocalDateTime startedAt = rows.getObject("started_at", LocalDateTime.class);
                LocalDateTime expiresAt = rows.getObject("expires_at", LocalDateTime.class);
                LocalDateTime createdAt = rows.getObject("created_at", LocalDateTime.class);

                if (startedAt != null) {
                    subscription.append("startedAt", Date.from(startedAt.toInstant(ZoneOffset.UTC)));
                }
                if (expiresAt != null) {
                    subscription.append("expiresAt", Date.from(expiresAt.toInstant(ZoneOffset.UTC)));
                }
                if (createdAt != null) {
                    subscription.append("createdAt", Date.from(createdAt.toInstant(ZoneOffset.UTC)));
                }

                result.computeIfAbsent(userId, k -> new ArrayList<>()).add(subscription);
            }
        }
        return result;
    }

    private static Document convertRow(Table table, ResultSet row) throws Exception {
        Document document = new Document("_id", new ObjectId());
        Document remainders = new Document();
        for (String column : table.columns()) {
            String field = camelCase(column);
            Object value;
            if (column.endsWith("_at")) {
                LocalDateTime timestamp = row.getObject(column, LocalDateTime.class);
                if (timestamp == null) {
                    value = null;
                } else {
                    remainders.append(field, (timestamp.getNano() / 1000) % 1000);
                    value = Date.from(timestamp.toInstant(ZoneOffset.UTC));
                }
            } else {
                value = row.getObject(column);
                if (value instanceof BigDecimal decimal) {
                    value = new Decimal128(decimal);
                }
            }
            document.append(field, value);
        }
        if (!remainders.isEmpty()) {
            document.append("postgresTimestampMicroseconds", remainders);
        }
        return document;
    }

    private static void writeAndVerify(MongoCollection<Document> collection, List<Document> documents) {
        collection.insertMany(documents);
        Map<ObjectId, Document> expected = new HashMap<>();
        for (Document document : documents) {
            expected.put(document.getObjectId("_id"), document);
        }
        Map<ObjectId, Document> actual = new HashMap<>();
        for (Document document : collection.find(new Document("_id", new Document("$in", expected.keySet())))) {
            actual.put(document.getObjectId("_id"), document);
        }
        if (!actual.equals(expected)) {
            throw new IllegalStateException("Read-back verification failed for " + collection.getNamespace());
        }
    }

}
