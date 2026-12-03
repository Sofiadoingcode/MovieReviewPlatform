package com.example.moviereviewplatform.migration;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import java.time.Instant;
import java.util.Date;
import java.util.List;
import java.util.Map;
import org.bson.Document;
import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

class PostgresToMongoMigrationTest {

    @Test
    void migratesWatchlistMoviesWithTheirAddedAtTimestamps() throws Exception {
        try (Connection source = DriverManager.getConnection("jdbc:h2:mem:watchlist-migration;MODE=PostgreSQL");
             Statement sql = source.createStatement()) {
            sql.execute("CREATE SCHEMA moviereview");
            sql.execute("""
                    CREATE TABLE moviereview.watchlists
                    (id INT, user_id INT, name VARCHAR(255), created_at TIMESTAMP, updated_at TIMESTAMP)
                    """);
            sql.execute("""
                    CREATE TABLE moviereview.movie_watchlists
                    (watchlist_id INT, movie_id INT, added_at TIMESTAMP)
                    """);
            sql.execute("INSERT INTO moviereview.watchlists (id, user_id, name) VALUES (10, 1, 'Movies'), (11, 1, 'Empty')");
            sql.execute("""
                    INSERT INTO moviereview.movie_watchlists VALUES
                    (10, 42, TIMESTAMP '2024-01-02 03:04:05')
                    """);

            Map<Integer, List<Document>> watchlists = PostgresToMongoMigration.loadUserWatchlists(source);

            assertThat(watchlists.get(1)).hasSize(2);
            List<Document> movies = watchlists.get(1).get(0).getList("movies", Document.class);
            assertThat(movies).singleElement().satisfies(movie -> {
                assertThat(movie.getInteger("movieId")).isEqualTo(42);
                assertThat(movie.getDate("addedAt")).isEqualTo(Date.from(Instant.parse("2024-01-02T03:04:05Z")));
            });
            assertThat(watchlists.get(1).get(1).getList("movies", Document.class)).isEmpty();
        }
    }
}
