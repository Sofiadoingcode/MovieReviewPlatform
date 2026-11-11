package com.example.moviereviewplatform.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.OnDelete;
import org.hibernate.annotations.OnDeleteAction;

import java.time.LocalDateTime;

// movie_watchlists carries added_at, so it is an entity rather than a plain @ManyToMany
@Entity
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "movie_watchlists")
public class WatchlistMovie {

    @EmbeddedId
    private WatchlistMovieId id = new WatchlistMovieId();

    @MapsId("watchlistId")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "watchlist_id", foreignKey = @ForeignKey(name = "fk_movie_watchlists_watchlist"))
    @OnDelete(action = OnDeleteAction.CASCADE)
    private Watchlist watchlist;

    @MapsId("movieId")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "movie_id", foreignKey = @ForeignKey(name = "fk_movie_watchlists_movie"))
    @OnDelete(action = OnDeleteAction.CASCADE)
    private Movie movie;

    @CreationTimestamp
    @Column(name = "added_at", nullable = false, updatable = false)
    private LocalDateTime addedAt;
}
