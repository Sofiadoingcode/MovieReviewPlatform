package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.repository.MovieSearchRepository;
import com.example.moviereviewplatform.repository.MovieSearchRepository.MovieSummary;
import com.example.moviereviewplatform.repository.MovieSearchRepository.Person;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/creators")
public class CreatorController {
    private final MovieSearchRepository movieSearchRepository;

    public CreatorController(MovieSearchRepository movieSearchRepository) {
        this.movieSearchRepository = movieSearchRepository;
    }

    @GetMapping("/{creatorId}")
    public ResponseEntity<Person> getCreator(@PathVariable int creatorId) {
        return ResponseEntity.of(movieSearchRepository.findCreator(creatorId));
    }

    @GetMapping("/{creatorId}/movies")
    public ResponseEntity<List<MovieSummary>> getCreatorMovies(@PathVariable int creatorId) {
        return ResponseEntity.of(movieSearchRepository.findCreatorMovies(creatorId));
    }
}
