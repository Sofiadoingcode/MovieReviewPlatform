package com.example.moviereviewplatform.migration;

public final class MigrationRunner {

    private MigrationRunner() {
    }

    public static void main(String[] args) {
        try {
            if (args.length != 1) {
                throw new IllegalArgumentException("Usage: MigrationRunner <mongo|graph>");
            }
            switch (args[0]) {
                case "mongo" -> runIfEmpty("MongoDB", PostgresToMongoMigration::destinationIsEmpty,
                        PostgresToMongoMigration::run);
                case "graph" -> runIfEmpty("Neo4j", PostgresToNeo4jMigration::destinationIsEmpty,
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
}
