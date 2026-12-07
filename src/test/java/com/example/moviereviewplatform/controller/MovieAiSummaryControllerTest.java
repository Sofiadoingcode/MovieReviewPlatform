package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.support.DatabaseIntegrationTest;
import com.example.moviereviewplatform.entity.Movie;
import com.example.moviereviewplatform.entity.MovieAiSummary;
import com.example.moviereviewplatform.entity.Role;
import com.example.moviereviewplatform.entity.User;
import com.example.moviereviewplatform.repository.MovieAiSummaryRepository;
import com.example.moviereviewplatform.repository.MovieRepository;
import com.example.moviereviewplatform.repository.UserRepository;
import com.example.moviereviewplatform.service.AiSummaryService;
import com.example.moviereviewplatform.service.AiSummaryService.GeneratedSummary;
import java.time.Duration;
import java.time.Instant;
import java.util.Optional;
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
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.nullValue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
class MovieAiSummaryControllerTest extends DatabaseIntegrationTest {

    private static final String GENERATED = "An AI-generated summary of the movie.";
    private static final String MODEL = "test-model";

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private MovieRepository movieRepository;

    @Autowired
    private MovieAiSummaryRepository summaryRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private JwtEncoder jwtEncoder;

    @MockitoBean
    private AiSummaryService aiSummaryService;

    @BeforeEach
    void clearData() {
        summaryRepository.deleteAll();
        movieRepository.deleteAll();
        userRepository.deleteAll();
    }

    @Test
    void getGeneratesAndStoresAiSummaryWhenNoneIsStored() throws Exception {
        Movie movie = saveMovie("Heat");
        when(aiSummaryService.generate(any(), any(), any()))
                .thenReturn(Optional.of(new GeneratedSummary(GENERATED, MODEL)));

        mockMvc.perform(getMovie(movie.getId(), "alice"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.id").value(movie.getId()))
                .andExpect(jsonPath("$.title").value("Heat"))
                .andExpect(jsonPath("$.aiSummary").value(GENERATED));

        assertThat(summaryRepository.findByMovieId(movie.getId())).isPresent()
                .hasValueSatisfying(summary -> {
                    assertThat(summary.getSummary()).isEqualTo(GENERATED);
                    assertThat(summary.getModel()).isEqualTo(MODEL);
                });
    }

    @Test
    void getReturnsStoredSummaryWithoutCallingTheModel() throws Exception {
        Movie movie = saveMovie("Heat");
        storeSummary(movie, "Stored summary");

        mockMvc.perform(getMovie(movie.getId(), "alice"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.aiSummary").value("Stored summary"));

        verify(aiSummaryService, never()).generate(any(), any(), any());
    }

    @Test
    void getStillReturnsMovieWhenTheModelIsUnavailable() throws Exception {
        Movie movie = saveMovie("Heat");
        when(aiSummaryService.generate(any(), any(), any())).thenReturn(Optional.empty());

        mockMvc.perform(getMovie(movie.getId(), "alice"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.title").value("Heat"))
                .andExpect(jsonPath("$.aiSummary").value(nullValue()));

        assertThat(summaryRepository.findByMovieId(movie.getId())).isEmpty();
    }

    @Test
    void regenerateStoresNewSummaryForAdmin() throws Exception {
        saveUser("admin", Role.ADMIN);
        Movie movie = saveMovie("Heat");
        storeSummary(movie, "Old summary");
        when(aiSummaryService.generate(any(), any(), any()))
                .thenReturn(Optional.of(new GeneratedSummary("New summary", MODEL)));

        mockMvc.perform(regenerate(movie.getId(), "admin"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.aiSummary").value("New summary"));

        assertThat(summaryRepository.findByMovieId(movie.getId())).hasValueSatisfying(
                summary -> assertThat(summary.getSummary()).isEqualTo("New summary"));
    }

    @Test
    void regenerateRejectsNonAdmins() throws Exception {
        saveUser("alice", Role.USER);
        Movie movie = saveMovie("Heat");
        when(aiSummaryService.generate(any(), any(), any()))
                .thenReturn(Optional.of(new GeneratedSummary(GENERATED, MODEL)));

        mockMvc.perform(regenerate(movie.getId(), "alice"))
                .andExpect(status().isForbidden());

        assertThat(summaryRepository.findByMovieId(movie.getId())).isEmpty();
    }

    private Movie saveMovie(String title) {
        Movie movie = new Movie();
        movie.setTitle(title);
        return movieRepository.save(movie);
    }

    private User saveUser(String username, Role role) {
        User user = new User();
        user.setUsername(username);
        user.setPasswordHash("not-used");
        user.setRole(role);
        return userRepository.save(user);
    }

    private void storeSummary(Movie movie, String summary) {
        MovieAiSummary stored = new MovieAiSummary();
        stored.setMovie(movie);
        stored.setSummary(summary);
        stored.setModel(MODEL);
        summaryRepository.save(stored);
    }

    private String tokenFor(String username) {
        Instant now = Instant.now();
        JwtClaimsSet claims = JwtClaimsSet.builder().subject(username)
                .issuedAt(now).expiresAt(now.plus(Duration.ofHours(1))).build();
        return jwtEncoder.encode(JwtEncoderParameters.from(
                JwsHeader.with(MacAlgorithm.HS256).build(), claims)).getTokenValue();
    }

    private MockHttpServletRequestBuilder getMovie(int movieId, String username) {
        return get("/api/postgres/movies/{movieId}", movieId)
                .header("Authorization", "Bearer " + tokenFor(username));
    }

    private MockHttpServletRequestBuilder regenerate(int movieId, String username) {
        return post("/api/postgres/movies/{movieId}/ai-summary", movieId)
                .header("Authorization", "Bearer " + tokenFor(username));
    }
}
