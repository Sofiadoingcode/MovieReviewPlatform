package com.example.moviereviewplatform.dto;

import java.time.LocalDateTime;

public record WatchlistEntryResponse(Integer movieId, String title, LocalDateTime addedAt) {
}
