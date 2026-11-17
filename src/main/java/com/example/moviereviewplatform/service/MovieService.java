package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.database.DataAccess;
import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.database.PersonRole;
import com.example.moviereviewplatform.dto.CreateMovieRequest;
import com.example.moviereviewplatform.dto.MovieDetails;
import com.example.moviereviewplatform.dto.MovieSummary;
import com.example.moviereviewplatform.dto.PageResponse;
import com.example.moviereviewplatform.dto.Person;
import com.example.moviereviewplatform.exception.NotFoundException;
import com.example.moviereviewplatform.service.MovieRatingService.ImdbRating;
import java.util.List;
import java.util.Map;
import org.springframework.stereotype.Service;

@Service
public class MovieService {

    private final Map<DatabaseType, DataAccess> databases;
    private final MovieRatingService ratingService;

    public MovieService(List<DataAccess> databases, MovieRatingService ratingService) {
        this.databases = DataAccess.byType(databases);
        this.ratingService = ratingService;
    }

    public PageResponse<MovieSummary> find(DatabaseType db, String keyword, int page, int size) {
        return databases.get(db).findMovies(keyword, page, size);
    }

    public MovieDetails get(DatabaseType db, int movieId) {
        return databases.get(db).findMovie(movieId).orElseThrow(() -> new NotFoundException("Movie not found"));
    }

    public MovieDetails create(DatabaseType db, CreateMovieRequest request) {
        return databases.get(db).createMovie(request);
    }

    public void delete(DatabaseType db, int movieId) {
        if (!databases.get(db).deleteMovie(movieId)) {
            throw new NotFoundException("Movie not found");
        }
    }

    public ImdbRating imdbRating(DatabaseType db, int movieId) {
        MovieDetails movie = get(db, movieId);
        return ratingService.getImdbRating(movie.title(), movie.releaseYear());
    }

    public Person getPerson(DatabaseType db, PersonRole role, int personId) {
        return databases.get(db).findPerson(role, personId)
                .orElseThrow(() -> new NotFoundException(notFound(role)));
    }

    public List<MovieSummary> moviesOfPerson(DatabaseType db, PersonRole role, int personId) {
        getPerson(db, role, personId);
        return databases.get(db).findMoviesOfPerson(role, personId);
    }

    private static String notFound(PersonRole role) {
        return role == PersonRole.ACTOR ? "Actor not found" : "Creator not found";
    }
}
