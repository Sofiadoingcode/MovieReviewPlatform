package com.example.moviereviewplatform.database;

import com.example.moviereviewplatform.dto.UserResponse;
import java.time.LocalDateTime;

public record UserAccount(Integer id, String username, String passwordHash,
                          LocalDateTime createdAt, LocalDateTime updatedAt) {

    public UserResponse toResponse() {
        return new UserResponse(id, username, createdAt, updatedAt);
    }
}
