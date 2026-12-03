package com.example.moviereviewplatform.migration;

import com.mongodb.ConnectionString;
import com.mongodb.MongoClientSettings;
import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import java.util.Set;
import org.neo4j.driver.AuthTokens;
import org.neo4j.driver.Driver;
import org.neo4j.driver.GraphDatabase;
import org.neo4j.driver.Session;
import org.neo4j.driver.SessionConfig;

public final class MigrationRunner {

    private MigrationRunner() {
    }

    public static void main(String[] args) {
        try {
            if (args.length != 1) {
                throw new IllegalArgumentException("Usage: MigrationRunner <mongo|graph>");
            }
            switch (args[0]) {
                case "mongo" -> runIfEmpty("MongoDB", MigrationRunner::mongoIsEmpty,
                        PostgresToMongoMigration::run);
                case "graph" -> runIfEmpty("Neo4j", MigrationRunner::graphIsEmpty,
                        PostgresToNeo4jMigration::run);
                default -> throw new IllegalArgumentException("Usage: MigrationRunner <mongo|graph>");
            }
            System.out.println("Migration complete. PostgreSQL was not modified.");
        } catch (Exception e) {
            System.err.println("Migration failed: " + e.getMessage());
            System.err.println("The destination may contain a partial copy; do not use it as a complete migration.");
            System.exit(1);
        }
    }

    private interface DestinationCheck {
        boolean isEmpty() throws Exception;
    }

    private interface Migration {
        void run() throws Exception;
    }

    private static void runIfEmpty(String name, DestinationCheck check, Migration migration) throws Exception {
        if (!check.isEmpty()) {
            System.out.println(name + " destination already holds data; skipping the migration.");
            return;
        }
        migration.run();
    }

    private static boolean mongoIsEmpty() {
        String database = requiredEnvironment("MONGO_DATABASE");
        if (Set.of("admin", "config", "local").contains(database)) {
            throw new IllegalArgumentException("A MongoDB system database cannot be used as the destination");
        }
        MongoClientSettings settings = MongoClientSettings.builder()
                .applyConnectionString(new ConnectionString(requiredEnvironment("MONGO_URI")))
                .build();
        try (MongoClient client = MongoClients.create(settings)) {
            return client.getDatabase(database).listCollectionNames().first() == null;
        }
    }

    private static boolean graphIsEmpty() {
        String database = requiredEnvironment("NEO4J_DATABASE");
        if (database.equalsIgnoreCase("system")) {
            throw new IllegalArgumentException("The Neo4j system database cannot be used as the destination");
        }
        try (Driver driver = GraphDatabase.driver(requiredEnvironment("NEO4J_URI"),
                AuthTokens.basic(requiredEnvironment("NEO4J_USER"), requiredEnvironment("NEO4J_PASSWORD")));
                Session session = driver.session(SessionConfig.forDatabase(database))) {
            return session.run("MATCH (n) RETURN count(n) AS count")
                    .single().get("count").asLong() == 0;
        }
    }

    private static String requiredEnvironment(String name) {
        String value = System.getenv(name);
        if (value == null || value.isBlank()) {
            throw new IllegalArgumentException("Set environment variable " + name);
        }
        return value;
    }
}
