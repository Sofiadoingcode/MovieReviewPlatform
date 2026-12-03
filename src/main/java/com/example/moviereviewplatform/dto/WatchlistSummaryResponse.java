package com.example.moviereviewplatform.dto;

import java.time.LocalDateTime;

public record WatchlistSummaryResponse(Integer id, String name, LocalDateTime createdAt, int movieCount) {
}
