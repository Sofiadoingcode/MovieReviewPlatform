package com.example.moviereviewplatform.migration;

import com.example.moviereviewplatform.support.PostgresIntegrationTest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.Instant;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.bson.Document;
import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

class PostgresToMongoMigrationTest {

    @Test
    void migratesWatchlistMoviesWithTheirAddedAtTimestamps() throws Exception {
        try (Connection source = PostgresIntegrationTest.superuserConnection()) {
            source.setAutoCommit(false);
            try {
                int user = insertId(source, "INSERT INTO moviereview.users (username, password_hash) VALUES (?, 'unused') RETURNING id",
                        "migration-test-" + UUID.randomUUID());
                int movie = insertId(source, "INSERT INTO moviereview.movies (title) VALUES (?) RETURNING id",
                        "Migration test movie");
                insertId(source, "INSERT INTO moviereview.watchlists (user_id, name) VALUES (?, ?) RETURNING id",
                        user, "Movies");
                insertId(source, "INSERT INTO moviereview.watchlists (user_id, name) VALUES (?, ?) RETURNING id",
                        user, "Empty");
                try (PreparedStatement entry = source.prepareStatement("""
                        INSERT INTO moviereview.movie_watchlists (watchlist_id, movie_id, added_at)
                        SELECT id, ?, TIMESTAMP '2024-01-02 03:04:05' FROM moviereview.watchlists
                        WHERE user_id = ? AND name = 'Movies'
                        """)) {
                    entry.setInt(1, movie);
                    entry.setInt(2, user);
                    entry.executeUpdate();
                }

                Map<Integer, List<Document>> watchlists = PostgresToMongoMigration.loadUserWatchlists(source);

                assertThat(watchlists.get(user)).hasSize(2);
                List<Document> movies = watchlists.get(user).get(0).getList("movies", Document.class);
                assertThat(movies).singleElement().satisfies(entry -> {
                    assertThat(entry.getInteger("movieId")).isEqualTo(movie);
                    assertThat(entry.getDate("addedAt")).isEqualTo(Date.from(Instant.parse("2024-01-02T03:04:05Z")));
                });
                assertThat(watchlists.get(user).get(1).getList("movies", Document.class)).isEmpty();
            } finally {
                source.rollback();
            }
        }
    }

    private static int insertId(Connection source, String query, Object... params) throws Exception {
        try (PreparedStatement statement = source.prepareStatement(query)) {
            for (int i = 0; i < params.length; i++) {
                statement.setObject(i + 1, params[i]);
            }
            try (ResultSet result = statement.executeQuery()) {
                result.next();
                return result.getInt(1);
            }
        }
    }
}
