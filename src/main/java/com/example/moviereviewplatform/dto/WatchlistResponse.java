package com.example.moviereviewplatform.dto;

import java.time.LocalDateTime;

public record WatchlistResponse(Integer id, String name, LocalDateTime createdAt) {
}
