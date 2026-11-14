package com.example.moviereviewplatform.dto;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record CreateMovieRequest(
        @NotBlank @Size(max = 255) String title,
        @Min(1888) Integer releaseYear,
        String description,
        @Size(max = 500) String posterUrl,
        @Size(max = 500) String trailerUrl,
        @Min(1) Integer durationMinutes) {
}
