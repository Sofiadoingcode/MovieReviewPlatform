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
@RequestMapping("/api/actors")
public class ActorController {
    private final MovieSearchRepository movieSearchRepository;

    public ActorController(MovieSearchRepository movieSearchRepository) {
        this.movieSearchRepository = movieSearchRepository;
    }

    @GetMapping("/{actorId}")
    public ResponseEntity<Person> getActor(@PathVariable int actorId) {
        return ResponseEntity.of(movieSearchRepository.findActor(actorId));
    }

    @GetMapping("/{actorId}/movies")
    public ResponseEntity<List<MovieSummary>> getActorMovies(@PathVariable int actorId) {
        return ResponseEntity.of(movieSearchRepository.findActorMovies(actorId));
    }
}
