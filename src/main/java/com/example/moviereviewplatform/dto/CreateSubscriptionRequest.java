package com.example.moviereviewplatform.dto;

import jakarta.validation.constraints.NotNull;
import java.time.LocalDateTime;

public record CreateSubscriptionRequest(@NotNull Integer planId, LocalDateTime startedAt) {
}
