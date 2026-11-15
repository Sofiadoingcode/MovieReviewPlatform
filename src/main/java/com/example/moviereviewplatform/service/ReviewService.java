package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.dto.CreateReviewRequest;
import com.example.moviereviewplatform.dto.ReviewResponse;
import com.example.moviereviewplatform.entity.Movie;
import com.example.moviereviewplatform.entity.Review;
import com.example.moviereviewplatform.entity.User;
import com.example.moviereviewplatform.exception.MovieNotFoundException;
import com.example.moviereviewplatform.exception.ReviewAlreadyExistsException;
import com.example.moviereviewplatform.repository.MovieRepository;
import com.example.moviereviewplatform.repository.ReviewRepository;
import com.example.moviereviewplatform.repository.UserRepository;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class ReviewService {

    private final ReviewRepository reviewRepository;
    private final UserRepository userRepository;
    private final MovieRepository movieRepository;

    public ReviewService(ReviewRepository reviewRepository, UserRepository userRepository,
                         MovieRepository movieRepository) {
        this.reviewRepository = reviewRepository;
        this.userRepository = userRepository;
        this.movieRepository = movieRepository;
    }

    @Transactional
    public ReviewResponse create(String username, Integer movieId, CreateReviewRequest request) {
        User user = userRepository.findByUsername(username)
                .orElseThrow(() -> new BadCredentialsException("Unknown user"));
        Movie movie = movieRepository.findById(movieId)
                .orElseThrow(() -> new MovieNotFoundException(movieId));
        if (reviewRepository.existsByUserIdAndMovieId(user.getId(), movieId)) {
            throw new ReviewAlreadyExistsException(movieId);
        }

        Review review = new Review();
        review.setUser(user);
        review.setMovie(movie);
        review.setRating(request.rating());
        review.setText(request.text());
        return ReviewResponse.from(reviewRepository.saveAndFlush(review));
    }
}
