package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.support.DatabaseIntegrationTest;
import com.example.moviereviewplatform.entity.Movie;
import com.example.moviereviewplatform.entity.Role;
import com.example.moviereviewplatform.entity.User;
import com.example.moviereviewplatform.repository.MovieRepository;
import com.example.moviereviewplatform.repository.ReviewRepository;
import com.example.moviereviewplatform.repository.UserRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.security.oauth2.jose.jws.MacAlgorithm;
import org.springframework.security.oauth2.jwt.JwsHeader;
import org.springframework.security.oauth2.jwt.JwtClaimsSet;
import org.springframework.security.oauth2.jwt.JwtEncoder;
import org.springframework.security.oauth2.jwt.JwtEncoderParameters;
import org.springframework.test.web.servlet.MockMvc;

import java.time.Duration;
import java.time.Instant;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.http.MediaType.APPLICATION_JSON;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
class MovieControllerTest extends DatabaseIntegrationTest {

    private static final int UNKNOWN_MOVIE_ID = 999999;
    private static final String CREATE_JSON = "{\"title\":\"Heat\"}";

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private MovieRepository movieRepository;

    @Autowired
    private ReviewRepository reviewRepository;

    @Autowired
    private JwtEncoder jwtEncoder;

    @BeforeEach
    void clearData() {
        reviewRepository.deleteAll();
        movieRepository.deleteAll();
        userRepository.deleteAll();
    }

    @Test
    void adminCreateReturnsCreated() throws Exception {
        saveUser("root", Role.ADMIN);

        mockMvc.perform(post("/api/postgres/movies").contentType(APPLICATION_JSON).content(CREATE_JSON)
                        .header("Authorization", "Bearer " + tokenFor("root")))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.title").value("Heat"));
        assertThat(movieRepository.count()).isEqualTo(1);
    }

    @Test
    void userCreateReturnsForbidden() throws Exception {
        saveUser("alice", Role.USER);

        mockMvc.perform(post("/api/postgres/movies").contentType(APPLICATION_JSON).content(CREATE_JSON)
                        .header("Authorization", "Bearer " + tokenFor("alice")))
                .andExpect(status().isForbidden());
        assertThat(movieRepository.count()).isZero();
    }

    @Test
    void adminDeleteReturnsNoContent() throws Exception {
        saveUser("root", Role.ADMIN);
        Movie movie = saveMovie("Heat");

        mockMvc.perform(delete("/api/postgres/movies/{id}", movie.getId())
                        .header("Authorization", "Bearer " + tokenFor("root")))
                .andExpect(status().isNoContent());
        assertThat(movieRepository.existsById(movie.getId())).isFalse();
    }

    @Test
    void userDeleteReturnsForbiddenAndKeepsMovie() throws Exception {
        saveUser("alice", Role.USER);
        Movie movie = saveMovie("Heat");

        mockMvc.perform(delete("/api/postgres/movies/{id}", movie.getId())
                        .header("Authorization", "Bearer " + tokenFor("alice")))
                .andExpect(status().isForbidden());
        assertThat(movieRepository.existsById(movie.getId())).isTrue();
    }

    @Test
    void userDeleteOfUnknownMovieReturnsForbidden() throws Exception {
        saveUser("alice", Role.USER);

        mockMvc.perform(delete("/api/postgres/movies/{id}", UNKNOWN_MOVIE_ID)
                        .header("Authorization", "Bearer " + tokenFor("alice")))
                .andExpect(status().isForbidden());
    }

    @Test
    void createWithoutTokenReturnsUnauthorized() throws Exception {
        mockMvc.perform(post("/api/postgres/movies").contentType(APPLICATION_JSON).content(CREATE_JSON))
                .andExpect(status().isUnauthorized());
    }

    @Test
    void tokenForUnknownUserReturnsUnauthorized() throws Exception {
        mockMvc.perform(post("/api/postgres/movies").contentType(APPLICATION_JSON).content(CREATE_JSON)
                        .header("Authorization", "Bearer " + tokenFor("ghost")))
                .andExpect(status().isUnauthorized());
    }

    private User saveUser(String username, Role role) {
        User user = new User();
        user.setUsername(username);
        user.setPasswordHash("not-used");
        user.setRole(role);
        return userRepository.save(user);
    }

    private Movie saveMovie(String title) {
        Movie movie = new Movie();
        movie.setTitle(title);
        return movieRepository.save(movie);
    }

    private String tokenFor(String username) {
        Instant now = Instant.now();
        JwtClaimsSet claims = JwtClaimsSet.builder().subject(username)
                .issuedAt(now).expiresAt(now.plus(Duration.ofHours(1))).build();
        return jwtEncoder.encode(JwtEncoderParameters.from(
                JwsHeader.with(MacAlgorithm.HS256).build(), claims)).getTokenValue();
    }
}
