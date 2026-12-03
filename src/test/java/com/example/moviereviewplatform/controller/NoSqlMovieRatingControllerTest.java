package com.example.moviereviewplatform.controller;

import com.mongodb.client.model.Filters;
import com.mongodb.client.model.Updates;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.bson.Document;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.condition.EnabledIfEnvironmentVariable;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.neo4j.driver.Driver;
import org.neo4j.driver.Session;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.data.mongodb.core.MongoTemplate;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.web.servlet.MockMvc;

import static org.hamcrest.Matchers.nullValue;
import static org.hamcrest.Matchers.closeTo;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
@EnabledIfEnvironmentVariable(named = "STATISTICS_TEST_MONGO_URI", matches = ".+")
@EnabledIfEnvironmentVariable(named = "STATISTICS_TEST_NEO4J_URI", matches = ".+")
@TestPropertySource(properties = {
        "spring.mongodb.uri=${STATISTICS_TEST_MONGO_URI}",
        "spring.mongodb.database=statistics_test",
        "spring.neo4j.uri=${STATISTICS_TEST_NEO4J_URI}",
        "spring.neo4j.authentication.username=neo4j",
        "spring.neo4j.authentication.password=${STATISTICS_TEST_NEO4J_PASSWORD}"
})
class NoSqlMovieRatingControllerTest {

    private static final int RATED = 2000000001;
    private static final int UNRATED = 2000000002;
    private static final int MISSING_REVIEWS = 2000000003;
    private static final int UNKNOWN = -1;

    @Autowired
    private MockMvc mockMvc;
    @Autowired
    private MongoTemplate mongo;
    @Autowired
    private Driver neo4j;

    private String marker;

    @BeforeEach
    void createFixtures() {
        marker = UUID.randomUUID().toString();
        mongo.getCollection("movies").insertMany(List.of(
                new Document("id", RATED).append("testMarker", marker)
                        .append("reviews", List.of(new Document("rating", 8), new Document("rating", 5))),
                new Document("id", UNRATED).append("testMarker", marker).append("reviews", List.of()),
                new Document("id", MISSING_REVIEWS).append("testMarker", marker)));
        try (Session session = neo4j.session()) {
            session.run("""
                    CREATE (rated:movie {id: $rated, testMarker: $marker}),
                           (:movie {id: $unrated, testMarker: $marker}),
                           (:movie {id: $missingReviews, testMarker: $marker}),
                           (:review {rating: 8, testMarker: $marker})-[:reviews_a]->(rated),
                           (:review {rating: 5, testMarker: $marker})-[:reviews_a]->(rated)
                    """, Map.of("rated", RATED, "unrated", UNRATED,
                    "missingReviews", MISSING_REVIEWS, "marker", marker)).consume();
        }
    }

    @AfterEach
    void removeFixtures() {
        mongo.getCollection("movies").deleteMany(Filters.eq("testMarker", marker));
        try (Session session = neo4j.session()) {
            session.run("MATCH (n {testMarker: $marker}) DETACH DELETE n", Map.of("marker", marker)).consume();
        }
    }

    @ParameterizedTest
    @ValueSource(strings = {"mongo", "neo4j"})
    void averageRatingIsCalculatedFromCurrentDatabaseReviews(String db) throws Exception {
        mockMvc.perform(get("/api/{db}/movies/{id}/average-rating", db, RATED).with(jwt()))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.movieId").value(RATED))
                .andExpect(jsonPath("$.averageRating").value(6.5));

        if (db.equals("mongo")) {
            mongo.getCollection("movies").updateOne(Filters.and(Filters.eq("testMarker", marker), Filters.eq("id", RATED)),
                    Updates.push("reviews", new Document("rating", 4)));
        } else {
            try (Session session = neo4j.session()) {
                session.run("""
                        MATCH (m:movie {id: $id, testMarker: $marker})
                        CREATE (:review {rating: 4, testMarker: $marker})-[:reviews_a]->(m)
                        """, Map.of("id", RATED, "marker", marker)).consume();
            }
        }
        mockMvc.perform(get("/api/{db}/movies/{id}/average-rating", db, RATED).with(jwt()))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.averageRating").value(closeTo(17.0 / 3.0, 0.000000000001)));
    }

    @ParameterizedTest
    @ValueSource(strings = {"mongo", "neo4j"})
    void handlesUnratedAndMissingMoviesAndRequiresAuthentication(String db) throws Exception {
        for (int id : List.of(UNRATED, MISSING_REVIEWS)) {
            mockMvc.perform(get("/api/{db}/movies/{id}/average-rating", db, id).with(jwt()))
                    .andExpect(status().isOk())
                    .andExpect(jsonPath("$.movieId").value(id))
                    .andExpect(jsonPath("$.averageRating").value(nullValue()));
        }
        mockMvc.perform(get("/api/{db}/movies/{id}/average-rating", db, UNKNOWN).with(jwt()))
                .andExpect(status().isNotFound());
        mockMvc.perform(get("/api/{db}/movies/{id}/average-rating", db, RATED))
                .andExpect(status().isUnauthorized());
    }
}
