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
@RequestMapping(DatabaseType.API_BASE + "/actors")
public class ActorController {

    private final MovieService movieService;

    public ActorController(MovieService movieService) {
        this.movieService = movieService;
    }

    @GetMapping("/{actorId}")
    public Person get(@PathVariable DatabaseType db, @PathVariable int actorId) {
        return movieService.getPerson(db, PersonRole.ACTOR, actorId);
    }

    @GetMapping("/{actorId}/movies")
    public List<MovieSummary> movies(@PathVariable DatabaseType db, @PathVariable int actorId) {
        return movieService.moviesOfPerson(db, PersonRole.ACTOR, actorId);
    }
}
