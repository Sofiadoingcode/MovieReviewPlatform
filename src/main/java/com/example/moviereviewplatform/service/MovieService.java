package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.database.DataAccess;
import com.example.moviereviewplatform.database.DataAccess.AverageRating;
import com.example.moviereviewplatform.database.DataAccess.MovieDetails;
import com.example.moviereviewplatform.database.DataAccess.MovieReview;
import com.example.moviereviewplatform.database.DataAccess.MovieSummary;
import com.example.moviereviewplatform.database.DataAccess.Person;
import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.dto.CreateMovieRequest;
import com.example.moviereviewplatform.dto.PageResponse;
import com.example.moviereviewplatform.exception.MovieNotFoundException;
import com.example.moviereviewplatform.service.AiSummaryService.GeneratedSummary;
import com.example.moviereviewplatform.service.MovieRatingService.ImdbRating;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.dao.DataAccessException;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
public class MovieService {

    private static final Logger log = LoggerFactory.getLogger(MovieService.class);

    private final Map<DatabaseType, DataAccess> databases;
    private final MovieRatingService ratingService;
    private final UserService userService;
    private final AiSummaryService aiSummaryService;

    public MovieService(List<DataAccess> databases, MovieRatingService ratingService, UserService userService,
                         AiSummaryService aiSummaryService) {
        this.databases = DataAccess.byType(databases);
        this.ratingService = ratingService;
        this.userService = userService;
        this.aiSummaryService = aiSummaryService;
    }

    public PageResponse<MovieSummary> find(DatabaseType db, String keyword, int page, int size) {
        return databases.get(db).findMovies(keyword, page, size);
    }

    public MovieDetails get(DatabaseType db, int movieId) {
        DataAccess access = databases.get(db);
        MovieDetails movie = access.findMovie(movieId).orElseThrow(() -> new MovieNotFoundException(movieId));
        return completeAiSummary(access, movie);
    }

    private MovieDetails completeAiSummary(DataAccess access, MovieDetails movie) {
        if (movie.aiSummary() != null && !movie.aiSummary().isBlank()) {
            return movie;
        }
        return generateSummary(access, movie)
                .map(generated -> {
                    access.saveAiSummary(movie.id(), generated.summary(), generated.model());
                    return movie.withAiSummary(generated.summary());
                })
                .orElse(movie);
    }

    private Optional<GeneratedSummary> generateSummary(DataAccess access, MovieDetails movie) {
        AverageRating rating = null;
        List<MovieReview> reviews = List.of();
        try {
            rating = access.findAverageRating(movie.id()).orElse(null);
            reviews = access.findReviews(movie.id(), 0, 5).content();
        } catch (DataAccessException e) {
            log.warn("Could not read ratings for movie {}; generating the summary without them", movie.id());
        }
        return aiSummaryService.generate(movie, rating, reviews);
    }

    public MovieDetails regenerateAiSummary(DatabaseType db, String username, int movieId) {
        userService.requireAdmin(db, username);
        DataAccess access = databases.get(db);
        MovieDetails movie = access.findMovie(movieId).orElseThrow(() -> new MovieNotFoundException(movieId));
        GeneratedSummary generated = generateSummary(access, movie)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.BAD_GATEWAY,
                        "AI summary generation is unavailable"));
        access.saveAiSummary(movieId, generated.summary(), generated.model());
        return movie.withAiSummary(generated.summary());
    }

    public AverageRating averageRating(DatabaseType db, int movieId) {
        return databases.get(db).findAverageRating(movieId)
                .orElseThrow(() -> new MovieNotFoundException(movieId));
    }

    public MovieDetails create(DatabaseType db, String username, CreateMovieRequest request) {
        userService.requireAdmin(db, username);
        return databases.get(db).createMovie(request);
    }

    public void delete(DatabaseType db, String username, int movieId) {
        userService.requireAdmin(db, username);
        if (!databases.get(db).deleteMovie(movieId)) {
            throw new MovieNotFoundException(movieId);
        }
    }

    public ImdbRating imdbRating(DatabaseType db, int movieId) {
        MovieDetails movie = get(db, movieId);
        return ratingService.getImdbRating(movie.title(), movie.releaseYear());
    }

    public Person getActor(DatabaseType db, int actorId) {
        return databases.get(db).findActor(actorId)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Actor not found"));
    }

    public List<MovieSummary> getActorMovies(DatabaseType db, int actorId) {
        getActor(db, actorId);
        return databases.get(db).findActorMovies(actorId);
    }

    public Person getCreator(DatabaseType db, int creatorId) {
        return databases.get(db).findCreator(creatorId)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Creator not found"));
    }

    public List<MovieSummary> getCreatorMovies(DatabaseType db, int creatorId) {
        getCreator(db, creatorId);
        return databases.get(db).findCreatorMovies(creatorId);
    }
}
