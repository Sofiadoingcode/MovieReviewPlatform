package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.database.DataAccess.MovieReview;
import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.dto.CreateReviewRequest;
import com.example.moviereviewplatform.dto.PageResponse;
import com.example.moviereviewplatform.dto.ReviewResponse;
import com.example.moviereviewplatform.service.ReviewService;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import java.net.URI;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

@RestController
@RequestMapping(DatabaseType.API_BASE + "/movies/{movieId}/reviews")
public class ReviewController {

    private final ReviewService reviewService;

    public ReviewController(ReviewService reviewService) {
        this.reviewService = reviewService;
    }

    @GetMapping
    public PageResponse<MovieReview> list(@PathVariable DatabaseType db, @PathVariable int movieId,
                                          @RequestParam(defaultValue = "0") @Min(0) int page,
                                          @RequestParam(defaultValue = "20") @Min(1) @Max(100) int size) {
        return reviewService.list(db, movieId, page, size);
    }

    @GetMapping("/{reviewId}")
    public ReviewResponse get(@PathVariable DatabaseType db, @PathVariable int movieId, @PathVariable int reviewId) {
        return reviewService.get(db, movieId, reviewId);
    }

    @PostMapping
    public ResponseEntity<ReviewResponse> create(@PathVariable DatabaseType db,
                                                 @AuthenticationPrincipal Jwt jwt,
                                                 @PathVariable int movieId,
                                                 @Valid @RequestBody CreateReviewRequest request) {
        ReviewResponse review = reviewService.create(db, jwt.getSubject(), movieId, request);
        URI location = ServletUriComponentsBuilder.fromCurrentRequestUri()
                .path("/{id}").buildAndExpand(review.id()).toUri();
        return ResponseEntity.created(location).body(review);
    }
}
