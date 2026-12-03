package com.example.moviereviewplatform.dto;

import java.time.LocalDateTime;
import java.util.List;

public record WatchlistDetailResponse(Integer id, String name, LocalDateTime createdAt,
                                      List<WatchlistEntryResponse> movies) {

    public WatchlistDetailResponse {
        movies = movies == null ? List.of() : List.copyOf(movies);
    }
}
