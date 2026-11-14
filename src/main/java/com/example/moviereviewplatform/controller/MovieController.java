package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.dto.CreateMovieRequest;
import com.example.moviereviewplatform.repository.MovieRepository;
import com.example.moviereviewplatform.repository.MovieSearchRepository.MovieDetails;
import jakarta.validation.Valid;
import java.net.URI;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/movies")
public class MovieController {
    private final MovieRepository movieRepository;

    public MovieController(MovieRepository movieRepository) {
        this.movieRepository = movieRepository;
    }

    @PostMapping
    public ResponseEntity<MovieDetails> createMovie(@Valid @RequestBody CreateMovieRequest request) {
        MovieDetails movie = movieRepository.createMovie(request);
        return ResponseEntity.created(URI.create("/api/movies/" + movie.id())).body(movie);
    }
}
