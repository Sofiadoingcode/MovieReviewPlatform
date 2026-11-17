package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.database.DataAccess;
import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.database.UserAccount;
import com.example.moviereviewplatform.dto.CreateReviewRequest;
import com.example.moviereviewplatform.database.DataAccess.MovieReview;
import com.example.moviereviewplatform.dto.PageResponse;
import com.example.moviereviewplatform.dto.ReviewResponse;
import com.example.moviereviewplatform.exception.MovieNotFoundException;
import com.example.moviereviewplatform.exception.ReviewAlreadyExistsException;
import java.util.List;
import java.util.Map;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
public class ReviewService {

    private final Map<DatabaseType, DataAccess> databases;
    private final UserService userService;

    public ReviewService(List<DataAccess> databases, UserService userService) {
        this.databases = DataAccess.byType(databases);
        this.userService = userService;
    }

    public PageResponse<MovieReview> list(DatabaseType db, int movieId, int page, int size) {
        requireMovie(db, movieId);
        return databases.get(db).findReviews(movieId, page, size);
    }

    public ReviewResponse get(DatabaseType db, int movieId, int reviewId) {
        return databases.get(db).findReview(movieId, reviewId)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Review not found"));
    }

    public ReviewResponse create(DatabaseType db, String username, int movieId, CreateReviewRequest request) {
        UserAccount user = userService.currentUser(db, username);
        requireMovie(db, movieId);
        DataAccess data = databases.get(db);
        if (data.reviewExists(user.id(), movieId)) {
            throw new ReviewAlreadyExistsException(movieId);
        }
        try {
            return data.createReview(user.id(), movieId, request.rating(), request.text());
        } catch (DataIntegrityViolationException e) {
            throw new ReviewAlreadyExistsException(movieId);
        }
    }

    private void requireMovie(DatabaseType db, int movieId) {
        if (!databases.get(db).movieExists(movieId)) {
            throw new MovieNotFoundException(movieId);
        }
    }
}
