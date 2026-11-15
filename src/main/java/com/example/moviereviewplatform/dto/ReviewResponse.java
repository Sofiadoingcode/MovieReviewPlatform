package com.example.moviereviewplatform.dto;

import com.example.moviereviewplatform.entity.Review;

import java.time.LocalDateTime;

public record ReviewResponse(
        Integer id,
        Integer movieId,
        Integer rating,
        String text,
        LocalDateTime createdAt,
        LocalDateTime updatedAt) {

    public static ReviewResponse from(Review review) {
        return new ReviewResponse(review.getId(), review.getMovie().getId(), review.getRating(),
                review.getText(), review.getCreatedAt(), review.getUpdatedAt());
    }
}
