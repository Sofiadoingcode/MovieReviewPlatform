package com.example.moviereviewplatform.support;

import org.springframework.test.context.DynamicPropertyRegistry;
import org.springframework.test.context.DynamicPropertySource;
import org.testcontainers.mongodb.MongoDBContainer;
import org.testcontainers.neo4j.Neo4jContainer;

/**
 * Adds one MongoDB 8 and one Neo4j 5 container for the whole test run, so every /api/{db}
 * path runs against a real database. Both start empty; the application creates the
 * collections, validators and constraints itself on startup (app.nosql.init-schema).
 */
public abstract class DatabaseIntegrationTest extends PostgresIntegrationTest {

    private static final String NEO4J_PASSWORD = "testpassword";

    protected static final MongoDBContainer MONGO = new MongoDBContainer("mongo:8");
    protected static final Neo4jContainer NEO4J = new Neo4jContainer("neo4j:5").withAdminPassword(NEO4J_PASSWORD);

    static {
        MONGO.start();
        NEO4J.start();
    }

    @DynamicPropertySource
    static void nosqlProperties(DynamicPropertyRegistry registry) {
        registry.add("spring.mongodb.uri", () -> MONGO.getReplicaSetUrl("moviereview_test"));
        registry.add("spring.mongodb.database", () -> "moviereview_test");
        registry.add("spring.neo4j.uri", NEO4J::getBoltUrl);
        registry.add("spring.neo4j.authentication.username", () -> "neo4j");
        registry.add("spring.neo4j.authentication.password", () -> NEO4J_PASSWORD);
        registry.add("spring.data.neo4j.database", () -> "neo4j");
    }
}
