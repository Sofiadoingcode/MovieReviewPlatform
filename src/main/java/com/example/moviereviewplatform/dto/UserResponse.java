package com.example.moviereviewplatform.dto;

import java.time.LocalDateTime;

public record UserResponse(Integer id, String username, LocalDateTime createdAt, LocalDateTime updatedAt) {
}
