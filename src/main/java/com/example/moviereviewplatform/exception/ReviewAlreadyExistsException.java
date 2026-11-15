package com.example.moviereviewplatform.exception;

public class ReviewAlreadyExistsException extends RuntimeException {

    public ReviewAlreadyExistsException(Integer movieId) {
        super("Review already exists for movie: " + movieId);
    }
}
