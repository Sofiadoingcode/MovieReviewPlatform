package com.example.moviereviewplatform.service;

import java.util.List;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

@Service
public class PostgresMovieStatisticsService {

    private final JdbcTemplate jdbc;

    public PostgresMovieStatisticsService(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public List<TrendingMovie> trending() {
        return jdbc.query("""
                SELECT id, title, appearances FROM moviereview.trendingmoviesview
                ORDER BY appearances DESC, id
                """, (rs, rowNum) -> new TrendingMovie(
                rs.getInt("id"), rs.getString("title"), rs.getLong("appearances")));
    }

    public record TrendingMovie(int id, String title, long appearances) {}
}
