package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.support.DatabaseIntegrationTest;
import com.example.moviereviewplatform.entity.Movie;
import com.example.moviereviewplatform.entity.User;
import com.example.moviereviewplatform.entity.Watchlist;
import com.example.moviereviewplatform.repository.MovieRepository;
import com.example.moviereviewplatform.repository.UserRepository;
import com.example.moviereviewplatform.repository.WatchlistRepository;
import jakarta.persistence.EntityManager;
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
import org.springframework.test.web.servlet.ResultActions;
import org.springframework.transaction.support.TransactionTemplate;

import java.time.Duration;
import java.time.Instant;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.http.MediaType.APPLICATION_JSON;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
class WatchlistControllerTest extends DatabaseIntegrationTest {

    private static final int UNKNOWN_ID = 999999;

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private MovieRepository movieRepository;

    @Autowired
    private WatchlistRepository watchlistRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private TransactionTemplate transactionTemplate;

    @Autowired
    private JwtEncoder jwtEncoder;

    @BeforeEach
    void clearData() {
        // deleting movies and users cascades to watchlists and their entries in the database
        movieRepository.deleteAll();
        userRepository.deleteAll();
    }

    // --- create watchlist ---

    @Test
    void createReturnsCreatedAndStoresWatchlist() throws Exception {
        saveUser("alice");

        createWatchlist(tokenFor("alice"), "{\"name\":\"Vil se\"}")
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.id").isNumber())
                .andExpect(jsonPath("$.name").value("Vil se"))
                .andExpect(jsonPath("$.createdAt").exists());
        assertThat(watchlistCount("alice")).isEqualTo(1);
    }

    @Test
    void createDuplicateNameReturnsConflict() throws Exception {
        User alice = saveUser("alice");
        saveWatchlist(alice, "Vil se");

        createWatchlist(tokenFor("alice"), "{\"name\":\"Vil se\"}")
                .andExpect(status().isConflict())
                .andExpect(jsonPath("$.detail").value("You already have a watchlist with this name"));
        assertThat(watchlistCount("alice")).isEqualTo(1);
    }

    @Test
    void createTrimsNameAndRejectsTrimmedDuplicate() throws Exception {
        saveUser("alice");

        createWatchlist(tokenFor("alice"), "{\"name\":\"  Vil se  \"}")
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.name").value("Vil se"));
        createWatchlist(tokenFor("alice"), "{\"name\":\"Vil se \"}").andExpect(status().isConflict());
    }

    @Test
    void createAllowsSameNameForDifferentUsers() throws Exception {
        User alice = saveUser("alice");
        saveUser("bob");
        saveWatchlist(alice, "Set");

        createWatchlist(tokenFor("bob"), "{\"name\":\"Set\"}").andExpect(status().isCreated());
    }

    @Test
    void createRejectsBlankOrMissingName() throws Exception {
        saveUser("alice");

        createWatchlist(tokenFor("alice"), "{\"name\":\"   \"}").andExpect(status().isBadRequest());
        createWatchlist(tokenFor("alice"), "{}").andExpect(status().isBadRequest());
        assertThat(watchlistCount("alice")).isZero();
    }

    @Test
    void createRejectsNameLongerThan255() throws Exception {
        saveUser("alice");

        createWatchlist(tokenFor("alice"), "{\"name\":\"" + "a".repeat(256) + "\"}")
                .andExpect(status().isBadRequest());
        createWatchlist(tokenFor("alice"), "{\"name\":\"" + "a".repeat(255) + "\"}")
                .andExpect(status().isCreated());
    }

    @Test
    void createWithoutTokenReturnsUnauthorized() throws Exception {
        mockMvc.perform(post("/api/postgres/watchlists").contentType(APPLICATION_JSON).content("{\"name\":\"Set\"}"))
                .andExpect(status().isUnauthorized());
    }

    // --- view watchlists ---

    @Test
    void listReturnsOnlyMyWatchlists() throws Exception {
        User alice = saveUser("alice");
        User bob = saveUser("bob");
        Watchlist set = saveWatchlist(alice, "Set");
        Watchlist vilSe = saveWatchlist(alice, "Vil se");
        saveWatchlist(bob, "Bobs liste");
        addMovie(tokenFor("alice"), set.getId(), saveMovie("Heat").getId()).andExpect(status().isCreated());

        listWatchlists(tokenFor("alice"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(2))
                .andExpect(jsonPath("$[0].id").value(set.getId()))
                .andExpect(jsonPath("$[0].name").value("Set"))
                .andExpect(jsonPath("$[0].movieCount").value(1))
                .andExpect(jsonPath("$[1].id").value(vilSe.getId()))
                .andExpect(jsonPath("$[1].movieCount").value(0));
    }

    @Test
    void listWithNoWatchlistsReturnsEmptyArray() throws Exception {
        saveUser("alice");

        listWatchlists(tokenFor("alice"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(0));
    }

    @Test
    void getReturnsWatchlistWithMovies() throws Exception {
        User alice = saveUser("alice");
        Watchlist set = saveWatchlist(alice, "Set");
        Movie heat = saveMovie("Heat");
        addMovie(tokenFor("alice"), set.getId(), heat.getId()).andExpect(status().isCreated());

        getWatchlist(tokenFor("alice"), set.getId())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.id").value(set.getId()))
                .andExpect(jsonPath("$.name").value("Set"))
                .andExpect(jsonPath("$.createdAt").exists())
                .andExpect(jsonPath("$.movies.length()").value(1))
                .andExpect(jsonPath("$.movies[0].movieId").value(heat.getId()))
                .andExpect(jsonPath("$.movies[0].title").value("Heat"))
                .andExpect(jsonPath("$.movies[0].addedAt").exists());
    }

    @Test
    void getEmptyWatchlistReturnsEmptyMovieList() throws Exception {
        User alice = saveUser("alice");
        Watchlist set = saveWatchlist(alice, "Set");

        getWatchlist(tokenFor("alice"), set.getId())
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.movies").isArray())
                .andExpect(jsonPath("$.movies.length()").value(0));
    }

    @Test
    void getSomeoneElsesWatchlistReturnsForbidden() throws Exception {
        User alice = saveUser("alice");
        saveUser("bob");
        Watchlist set = saveWatchlist(alice, "Set");

        getWatchlist(tokenFor("bob"), set.getId())
                .andExpect(status().isForbidden())
                .andExpect(jsonPath("$.detail").value("You can only view your own watchlists"));
    }

    @Test
    void getUnknownWatchlistReturnsNotFound() throws Exception {
        saveUser("alice");

        getWatchlist(tokenFor("alice"), UNKNOWN_ID)
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.detail").value("Watchlist not found"));
    }

    // --- add movie ---

    @Test
    void addReturnsCreatedAndStoresMovieInWatchlist() throws Exception {
        // Arrange
        User alice = saveUser("alice");
        Watchlist watchlist = saveWatchlist(alice, "Favorites");
        Movie movie = saveMovie("Heat");

        // Act
        addMovie(tokenFor("alice"), watchlist.getId(), movie.getId())
                // Assert
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.watchlistId").value(watchlist.getId()))
                .andExpect(jsonPath("$.movieId").value(movie.getId()))
                .andExpect(jsonPath("$.addedAt").exists());
        assertThat(entryCount(watchlist.getId(), movie.getId())).isEqualTo(1);
    }

    @Test
    void addSameMovieTwiceReturnsConflict() throws Exception {
        User alice = saveUser("alice");
        Watchlist watchlist = saveWatchlist(alice, "Favorites");
        Movie movie = saveMovie("Heat");
        addMovie(tokenFor("alice"), watchlist.getId(), movie.getId()).andExpect(status().isCreated());

        addMovie(tokenFor("alice"), watchlist.getId(), movie.getId())
                .andExpect(status().isConflict())
                .andExpect(jsonPath("$.detail").value("Movie is already in this watchlist"));
        assertThat(entryCount(watchlist.getId(), movie.getId())).isEqualTo(1);
    }

    @Test
    void addUnknownMovieReturnsNotFound() throws Exception {
        User alice = saveUser("alice");
        Watchlist watchlist = saveWatchlist(alice, "Favorites");

        addMovie(tokenFor("alice"), watchlist.getId(), UNKNOWN_ID)
                .andExpect(status().isNotFound());
    }

    @Test
    void addToUnknownWatchlistReturnsNotFound() throws Exception {
        saveUser("alice");
        Movie movie = saveMovie("Heat");

        addMovie(tokenFor("alice"), UNKNOWN_ID, movie.getId())
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.detail").value("Watchlist not found"));
    }

    @Test
    void addToSomeoneElsesWatchlistReturnsForbidden() throws Exception {
        User alice = saveUser("alice");
        saveUser("bob");
        Watchlist alicesList = saveWatchlist(alice, "Favorites");
        Movie movie = saveMovie("Heat");

        addMovie(tokenFor("bob"), alicesList.getId(), movie.getId())
                .andExpect(status().isForbidden());
        assertThat(entryCount(alicesList.getId(), movie.getId())).isZero();
    }

    @Test
    void addWithoutMovieIdReturnsBadRequest() throws Exception {
        User alice = saveUser("alice");
        Watchlist watchlist = saveWatchlist(alice, "Favorites");

        mockMvc.perform(post("/api/postgres/watchlists/{id}/movies", watchlist.getId())
                        .header("Authorization", "Bearer " + tokenFor("alice"))
                        .contentType(APPLICATION_JSON)
                        .content("{}"))
                .andExpect(status().isBadRequest());
    }

    @Test
    void addWithoutTokenReturnsUnauthorized() throws Exception {
        User alice = saveUser("alice");
        Watchlist watchlist = saveWatchlist(alice, "Favorites");
        Movie movie = saveMovie("Heat");

        mockMvc.perform(post("/api/postgres/watchlists/{id}/movies", watchlist.getId())
                        .contentType(APPLICATION_JSON)
                        .content("{\"movieId\":" + movie.getId() + "}"))
                .andExpect(status().isUnauthorized());
    }

    // --- remove movie ---

    @Test
    void removeReturnsNoContentAndDeletesOnlyTheEntry() throws Exception {
        // Arrange
        User alice = saveUser("alice");
        Watchlist watchlist = saveWatchlist(alice, "Favorites");
        Movie movie = saveMovie("Heat");
        addMovie(tokenFor("alice"), watchlist.getId(), movie.getId()).andExpect(status().isCreated());

        // Act
        removeMovie(tokenFor("alice"), watchlist.getId(), movie.getId())
                // Assert
                .andExpect(status().isNoContent());
        assertThat(entryCount(watchlist.getId(), movie.getId())).isZero();
        assertThat(movieRepository.existsById(movie.getId())).isTrue();
        assertThat(watchlistRepository.existsById(watchlist.getId())).isTrue();
    }

    @Test
    void removeMovieNotInWatchlistReturnsNotFound() throws Exception {
        User alice = saveUser("alice");
        Watchlist watchlist = saveWatchlist(alice, "Favorites");
        Movie movie = saveMovie("Heat");

        removeMovie(tokenFor("alice"), watchlist.getId(), movie.getId())
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.detail").value("Movie is not in this watchlist"));
    }

    @Test
    void removeFromSomeoneElsesWatchlistReturnsForbiddenAndKeepsEntry() throws Exception {
        User alice = saveUser("alice");
        saveUser("bob");
        Watchlist alicesList = saveWatchlist(alice, "Favorites");
        Movie movie = saveMovie("Heat");
        addMovie(tokenFor("alice"), alicesList.getId(), movie.getId()).andExpect(status().isCreated());

        removeMovie(tokenFor("bob"), alicesList.getId(), movie.getId())
                .andExpect(status().isForbidden());
        assertThat(entryCount(alicesList.getId(), movie.getId())).isEqualTo(1);
    }

    @Test
    void removeFromUnknownWatchlistReturnsNotFound() throws Exception {
        saveUser("alice");
        Movie movie = saveMovie("Heat");

        removeMovie(tokenFor("alice"), UNKNOWN_ID, movie.getId())
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.detail").value("Watchlist not found"));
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

    private Watchlist saveWatchlist(User owner, String name) {
        Watchlist watchlist = new Watchlist();
        watchlist.setUser(owner);
        watchlist.setName(name);
        return watchlistRepository.save(watchlist);
    }

    private long watchlistCount(String username) {
        return transactionTemplate.execute(status -> em.createQuery(
                        "select count(w) from Watchlist w where w.user.username = :username", Long.class)
                .setParameter("username", username)
                .getSingleResult());
    }

    private ResultActions createWatchlist(String token, String body) throws Exception {
        return mockMvc.perform(post("/api/postgres/watchlists")
                .header("Authorization", "Bearer " + token)
                .contentType(APPLICATION_JSON)
                .content(body));
    }

    private ResultActions listWatchlists(String token) throws Exception {
        return mockMvc.perform(get("/api/postgres/watchlists").header("Authorization", "Bearer " + token));
    }

    private ResultActions getWatchlist(String token, int watchlistId) throws Exception {
        return mockMvc.perform(get("/api/postgres/watchlists/{id}", watchlistId)
                .header("Authorization", "Bearer " + token));
    }

    private long entryCount(int watchlistId, int movieId) {
        return transactionTemplate.execute(status -> em.createQuery("""
                        select count(e) from WatchlistMovie e
                        where e.id.watchlistId = :watchlistId and e.id.movieId = :movieId
                        """, Long.class)
                .setParameter("watchlistId", watchlistId)
                .setParameter("movieId", movieId)
                .getSingleResult());
    }

    private String tokenFor(String username) {
        Instant now = Instant.now();
        JwtClaimsSet claims = JwtClaimsSet.builder().subject(username)
                .issuedAt(now).expiresAt(now.plus(Duration.ofHours(1))).build();
        return jwtEncoder.encode(JwtEncoderParameters.from(
                JwsHeader.with(MacAlgorithm.HS256).build(), claims)).getTokenValue();
    }

    private ResultActions addMovie(String token, int watchlistId, int movieId) throws Exception {
        return mockMvc.perform(post("/api/postgres/watchlists/{id}/movies", watchlistId)
                .header("Authorization", "Bearer " + token)
                .contentType(APPLICATION_JSON)
                .content("{\"movieId\":" + movieId + "}"));
    }

    private ResultActions removeMovie(String token, int watchlistId, int movieId) throws Exception {
        return mockMvc.perform(delete("/api/postgres/watchlists/{id}/movies/{movieId}", watchlistId, movieId)
                .header("Authorization", "Bearer " + token));
    }
}
