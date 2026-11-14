package com.example.moviereviewplatform.repository;

import com.example.moviereviewplatform.dto.CreateMovieRequest;
import com.example.moviereviewplatform.entity.Movie;
import com.example.moviereviewplatform.repository.MovieSearchRepository.MovieDetails;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
public class MovieRepository {
    @PersistenceContext
    private EntityManager em;

    @Transactional
    public MovieDetails createMovie(CreateMovieRequest request) {
        Movie movie = new Movie();
        movie.setTitle(request.title());
        movie.setReleaseYear(request.releaseYear());
        movie.setDescription(request.description());
        movie.setPosterUrl(request.posterUrl());
        movie.setTrailerUrl(request.trailerUrl());
        movie.setDurationMinutes(request.durationMinutes());
        em.persist(movie);

        return new MovieDetails(movie.getId(), movie.getTitle(), movie.getReleaseYear(),
                movie.getDescription(), movie.getPosterUrl(), movie.getTrailerUrl(), movie.getDurationMinutes(),
                List.of(), List.of(), List.of());
    }
}
