package com.example.moviereviewplatform.exception;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ProblemDetail;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.servlet.mvc.method.annotation.ResponseEntityExceptionHandler;

@RestControllerAdvice
public class ApiExceptionHandler extends ResponseEntityExceptionHandler {

    // DataIntegrityViolationException covers two registrations racing past the exists check
    @ExceptionHandler({UsernameTakenException.class, DataIntegrityViolationException.class})
    public ProblemDetail handleUsernameTaken() {
        return ProblemDetail.forStatusAndDetail(HttpStatus.CONFLICT, "Username is already taken");
    }

    @ExceptionHandler(BadCredentialsException.class)
    public ProblemDetail handleBadCredentials() {
        return ProblemDetail.forStatusAndDetail(HttpStatus.UNAUTHORIZED, "Invalid username or password");
    }

    @ExceptionHandler(MovieNotFoundException.class)
    public ProblemDetail handleMovieNotFound() {
        return ProblemDetail.forStatusAndDetail(HttpStatus.NOT_FOUND, "Movie not found");
    }

    @ExceptionHandler(ReviewAlreadyExistsException.class)
    public ProblemDetail handleReviewAlreadyExists() {
        return ProblemDetail.forStatusAndDetail(HttpStatus.CONFLICT, "You have already reviewed this movie");
    }
}
