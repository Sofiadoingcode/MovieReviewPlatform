package com.example.moviereviewplatform.entity;

public enum Role {
    USER, ADMIN;

    public static Role fromStored(String value) {
        return value == null || value.isBlank() ? USER : valueOf(value);
    }
}
