package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.database.PersonRole;
import com.example.moviereviewplatform.dto.MovieSummary;
import com.example.moviereviewplatform.dto.Person;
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
        return movieService.getPerson(db, PersonRole.CREATOR, creatorId);
    }

    @GetMapping("/{creatorId}/movies")
    public List<MovieSummary> movies(@PathVariable DatabaseType db, @PathVariable int creatorId) {
        return movieService.moviesOfPerson(db, PersonRole.CREATOR, creatorId);
    }
}
