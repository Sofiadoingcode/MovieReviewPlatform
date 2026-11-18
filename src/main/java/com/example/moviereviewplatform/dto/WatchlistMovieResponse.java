package com.example.moviereviewplatform.dto;

import java.time.LocalDateTime;

public record WatchlistMovieResponse(Integer watchlistId, Integer movieId, LocalDateTime addedAt) {
}
