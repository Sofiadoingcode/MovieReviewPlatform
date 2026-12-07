package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.support.DatabaseIntegrationTest;
import com.example.moviereviewplatform.entity.Movie;
import com.example.moviereviewplatform.entity.Review;
import com.example.moviereviewplatform.entity.User;
import com.example.moviereviewplatform.repository.MovieRepository;
import com.example.moviereviewplatform.repository.ReviewRepository;
import com.example.moviereviewplatform.repository.UserRepository;
import org.junit.jupiter.api.BeforeEach;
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
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;

import java.time.Duration;
import java.time.Instant;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.http.MediaType.APPLICATION_JSON;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
class ReviewControllerTest extends DatabaseIntegrationTest {

    private static final int UNKNOWN_MOVIE_ID = 999999;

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
    void createReturnsCreatedAndStoresReviewForTokenUser() throws Exception {
        // Arrange
        User alice = saveUser("alice");
        Movie movie = saveMovie("Heat");

        // Act
        postReview(tokenFor("alice"), movie.getId(), "{\"rating\":8,\"text\":\"Great\"}")
                // Assert
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.rating").value(8))
                .andExpect(jsonPath("$.text").value("Great"))
                .andExpect(jsonPath("$.movieId").value(movie.getId()));
        assertThat(reviewRepository.findAll()).singleElement().satisfies(review -> {
            assertThat(review.getUser().getId()).isEqualTo(alice.getId());
            assertThat(review.getMovie().getId()).isEqualTo(movie.getId());
        });
    }

    @Test
    void createWithoutTextReturnsCreated() throws Exception {
        saveUser("alice");
        Movie movie = saveMovie("Heat");

        postReview(tokenFor("alice"), movie.getId(), "{\"rating\":5}")
                .andExpect(status().isCreated());
    }

    @ParameterizedTest
    @ValueSource(ints = {1, 10})
    void createAcceptsRatingBoundaries(int rating) throws Exception {
        saveUser("alice");
        Movie movie = saveMovie("Heat");

        postReview(tokenFor("alice"), movie.getId(), "{\"rating\":" + rating + "}")
                .andExpect(status().isCreated());
    }

    @ParameterizedTest
    @ValueSource(ints = {0, 11, -1})
    void createRejectsRatingOutsideOneToTen(int rating) throws Exception {
        saveUser("alice");
        Movie movie = saveMovie("Heat");

        postReview(tokenFor("alice"), movie.getId(), "{\"rating\":" + rating + "}")
                .andExpect(status().isBadRequest());
        assertThat(reviewRepository.count()).isZero();
    }

    @Test
    void createRejectsMissingRating() throws Exception {
        saveUser("alice");
        Movie movie = saveMovie("Heat");

        postReview(tokenFor("alice"), movie.getId(), "{\"text\":\"x\"}")
                .andExpect(status().isBadRequest());
        assertThat(reviewRepository.count()).isZero();
    }

    @Test
    void createForUnknownMovieReturnsNotFound() throws Exception {
        saveUser("alice");

        postReview(tokenFor("alice"), UNKNOWN_MOVIE_ID, "{\"rating\":8}")
                .andExpect(status().isNotFound());
        assertThat(reviewRepository.count()).isZero();
    }

    @Test
    void createTwiceOnSameMovieReturnsConflictAndKeepsFirstReview() throws Exception {
        // Arrange
        saveUser("alice");
        Movie movie = saveMovie("Heat");
        postReview(tokenFor("alice"), movie.getId(), "{\"rating\":8}").andExpect(status().isCreated());

        // Act
        postReview(tokenFor("alice"), movie.getId(), "{\"rating\":3}")
                // Assert
                .andExpect(status().isConflict())
                .andExpect(jsonPath("$.detail").value("You have already reviewed this movie"));
        assertThat(reviewRepository.findAll()).singleElement()
                .extracting(Review::getRating).isEqualTo(8);
    }

    @Test
    void differentUsersCanReviewSameMovie() throws Exception {
        saveUser("alice");
        saveUser("bob");
        Movie movie = saveMovie("Heat");

        postReview(tokenFor("alice"), movie.getId(), "{\"rating\":8}").andExpect(status().isCreated());
        postReview(tokenFor("bob"), movie.getId(), "{\"rating\":4}").andExpect(status().isCreated());

        assertThat(reviewRepository.count()).isEqualTo(2);
    }

    @Test
    void createWithoutTokenReturnsUnauthorized() throws Exception {
        Movie movie = saveMovie("Heat");

        mockMvc.perform(reviewPost(movie.getId(), "{\"rating\":8}"))
                .andExpect(status().isUnauthorized());
    }

    @Test
    void createWithTokenForDeletedUserReturnsUnauthorized() throws Exception {
        Movie movie = saveMovie("Heat");

        postReview(tokenFor("ghost"), movie.getId(), "{\"rating\":8}")
                .andExpect(status().isUnauthorized());
        assertThat(reviewRepository.count()).isZero();
    }

    private User saveUser(String username) {
        User user = new User();
        user.setUsername(username);
        user.setPasswordHash("not-used");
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

    private MockHttpServletRequestBuilder reviewPost(Integer movieId, String json) {
        return post("/api/postgres/movies/{movieId}/reviews", movieId)
                .contentType(APPLICATION_JSON)
                .content(json);
    }

    private ResultActions postReview(String token, Integer movieId, String json) throws Exception {
        return mockMvc.perform(reviewPost(movieId, json).header("Authorization", "Bearer " + token));
    }
}
