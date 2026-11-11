package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.repository.MovieSearchRepository;
import com.example.moviereviewplatform.repository.MovieSearchRepository.MovieDetails;
import com.example.moviereviewplatform.repository.MovieSearchRepository.MovieReview;
import com.example.moviereviewplatform.repository.MovieSearchRepository.MovieSummary;
import org.springframework.data.domain.Page;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/movies")
public class MovieSearchController {
    private final MovieSearchRepository movieSearchRepository;

    public MovieSearchController(MovieSearchRepository movieSearchRepository) {
        this.movieSearchRepository = movieSearchRepository;
    }

    @GetMapping
    public Page<MovieSummary> browse(
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size") int size) {
        validatePagination(page, size);
        return movieSearchRepository.browse(page, size);
    }

    @GetMapping("/search")
    public Page<MovieSummary> search(
            @RequestParam(name = "keyword", required = false) String keyword,
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size") int size) {
        validatePagination(page, size);
        return movieSearchRepository.search(keyword, page, size);
    }

    @GetMapping("/{movieId}")
    public ResponseEntity<MovieDetails> getDetails(@PathVariable int movieId) {
        return ResponseEntity.of(movieSearchRepository.findDetails(movieId));
    }

    @GetMapping("/{movieId}/reviews")
    public ResponseEntity<Page<MovieReview>> getReviews(
            @PathVariable int movieId,
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size") int size) {
        validatePagination(page, size);
        return ResponseEntity.of(movieSearchRepository.findReviews(movieId, page, size));
    }

    private static void validatePagination(int page, int size) {
        if (page < 0 || size <= 0) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Page must be non-negative and size positive");
        }
    }
}
