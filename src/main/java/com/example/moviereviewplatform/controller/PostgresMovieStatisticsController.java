package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.service.PostgresMovieStatisticsService;
import com.example.moviereviewplatform.service.PostgresMovieStatisticsService.TrendingMovie;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/postgres/movies")
public class PostgresMovieStatisticsController {

    private final PostgresMovieStatisticsService statistics;

    public PostgresMovieStatisticsController(PostgresMovieStatisticsService statistics) {
        this.statistics = statistics;
    }

    @GetMapping("/trending")
    public List<TrendingMovie> trending() {
        return statistics.trending();
    }
}
