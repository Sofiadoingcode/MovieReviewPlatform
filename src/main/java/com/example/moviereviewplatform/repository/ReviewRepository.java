package com.example.moviereviewplatform.repository;

import com.example.moviereviewplatform.entity.Review;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface ReviewRepository extends JpaRepository<Review, Integer> {

    boolean existsByUserIdAndMovieId(Integer userId, Integer movieId);

    Optional<Review> findByUserIdAndMovieId(Integer userId, Integer movieId);
}
