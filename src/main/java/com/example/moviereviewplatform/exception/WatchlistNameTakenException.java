package com.example.moviereviewplatform.exception;

public class WatchlistNameTakenException extends RuntimeException {

    public WatchlistNameTakenException(String name) {
        super("You already have a watchlist named " + name);
    }
}
