package com.example.moviereviewplatform.database;

import com.example.moviereviewplatform.dto.CreateMovieRequest;
import com.example.moviereviewplatform.dto.PageResponse;
import com.example.moviereviewplatform.dto.ReviewResponse;
import com.example.moviereviewplatform.dto.SubscriptionPlanDto;
import com.example.moviereviewplatform.dto.UserSubscriptionDto;
import com.example.moviereviewplatform.dto.WatchlistMovieResponse;
import com.example.moviereviewplatform.dto.WatchlistResponse;
import com.example.moviereviewplatform.dto.WatchlistDetailResponse;
import com.example.moviereviewplatform.dto.WatchlistEntryResponse;
import com.example.moviereviewplatform.dto.WatchlistSummaryResponse;
import com.example.moviereviewplatform.entity.SubscriptionStatus;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.EnumMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

public interface DataAccess {

    DatabaseType type();

    PageResponse<MovieSummary> findMovies(String keyword, int page, int size);

    Optional<MovieDetails> findMovie(int movieId);

    boolean movieExists(int movieId);

    Optional<AverageRating> findAverageRating(int movieId);

    MovieDetails createMovie(CreateMovieRequest request);

    boolean saveAiSummary(int movieId, String summary, String model);

    boolean deleteMovie(int movieId);

    Optional<Person> findActor(int actorId);

    List<MovieSummary> findActorMovies(int actorId);

    Optional<Person> findCreator(int creatorId);

    List<MovieSummary> findCreatorMovies(int creatorId);

    PageResponse<MovieReview> findReviews(int movieId, int page, int size);

    Optional<ReviewResponse> findReview(int movieId, int reviewId);

    boolean reviewExists(int userId, int movieId);

    ReviewResponse createReview(int userId, int movieId, int rating, String text);

    Optional<UserAccount> findUser(int userId);

    Optional<UserAccount> findUserByUsername(String username);

    boolean usernameExists(String username);

    UserAccount createUser(String username, String passwordHash);

    UserAccount updateUser(int userId, String username, String passwordHash);

    boolean deleteUser(int userId);

    List<SubscriptionPlanDto> findPlans();

    Optional<SubscriptionPlanDto> findPlan(int planId);

    UserSubscriptionDto createSubscription(int userId, int planId, LocalDateTime startedAt,
                                           LocalDateTime expiresAt, SubscriptionStatus status);

    List<UserSubscriptionDto> findSubscriptions(int userId, SubscriptionStatus status);

    Optional<UserSubscriptionDto> findSubscription(int userId, int subscriptionId);

    Optional<Integer> findWatchlistOwnerId(int watchlistId);

    boolean watchlistContains(int watchlistId, int movieId);

    WatchlistMovieResponse addMovieToWatchlist(int watchlistId, int movieId);

    boolean removeMovieFromWatchlist(int watchlistId, int movieId);

    boolean watchlistNameExists(int userId, String name);

    WatchlistResponse createWatchlist(int userId, String name);

    List<WatchlistSummaryResponse> findWatchlists(int userId);

    Optional<WatchlistDetailResponse> findWatchlist(int watchlistId);

    static Map<DatabaseType, DataAccess> byType(List<DataAccess> all) {
        Map<DatabaseType, DataAccess> map = new EnumMap<>(DatabaseType.class);
        all.forEach(access -> map.put(access.type(), access));
        if (map.size() != DatabaseType.values().length) {
            throw new IllegalStateException("Expected one DataAccess per database, found " + map.keySet());
        }
        return map;
    }

    record MovieSummary(Integer id, String title, Integer releaseYear, String posterUrl) {
    }

    record AverageRating(int movieId, BigDecimal averageRating) {
    }

    record MovieDetails(Integer id, String title, Integer releaseYear, String description,
                        String posterUrl, String trailerUrl, Integer durationMinutes,
                        List<Person> actors, List<Person> creators, List<Genre> genres,
                        String aiSummary) {

        public MovieDetails withAiSummary(String summary) {
            return new MovieDetails(id, title, releaseYear, description, posterUrl, trailerUrl,
                    durationMinutes, actors, creators, genres, summary);
        }
    }

    record Person(Integer id, String name, String imageUrl) {
    }

    record Genre(Integer id, String name) {
    }

    record MovieReview(Integer id, Integer userId, String username, Integer rating, String text,
                       LocalDateTime createdAt, LocalDateTime updatedAt) {
    }
}
