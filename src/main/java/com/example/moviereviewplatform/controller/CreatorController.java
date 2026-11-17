package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.database.DataAccess.MovieSummary;
import com.example.moviereviewplatform.database.DataAccess.Person;
import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.service.MovieService;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping(DatabaseType.API_BASE + "/creators")
public class CreatorController {

    private final MovieService movieService;

    public CreatorController(MovieService movieService) {
        this.movieService = movieService;
    }

    @GetMapping("/{creatorId}")
    public Person get(@PathVariable DatabaseType db, @PathVariable int creatorId) {
        return movieService.getCreator(db, creatorId);
    }

    @GetMapping("/{creatorId}/movies")
    public List<MovieSummary> movies(@PathVariable DatabaseType db, @PathVariable int creatorId) {
        return movieService.getCreatorMovies(db, creatorId);
    }
}
