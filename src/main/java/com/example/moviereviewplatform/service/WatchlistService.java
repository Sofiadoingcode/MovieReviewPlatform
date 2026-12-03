package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.database.DataAccess;
import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.database.UserAccount;
import com.example.moviereviewplatform.dto.WatchlistMovieResponse;
import com.example.moviereviewplatform.dto.WatchlistDetailResponse;
import com.example.moviereviewplatform.dto.WatchlistResponse;
import com.example.moviereviewplatform.dto.WatchlistSummaryResponse;
import com.example.moviereviewplatform.exception.MovieAlreadyInWatchlistException;
import com.example.moviereviewplatform.exception.MovieNotFoundException;
import com.example.moviereviewplatform.exception.WatchlistNameTakenException;
import java.util.List;
import java.util.Map;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
public class WatchlistService {

    private static final String CHANGE_FORBIDDEN = "You can only change your own watchlists";
    private static final String VIEW_FORBIDDEN = "You can only view your own watchlists";

    private final Map<DatabaseType, DataAccess> databases;
    private final UserService userService;

    public WatchlistService(List<DataAccess> databases, UserService userService) {
        this.databases = DataAccess.byType(databases);
        this.userService = userService;
    }

    public WatchlistResponse createWatchlist(DatabaseType db, String username, String name) {
        UserAccount user = userService.currentUser(db, username);
        DataAccess data = databases.get(db);
        if (data.watchlistNameExists(user.id(), name)) {
            throw new WatchlistNameTakenException(name);
        }
        try {
            return data.createWatchlist(user.id(), name);
        } catch (DataIntegrityViolationException e) {
            // another request created the same name between our check and the insert
            throw new WatchlistNameTakenException(name);
        }
    }

    public List<WatchlistSummaryResponse> findMyWatchlists(DatabaseType db, String username) {
        UserAccount user = userService.currentUser(db, username);
        return databases.get(db).findWatchlists(user.id());
    }

    public WatchlistDetailResponse findWatchlist(DatabaseType db, String username, int watchlistId) {
        DataAccess data = requireOwnWatchlist(db, username, watchlistId, VIEW_FORBIDDEN);
        return data.findWatchlist(watchlistId)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Watchlist not found"));
    }

    public WatchlistMovieResponse addMovie(DatabaseType db, String username, int watchlistId, int movieId) {
        DataAccess data = requireOwnWatchlist(db, username, watchlistId, CHANGE_FORBIDDEN);
        if (!data.movieExists(movieId)) {
            throw new MovieNotFoundException(movieId);
        }
        if (data.watchlistContains(watchlistId, movieId)) {
            throw new MovieAlreadyInWatchlistException(watchlistId, movieId);
        }
        try {
            return data.addMovieToWatchlist(watchlistId, movieId);
        } catch (DataIntegrityViolationException e) {
            // another request added the same movie between our check and the insert
            throw new MovieAlreadyInWatchlistException(watchlistId, movieId);
        }
    }

    public void removeMovie(DatabaseType db, String username, int watchlistId, int movieId) {
        DataAccess data = requireOwnWatchlist(db, username, watchlistId, CHANGE_FORBIDDEN);
        if (!data.removeMovieFromWatchlist(watchlistId, movieId)) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Movie is not in this watchlist");
        }
    }

    private DataAccess requireOwnWatchlist(DatabaseType db, String username, int watchlistId, String forbiddenMessage) {
        UserAccount user = userService.currentUser(db, username);
        DataAccess data = databases.get(db);
        Integer ownerId = data.findWatchlistOwnerId(watchlistId)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Watchlist not found"));
        if (!ownerId.equals(user.id())) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, forbiddenMessage);
        }
        return data;
    }
}
