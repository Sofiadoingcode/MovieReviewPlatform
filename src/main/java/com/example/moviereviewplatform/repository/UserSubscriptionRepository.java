package com.example.moviereviewplatform.repository;

import com.example.moviereviewplatform.entity.UserSubscription;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface UserSubscriptionRepository
        extends JpaRepository<UserSubscription, Integer> {

}
