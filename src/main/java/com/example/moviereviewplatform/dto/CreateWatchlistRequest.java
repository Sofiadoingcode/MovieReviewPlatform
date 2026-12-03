package com.example.moviereviewplatform.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record CreateWatchlistRequest(@NotBlank @Size(max = 255) String name) {

    // trimmed here so validation and the uniqueness check both see the stored name
    public CreateWatchlistRequest {
        name = name == null ? null : name.strip();
    }
}
