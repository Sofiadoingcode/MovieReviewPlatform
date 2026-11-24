package com.example.moviereviewplatform.database;

import com.example.moviereviewplatform.dto.UserResponse;
import com.example.moviereviewplatform.entity.Role;
import java.time.LocalDateTime;

public record UserAccount(Integer id, String username, String passwordHash, Role role,
                          LocalDateTime createdAt, LocalDateTime updatedAt) {

    public UserResponse toResponse() {
        return new UserResponse(id, username, createdAt, updatedAt);
    }
}
