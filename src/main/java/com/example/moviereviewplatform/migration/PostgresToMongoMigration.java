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
            table("users", "users", "id username password_hash created_at updated_at", "id"),
            table("movies", "movies",
                    "id title release_year description poster_url trailer_url duration_minutes created_at updated_at",
                    "id"),
            table("actors", "actors", "id name image_url created_at updated_at", "id"),
            table("creators", "creators", "id name image_url created_at updated_at", "id"),
            table("genres", "genres", "id name", "id"),
            table("watchlists", "watchlists", "id user_id name created_at updated_at", "id"),
            table("movie_watchlists", "movieWatchlists", "watchlist_id movie_id added_at", "watchlist_id movie_id"),
            table("movie_actors", "movieActors", "movie_id actor_id", "movie_id actor_id"),
            table("movie_creators", "movieCreators", "movie_id creator_id", "movie_id creator_id"),
            table("movie_genres", "movieGenres", "movie_id genre_id", "movie_id genre_id"),
            table("reviews", "reviews", "id user_id movie_id rating text created_at updated_at", "id"),
            table("subscription_plans", "subscriptionPlans",
                    "id name price duration_days created_at updated_at", "id"),
            table("user_subscriptions", "userSubscriptions",
                    "id user_id plan_id started_at expires_at status created_at", "id")
    );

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

    private static void run() throws Exception {
        String databaseName = requiredEnvironment("MONGO_DATABASE");
        if (Set.of("admin", "config", "local").contains(databaseName)) {
            throw new IllegalArgumentException("A MongoDB system database cannot be used as the destination");
        }
        MongoClientSettings settings = MongoClientSettings.builder()
                .applyConnectionString(new ConnectionString(requiredEnvironment("MONGO_URI")))
                .readPreference(ReadPreference.primary())
                .build();
        if (!settings.getWriteConcern().isAcknowledged()) {
            throw new IllegalArgumentException("MongoDB requires acknowledged writes");
        }

        try (Connection source = DriverManager.getConnection(requiredEnvironment("DB_URL"),
                requiredEnvironment("DB_USER"), requiredEnvironment("DB_PASSWORD"));
             MongoClient client = MongoClients.create(settings)) {
            source.setReadOnly(true);
            source.setTransactionIsolation(Connection.TRANSACTION_REPEATABLE_READ);
            source.setAutoCommit(false);
            MongoDatabase destination = client.getDatabase(databaseName);
            if (destination.listCollectionNames().first() != null) {
                throw new IllegalStateException("Destination database is not empty");
            }
            checkSourceSchema(source);
            Map<String, Document> schemas = readSchemas();
            for (Table table : TABLES) {
                migrateTable(source, destination, table, schemas.get(table.collection()));
            }
            source.rollback();
        }
    }

    private static String requiredEnvironment(String name) {
        String value = System.getenv(name);
        if (value == null || value.isBlank()) {
            throw new IllegalArgumentException("Set environment variable " + name);
        }
        return value;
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
        Set<String> expectedTables = TABLES.stream().map(Table::sqlName)
                .collect(java.util.stream.Collectors.toSet());
        if (!actual.keySet().equals(expectedTables)) {
            throw new IllegalStateException("Unexpected PostgreSQL tables: " + actual.keySet()
                    + "; expected: " + expectedTables);
        }
        for (Table table : TABLES) {
            Map<String, String> columns = actual.get(table.sqlName());
            if (!columns.keySet().equals(Set.copyOf(table.columns()))) {
                throw new IllegalStateException("Unexpected columns in " + table.sqlName() + ": " + columns.keySet()
                        + "; expected: " + table.columns());
            }
            for (Map.Entry<String, String> column : columns.entrySet()) {
                if (column.getKey().endsWith("_at") && !column.getValue().equals("timestamp without time zone")) {
                    throw new IllegalStateException("Unexpected timestamp type for "
                            + table.sqlName() + "." + column.getKey() + ": " + column.getValue());
                }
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

        String query = "SELECT " + String.join(", ", table.columns()) + " FROM moviereview." + table.sqlName()
                + " ORDER BY " + String.join(", ", table.keys());
        long count = 0;
        try (PreparedStatement statement = source.prepareStatement(query)) {
            statement.setFetchSize(BATCH_SIZE);
            try (ResultSet rows = statement.executeQuery()) {
                List<Document> batch = new ArrayList<>(BATCH_SIZE);
                while (rows.next()) {
                    batch.add(convertRow(table, rows));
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
}
