package com.example.moviereviewplatform.migration;

import org.neo4j.driver.AuthTokens;
import org.neo4j.driver.Driver;
import org.neo4j.driver.GraphDatabase;
import org.neo4j.driver.Session;
import org.neo4j.driver.SessionConfig;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * One-time copy from PostgreSQL into an empty Neo4j database.
 *
 * Set POSTGRES_URL, POSTGRES_USER, POSTGRES_PASSWORD, NEO4J_URI, NEO4J_USER,
 * NEO4J_PASSWORD, and NEO4J_DATABASE, then run this class's main method.
 * 
 *  ENV VARIABLES:
 *  POSTGRES_URL=jdbc:postgresql://localhost:5432/moviereview?currentSchema=moviereview
 *  POSTGRES_USER=moviereview_readonly
 *  POSTGRES_PASSWORD=<read-only password>
 *  NEO4J_URI=bolt://localhost:7687
 *  NEO4J_USER=neo4j
 *  NEO4J_PASSWORD=<your Neo4j password>
 *  NEO4J_DATABASE=neo4j
 * 
 *  Target location must be empty, as this script will not overwrite an existing graph.
 * 
 */
public final class PostgresToNeo4jMigration {
    private static final int BATCH_SIZE = 500;

    private record NodeTable(String table, String label, String columns) {
    }

    private record Link(String table, String columns, String fromLabel, String fromColumn,
                        String type, String toLabel, String toColumn, String properties) {
    }

    private static final List<NodeTable> NODES = List.of(
            new NodeTable("users", "user", "id username password_hash role created_at updated_at"),
            new NodeTable("movies", "movie",
                    "id title release_year description poster_url trailer_url duration_minutes created_at updated_at"),
            new NodeTable("movie_ai_summaries", "movieAiSummary",
                    "id movie_id summary model created_at updated_at"),
            new NodeTable("actors", "actor", "id name image_url created_at updated_at"),
            new NodeTable("creators", "creator", "id name image_url created_at updated_at"),
            new NodeTable("genres", "genre", "id name"),
            new NodeTable("watchlists", "watchlist", "id user_id name created_at updated_at"),
            new NodeTable("reviews", "review", "id user_id movie_id rating text created_at updated_at"),
            new NodeTable("subscription_plans", "subscriptionPlan",
                    "id name price duration_days created_at updated_at")
    );

    private static final List<Link> LINKS = List.of(
            new Link("movie_actors", "movie_id actor_id", "actor", "actor_id",
                    "acted_in", "movie", "movie_id", "movie_id actor_id"),
            new Link("movie_creators", "movie_id creator_id", "creator", "creator_id",
                    "created", "movie", "movie_id", "movie_id creator_id"),
            new Link("movie_genres", "movie_id genre_id", "movie", "movie_id",
                    "in_genre", "genre", "genre_id", "movie_id genre_id"),
            new Link("movie_ai_summaries", "id movie_id summary model created_at updated_at",
                    "movie", "movie_id", "has_summary", "movieAiSummary", "id", ""),
            new Link("movie_watchlists", "watchlist_id movie_id added_at", "watchlist", "watchlist_id",
                    "contains_a", "movie", "movie_id", "watchlist_id movie_id added_at"),
            new Link("watchlists", "id user_id", "user", "user_id",
                    "has_a", "watchlist", "id", ""),
            new Link("reviews", "id user_id", "user", "user_id",
                    "writes_a", "review", "id", ""),
            new Link("reviews", "id movie_id", "review", "id",
                    "reviews_a", "movie", "movie_id", ""),
            new Link("user_subscriptions", "id user_id plan_id started_at expires_at status created_at",
                    "user", "user_id", "is_subscribed", "subscriptionPlan", "plan_id",
                    "id user_id plan_id started_at expires_at status created_at")
    );

    private PostgresToNeo4jMigration() {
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
        String database = requiredEnvironment("NEO4J_DATABASE");
        if (database.equalsIgnoreCase("system")) {
            throw new IllegalArgumentException("The Neo4j system database cannot be used as the destination");
        }
        try (Driver driver = GraphDatabase.driver(requiredEnvironment("NEO4J_URI"),
                AuthTokens.basic(requiredEnvironment("NEO4J_USER"), requiredEnvironment("NEO4J_PASSWORD")));
             Session session = driver.session(SessionConfig.forDatabase(database))) {
            return session.run("MATCH (n) RETURN count(n) AS count").single().get("count").asLong() == 0;
        }
    }

    static void run() throws Exception {
        String database = requiredEnvironment("NEO4J_DATABASE");
        if (!destinationIsEmpty()) {
            throw new IllegalStateException("Destination database is not empty");
        }
        try (Connection source = DriverManager.getConnection(requiredEnvironment("POSTGRES_URL"),
                requiredEnvironment("POSTGRES_USER"), requiredEnvironment("POSTGRES_PASSWORD"));
             Driver driver = GraphDatabase.driver(requiredEnvironment("NEO4J_URI"),
                     AuthTokens.basic(requiredEnvironment("NEO4J_USER"), requiredEnvironment("NEO4J_PASSWORD")));
             Session destination = driver.session(SessionConfig.forDatabase(database))) {
            source.setReadOnly(true);
            source.setTransactionIsolation(Connection.TRANSACTION_REPEATABLE_READ);
            source.setAutoCommit(false);
            checkSourceSchema(source);
            for (NodeTable node : NODES) {
                destination.run("CREATE CONSTRAINT IF NOT EXISTS FOR (n:" + node.label()
                        + ") REQUIRE n.id IS UNIQUE").consume();
            }
            for (NodeTable node : NODES) {
                migrateNodes(source, destination, node);
            }
            for (Link link : LINKS) {
                migrateLinks(source, destination, link);
            }
            source.rollback();
        }
    }

    static void checkSourceSchema(Connection source) throws SQLException {
        Map<String, Set<String>> expected = new HashMap<>();
        for (NodeTable node : NODES) {
            expected.put(node.table(), new HashSet<>(List.of(node.columns().split(" "))));
        }
        for (Link link : LINKS) {
            expected.computeIfAbsent(link.table(), ignored -> new HashSet<>())
                    .addAll(List.of(link.columns().split(" ")));
        }
        Map<String, Map<String, String>> actual = new HashMap<>();
        String query = """
                SELECT c.table_name, c.column_name, c.data_type
                FROM information_schema.columns c
                JOIN information_schema.tables t
                  ON t.table_schema = c.table_schema AND t.table_name = c.table_name
                WHERE c.table_schema = 'moviereview' AND t.table_type = 'BASE TABLE'
                """;
        try (Statement statement = source.createStatement(); ResultSet result = statement.executeQuery(query)) {
            while (result.next()) {
                actual.computeIfAbsent(result.getString(1), ignored -> new HashMap<>())
                        .put(result.getString(2), result.getString(3));
            }
        }
        // Audit history remains in PostgreSQL and is not part of the graph migration.
        actual.remove("audit_log");
        if (!actual.keySet().equals(expected.keySet())) {
            throw new IllegalStateException("Unexpected PostgreSQL tables: " + actual.keySet()
                    + "; expected: " + expected.keySet());
        }
        for (Map.Entry<String, Set<String>> table : expected.entrySet()) {
            Map<String, String> columns = actual.get(table.getKey());
            if (!columns.keySet().equals(table.getValue())) {
                throw new IllegalStateException("Unexpected columns in " + table.getKey() + ": " + columns.keySet()
                        + "; expected: " + table.getValue());
            }
            for (Map.Entry<String, String> column : columns.entrySet()) {
                if (column.getKey().endsWith("_at") && !column.getValue().equals("timestamp without time zone")) {
                    throw new IllegalStateException("Unexpected timestamp type for "
                            + table.getKey() + "." + column.getKey() + ": " + column.getValue());
                }
            }
        }
    }

    private static void migrateNodes(Connection source, Session destination, NodeTable node) throws SQLException {
        String cypher = "UNWIND $rows AS row CREATE (n:" + node.label()
                + ") SET n = row.props RETURN properties(n) AS props";
        long count = copyRows(source, destination, node.table(), node.columns(), cypher, null);
        verifyCounts(source, destination, node.table(), node.label(), "nodes",
                "MATCH (n:" + node.label() + ") RETURN count(n) AS count", count);
    }

    private static void migrateLinks(Connection source, Session destination, Link link) throws SQLException {
        String cypher = "UNWIND $rows AS row "
                + "MATCH (a:" + link.fromLabel() + " {id: row.fromId}) "
                + "MATCH (b:" + link.toLabel() + " {id: row.toId}) "
                + "CREATE (a)-[r:" + link.type() + "]->(b) SET r = row.props "
                + "RETURN a.id AS fromId, b.id AS toId, properties(r) AS props";
        long count = copyRows(source, destination, link.table(), link.columns(), cypher, link);
        verifyCounts(source, destination, link.table(), link.type(), "relationships",
                "MATCH ()-[r:" + link.type() + "]->() RETURN count(r) AS count", count);
    }

    private static void verifyCounts(Connection source, Session destination, String table, String name,
                                     String kind, String query, long count) throws SQLException {
        verifyCount(source, table, count);
        long actual = destination.run(query).single().get("count").asLong();
        if (actual != count) {
            throw new IllegalStateException(kind + " count mismatch for " + name);
        }
        System.out.println(table + " -> " + name + ": " + count + " " + kind + " verified");
    }

    private static long copyRows(Connection source, Session destination, String table, String columns,
                                 String cypher, Link link) throws SQLException {
        String query = "SELECT " + String.join(", ", columns.split(" ")) + " FROM moviereview." + table;
        long count = 0;
        try (PreparedStatement statement = source.prepareStatement(query)) {
            statement.setFetchSize(BATCH_SIZE);
            try (ResultSet result = statement.executeQuery()) {
                List<Map<String, Object>> batch = new ArrayList<>(BATCH_SIZE);
                while (result.next()) {
                    Map<String, Object> row = new HashMap<>();
                    String properties = link == null ? columns : link.properties();
                    row.put("props", readProperties(result, properties));
                    if (link != null) {
                        row.put("fromId", result.getLong(link.fromColumn()));
                        row.put("toId", result.getLong(link.toColumn()));
                    }
                    batch.add(row);
                    if (batch.size() == BATCH_SIZE) {
                        count += writeBatch(destination, cypher, batch, table);
                        batch.clear();
                    }
                }
                if (!batch.isEmpty()) {
                    count += writeBatch(destination, cypher, batch, table);
                }
            }
        }
        return count;
    }

    private static Map<String, Object> readProperties(ResultSet result, String columns) throws SQLException {
        Map<String, Object> properties = new LinkedHashMap<>();
        if (columns.isEmpty()) {
            return properties;
        }
        for (String column : columns.split(" ")) {
            Object value = column.endsWith("_at")
                    ? result.getObject(column, LocalDateTime.class) : result.getObject(column);
            if (value instanceof BigDecimal decimal) {
                value = decimal.toPlainString();
            } else if (value instanceof Integer integer) {
                value = integer.longValue();
            }
            if (value != null) {
                properties.put(camelCase(column), value);
            }
        }
        return properties;
    }

    private static long writeBatch(Session destination, String cypher, List<Map<String, Object>> rows, String table) {
        return destination.executeWrite(tx -> {
            Map<Map<String, Object>, Integer> expected = frequencies(rows);
            List<Map<String, Object>> actual = tx.run(cypher, Map.of("rows", rows)).list(record -> record.asMap());
            if (!frequencies(actual).equals(expected)) {
                throw new IllegalStateException("Read-back verification failed for " + table
                        + "; an endpoint or property is missing or incorrect");
            }
            return (long) actual.size();
        });
    }

    private static Map<Map<String, Object>, Integer> frequencies(List<Map<String, Object>> rows) {
        Map<Map<String, Object>, Integer> counts = new HashMap<>();
        for (Map<String, Object> row : rows) {
            counts.merge(row, 1, Integer::sum);
        }
        return counts;
    }

    private static void verifyCount(Connection source, String table, long copied) throws SQLException {
        try (Statement statement = source.createStatement();
             ResultSet result = statement.executeQuery("SELECT count(*) FROM moviereview." + table)) {
            result.next();
            if (result.getLong(1) != copied) {
                throw new IllegalStateException("Row count mismatch for " + table);
            }
        }
    }

}
