package com.example.moviereviewplatform.repository;

import com.example.moviereviewplatform.entity.Movie;
import org.springframework.data.jpa.repository.JpaRepository;

public interface MovieRepository extends JpaRepository<Movie, Integer> {
}
