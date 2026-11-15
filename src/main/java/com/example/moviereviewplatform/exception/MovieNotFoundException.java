package com.example.moviereviewplatform.exception;

public class MovieNotFoundException extends RuntimeException {

    public MovieNotFoundException(Integer movieId) {
        super("Movie not found: " + movieId);
    }
}
