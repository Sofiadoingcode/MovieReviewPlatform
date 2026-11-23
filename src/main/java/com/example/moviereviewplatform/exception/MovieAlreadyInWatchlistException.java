package com.example.moviereviewplatform.exception;

public class MovieAlreadyInWatchlistException extends RuntimeException {

    public MovieAlreadyInWatchlistException(Integer watchlistId, Integer movieId) {
        super("Movie " + movieId + " is already in watchlist " + watchlistId);
    }
}
