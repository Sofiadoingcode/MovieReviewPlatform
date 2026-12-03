package com.example.moviereviewplatform.exception;

import com.mongodb.MongoException;
import jakarta.servlet.http.HttpServletRequest;
import org.neo4j.driver.exceptions.ServiceUnavailableException;
import org.neo4j.driver.exceptions.SessionExpiredException;
import org.springframework.dao.DataAccessResourceFailureException;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ProblemDetail;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.servlet.mvc.method.annotation.ResponseEntityExceptionHandler;

@RestControllerAdvice
public class ApiExceptionHandler extends ResponseEntityExceptionHandler {

    @ExceptionHandler(MovieNotFoundException.class)
    public ProblemDetail handleMovieNotFound() {
        return ProblemDetail.forStatusAndDetail(HttpStatus.NOT_FOUND, "Movie not found");
    }


    @ExceptionHandler({MongoException.class, ServiceUnavailableException.class,
            SessionExpiredException.class, DataAccessResourceFailureException.class})
    public ProblemDetail handleDatabaseUnavailable(HttpServletRequest request) {
        String db = databaseFromPath(request);
        String hint = switch (db) {
            case "mongo", "neo4j" -> " Start it with: docker compose --profile " + db + " up -d";
            default -> "";
        };
        return ProblemDetail.forStatusAndDetail(HttpStatus.SERVICE_UNAVAILABLE,
                "The " + db + " database is not available." + hint);
    }

    private static String databaseFromPath(HttpServletRequest request) {
        String[] segments = request.getRequestURI().split("/");
        return segments.length > 2 ? segments[2] : "requested";
    }

    @ExceptionHandler(BadCredentialsException.class)
    public ProblemDetail handleBadCredentials() {
        return ProblemDetail.forStatusAndDetail(HttpStatus.UNAUTHORIZED, "Invalid username or password");
    }

    @ExceptionHandler(UsernameTakenException.class)
    public ProblemDetail handleUsernameTaken() {
        return ProblemDetail.forStatusAndDetail(HttpStatus.CONFLICT, "Username is already taken");
    }

    @ExceptionHandler(ReviewAlreadyExistsException.class)
    public ProblemDetail handleReviewAlreadyExists() {
        return ProblemDetail.forStatusAndDetail(HttpStatus.CONFLICT, "You have already reviewed this movie");
    }

    @ExceptionHandler(MovieAlreadyInWatchlistException.class)
    public ProblemDetail handleMovieAlreadyInWatchlist() {
        return ProblemDetail.forStatusAndDetail(HttpStatus.CONFLICT, "Movie is already in this watchlist");
    }

    @ExceptionHandler(WatchlistNameTakenException.class)
    public ProblemDetail handleWatchlistNameTaken() {
        return ProblemDetail.forStatusAndDetail(HttpStatus.CONFLICT, "You already have a watchlist with this name");
    }

    @ExceptionHandler(DataIntegrityViolationException.class)
    public ProblemDetail handleConflict() {
        return ProblemDetail.forStatusAndDetail(HttpStatus.CONFLICT, "The request conflicts with existing data");
    }
}
