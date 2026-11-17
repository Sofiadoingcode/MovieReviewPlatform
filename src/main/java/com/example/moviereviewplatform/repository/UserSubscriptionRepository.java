package com.example.moviereviewplatform.repository;

import com.example.moviereviewplatform.entity.UserSubscription;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserSubscriptionRepository extends JpaRepository<UserSubscription, Integer> {
}
