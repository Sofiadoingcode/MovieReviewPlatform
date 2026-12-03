package com.example.moviereviewplatform.controller;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.condition.EnabledIfEnvironmentVariable;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

import static org.hamcrest.Matchers.nullValue;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
@Transactional
@EnabledIfEnvironmentVariable(named = "STATISTICS_TEST_DB_URL", matches = ".+")
@TestPropertySource(properties = {
        "spring.datasource.url=${STATISTICS_TEST_DB_URL}",
        "spring.datasource.username=${STATISTICS_TEST_DB_USER}",
        "spring.datasource.password=${STATISTICS_TEST_DB_PASSWORD}",
        "spring.jpa.hibernate.ddl-auto=none"
})
class PostgresMovieStatisticsControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private JdbcTemplate jdbc;

    @Test
    void averageRatingUsesReviewsAndHandlesMissingData() throws Exception {
        int movie = movie("Rated");
        int unrated = movie("Unrated");
        int alice = user("statistics-alice");
        int bob = user("statistics-bob");
        jdbc.update("INSERT INTO moviereview.reviews (user_id, movie_id, rating) VALUES (?, ?, ?)",
                alice, movie, 8);
        jdbc.update("INSERT INTO moviereview.reviews (user_id, movie_id, rating) VALUES (?, ?, ?)",
                bob, movie, 5);

        mockMvc.perform(get("/api/postgres/movies/{id}/average-rating", movie).with(jwt()))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.movieId").value(movie))
                .andExpect(jsonPath("$.averageRating").value(6.5));
        mockMvc.perform(get("/api/postgres/movies/{id}/average-rating", unrated).with(jwt()))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.averageRating").value(nullValue()));
        mockMvc.perform(get("/api/postgres/movies/{id}/average-rating", -1).with(jwt()))
                .andExpect(status().isNotFound());
        mockMvc.perform(get("/api/postgres/movies/{id}/average-rating", movie))
                .andExpect(status().isUnauthorized());
    }

    @Test
    void trendingCountsRecentWatchlistAdditionsInOrder() throws Exception {
        mockMvc.perform(get("/api/postgres/movies/trending").with(jwt()))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(0));

        int popular = movie("Popular");
        int lessPopular = movie("Less popular");
        int tied = movie("Tied");
        int old = movie("Old");
        int alice = user("statistics-alice");
        int bob = user("statistics-bob");
        int first = watchlist(alice);
        int second = watchlist(bob);
        jdbc.update("INSERT INTO moviereview.movie_watchlists (watchlist_id, movie_id) VALUES (?, ?)", first, popular);
        jdbc.update("INSERT INTO moviereview.movie_watchlists (watchlist_id, movie_id) VALUES (?, ?)", second, popular);
        jdbc.update("INSERT INTO moviereview.movie_watchlists (watchlist_id, movie_id) VALUES (?, ?)", first, lessPopular);
        jdbc.update("INSERT INTO moviereview.movie_watchlists (watchlist_id, movie_id) VALUES (?, ?)", first, tied);
        jdbc.update("""
                INSERT INTO moviereview.movie_watchlists (watchlist_id, movie_id, added_at)
                VALUES (?, ?, CURRENT_TIMESTAMP - INTERVAL '2 days')
                """, first, old);

        mockMvc.perform(get("/api/postgres/movies/trending").with(jwt()))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(3))
                .andExpect(jsonPath("$[0].id").value(popular))
                .andExpect(jsonPath("$[0].title").value("Popular"))
                .andExpect(jsonPath("$[0].appearances").value(2))
                .andExpect(jsonPath("$[1].id").value(lessPopular))
                .andExpect(jsonPath("$[1].appearances").value(1))
                .andExpect(jsonPath("$[2].id").value(tied))
                .andExpect(jsonPath("$[2].appearances").value(1));
        mockMvc.perform(get("/api/postgres/movies/trending"))
                .andExpect(status().isUnauthorized());
    }

    private int movie(String title) {
        return jdbc.queryForObject("INSERT INTO moviereview.movies (title) VALUES (?) RETURNING id", Integer.class, title);
    }

    private int user(String name) {
        return jdbc.queryForObject("INSERT INTO moviereview.users (username, password_hash) VALUES (?, 'unused') RETURNING id",
                Integer.class, name);
    }

    private int watchlist(int userId) {
        return jdbc.queryForObject("INSERT INTO moviereview.watchlists (user_id, name) VALUES (?, 'test') RETURNING id",
                Integer.class, userId);
    }
}
