package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.database.DataAccess.MovieDetails;
import com.example.moviereviewplatform.database.DataAccess.MovieSummary;
import com.example.moviereviewplatform.database.DataAccess.AverageRating;
import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.dto.CreateMovieRequest;
import com.example.moviereviewplatform.dto.PageResponse;
import com.example.moviereviewplatform.service.MovieRatingService.ImdbRating;
import com.example.moviereviewplatform.service.MovieService;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import java.net.URI;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

@RestController
@RequestMapping(DatabaseType.API_BASE + "/movies")
public class MovieController {

    private final MovieService movieService;

    public MovieController(MovieService movieService) {
        this.movieService = movieService;
    }

    @GetMapping
    public PageResponse<MovieSummary> list(@PathVariable DatabaseType db,
                                           @RequestParam(required = false) String q,
                                           @RequestParam(defaultValue = "0") @Min(0) int page,
                                           @RequestParam(defaultValue = "20") @Min(1) @Max(100) int size) {
        return movieService.find(db, q, page, size);
    }

    @GetMapping("/{movieId}")
    public MovieDetails get(@PathVariable DatabaseType db, @PathVariable int movieId) {
        return movieService.get(db, movieId);
    }

    @PostMapping
    public ResponseEntity<MovieDetails> create(@PathVariable DatabaseType db,
                                               @AuthenticationPrincipal Jwt jwt,
                                               @Valid @RequestBody CreateMovieRequest request) {
        MovieDetails movie = movieService.create(db, jwt.getSubject(), request);
        URI location = ServletUriComponentsBuilder.fromCurrentRequestUri()
                .path("/{id}").buildAndExpand(movie.id()).toUri();
        return ResponseEntity.created(location).body(movie);
    }

    @DeleteMapping("/{movieId}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable DatabaseType db, @AuthenticationPrincipal Jwt jwt,
                       @PathVariable int movieId) {
        movieService.delete(db, jwt.getSubject(), movieId);
    }

    @PostMapping("/{movieId}/ai-summary")
    public MovieDetails regenerateAiSummary(@PathVariable DatabaseType db,
                                            @AuthenticationPrincipal Jwt jwt,
                                            @PathVariable int movieId) {
        return movieService.regenerateAiSummary(db, jwt.getSubject(), movieId);
    }

    @GetMapping("/{movieId}/imdb-rating")
    public ImdbRating imdbRating(@PathVariable DatabaseType db, @PathVariable int movieId) {
        return movieService.imdbRating(db, movieId);
    }

    @GetMapping("/{movieId}/average-rating")
    public AverageRating averageRating(@PathVariable DatabaseType db, @PathVariable int movieId) {
        return movieService.averageRating(db, movieId);
    }
}
