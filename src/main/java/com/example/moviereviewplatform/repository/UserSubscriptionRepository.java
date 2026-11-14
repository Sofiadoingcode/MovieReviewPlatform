package com.example.moviereviewplatform.repository;

import com.example.moviereviewplatform.entity.SubscriptionStatus;
import com.example.moviereviewplatform.entity.UserSubscription;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UserSubscriptionRepository
        extends JpaRepository<UserSubscription, Integer> {

    Optional<UserSubscription> findByUserIdAndStatus(
            Integer userId,
            SubscriptionStatus status
    );

}
