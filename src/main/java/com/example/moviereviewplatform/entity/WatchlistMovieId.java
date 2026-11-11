package com.example.moviereviewplatform.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.io.Serializable;

// Composite key of movie_watchlists; JPA requires equals/hashCode on embedded ids
@Embeddable
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode
public class WatchlistMovieId implements Serializable {

    @Column(name = "watchlist_id")
    private Integer watchlistId;

    @Column(name = "movie_id")
    private Integer movieId;
}
