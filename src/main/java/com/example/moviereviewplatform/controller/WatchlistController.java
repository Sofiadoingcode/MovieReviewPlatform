package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.dto.AddWatchlistMovieRequest;
import com.example.moviereviewplatform.dto.WatchlistMovieResponse;
import com.example.moviereviewplatform.service.WatchlistService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping(DatabaseType.API_BASE + "/watchlists/{watchlistId}/movies")
public class WatchlistController {

    private final WatchlistService watchlistService;

    public WatchlistController(WatchlistService watchlistService) {
        this.watchlistService = watchlistService;
    }

    @PostMapping
    public ResponseEntity<WatchlistMovieResponse> addMovie(@PathVariable DatabaseType db,
                                                           @PathVariable int watchlistId,
                                                           @AuthenticationPrincipal Jwt jwt,
                                                           @Valid @RequestBody AddWatchlistMovieRequest request) {
        WatchlistMovieResponse entry = watchlistService.addMovie(db, jwt.getSubject(), watchlistId, request.movieId());
        return ResponseEntity.status(HttpStatus.CREATED).body(entry);
    }

    @DeleteMapping("/{movieId}")
    public ResponseEntity<Void> removeMovie(@PathVariable DatabaseType db, @PathVariable int watchlistId,
                                            @PathVariable int movieId, @AuthenticationPrincipal Jwt jwt) {
        watchlistService.removeMovie(db, jwt.getSubject(), watchlistId, movieId);
        return ResponseEntity.noContent().build();
    }
}
