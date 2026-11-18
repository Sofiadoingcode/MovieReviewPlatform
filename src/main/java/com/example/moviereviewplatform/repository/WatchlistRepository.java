package com.example.moviereviewplatform.repository;

import com.example.moviereviewplatform.entity.Watchlist;
import org.springframework.data.jpa.repository.JpaRepository;

public interface WatchlistRepository extends JpaRepository<Watchlist, Integer> {
}
