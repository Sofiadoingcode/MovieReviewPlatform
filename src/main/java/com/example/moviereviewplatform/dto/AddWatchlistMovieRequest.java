package com.example.moviereviewplatform.dto;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;

public record AddWatchlistMovieRequest(@NotNull @Positive Integer movieId) {
}
