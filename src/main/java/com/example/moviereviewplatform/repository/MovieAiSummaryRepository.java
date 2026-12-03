package com.example.moviereviewplatform.repository;

import com.example.moviereviewplatform.entity.MovieAiSummary;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface MovieAiSummaryRepository extends JpaRepository<MovieAiSummary, Integer> {

    Optional<MovieAiSummary> findByMovieId(int movieId);
}
