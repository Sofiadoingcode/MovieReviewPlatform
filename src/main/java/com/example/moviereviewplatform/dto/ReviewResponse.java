package com.example.moviereviewplatform.dto;

import java.time.LocalDateTime;

public record ReviewResponse(
        Integer id,
        Integer movieId,
        Integer userId,
        Integer rating,
        String text,
        LocalDateTime createdAt,
        LocalDateTime updatedAt) {
}
