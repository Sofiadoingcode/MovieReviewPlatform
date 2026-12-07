package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.support.PostgresIntegrationTest;
import java.time.Duration;
import java.time.Instant;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.security.oauth2.jose.jws.MacAlgorithm;
import org.springframework.security.oauth2.jwt.JwsHeader;
import org.springframework.security.oauth2.jwt.JwtClaimsSet;
import org.springframework.security.oauth2.jwt.JwtEncoder;
import org.springframework.security.oauth2.jwt.JwtEncoderParameters;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.web.servlet.MockMvc;

import static org.hamcrest.Matchers.containsString;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * A database whose containers are not started (its compose profile is inactive)
 * must answer with 503 and tell the caller how to start it, instead of an
 * unexplained 500.
 */
@SpringBootTest
@AutoConfigureMockMvc
@TestPropertySource(properties = {
        "spring.mongodb.uri=mongodb://localhost:1/moviereview?connectTimeoutMS=100&serverSelectionTimeoutMS=100",
        "spring.neo4j.uri=bolt://localhost:1",
        "spring.neo4j.max-transaction-retry-time=0s",
        "app.nosql.init-schema=false"
})
class UnavailableDatabaseControllerTest extends PostgresIntegrationTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private JwtEncoder jwtEncoder;

    @ParameterizedTest
    @ValueSource(strings = {"mongo", "neo4j"})
    void queryingAnInactiveDatabaseReturnsServiceUnavailable(String db) throws Exception {
        mockMvc.perform(get("/api/{db}/movies", db)
                        .header("Authorization", "Bearer " + tokenFor("alice")))
                .andExpect(status().isServiceUnavailable())
                .andExpect(jsonPath("$.detail", containsString(db)))
                .andExpect(jsonPath("$.detail",
                        containsString("docker compose --profile " + db + " up -d")));
    }

    @Test
    void inactiveDatabaseErrorAlsoCoversSingleMovieQueries() throws Exception {
        mockMvc.perform(get("/api/mongo/movies/{movieId}", 1)
                        .header("Authorization", "Bearer " + tokenFor("alice")))
                .andExpect(status().isServiceUnavailable())
                .andExpect(jsonPath("$.detail", containsString("mongo")));
    }

    private String tokenFor(String username) {
        Instant now = Instant.now();
        JwtClaimsSet claims = JwtClaimsSet.builder().subject(username)
                .issuedAt(now).expiresAt(now.plus(Duration.ofHours(1))).build();
        return jwtEncoder.encode(JwtEncoderParameters.from(
                JwsHeader.with(MacAlgorithm.HS256).build(), claims)).getTokenValue();
    }
}
