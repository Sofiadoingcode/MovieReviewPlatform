package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.dto.SubscriptionPlanDto;
import com.example.moviereviewplatform.dto.UserSubscriptionDto;
import com.example.moviereviewplatform.entity.SubscriptionPlan;
import com.example.moviereviewplatform.entity.SubscriptionStatus;
import com.example.moviereviewplatform.entity.User;
import com.example.moviereviewplatform.entity.UserSubscription;
import com.example.moviereviewplatform.repository.SubscriptionPlanRepository;
import com.example.moviereviewplatform.repository.UserRepository;
import com.example.moviereviewplatform.repository.UserSubscriptionRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.jdbc.core.JdbcAggregateOperations;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.Optional;

@Service
public class UserSubscriptionService {

    @Autowired
    private UserSubscriptionRepository userSubscriptionRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private SubscriptionPlanRepository subscriptionPlanRepository;

    public UserSubscriptionDto createUserSubscription(UserSubscriptionDto dto) {


        User user = userRepository.findById(dto.getUserId())
                .orElseThrow(() -> new RuntimeException("User not found"));

        SubscriptionPlan plan = subscriptionPlanRepository.findById(dto.getPlanId())
                .orElseThrow(() -> new RuntimeException("Subscription plan not found"));

        UserSubscription subscription = new UserSubscription();

        subscription.setUser(user);
        subscription.setPlan(plan);

        LocalDateTime startDate = dto.getStartedAt() != null
                ? dto.getStartedAt()
                : LocalDateTime.now();

        subscription.setStartedAt(startDate);
        subscription.setExpiresAt(startDate.plusDays(plan.getDurationDays()));

        subscription.setStatus(
                dto.getStatus() != null
                        ? dto.getStatus()
                        : SubscriptionStatus.ACTIVE
        );

        UserSubscription savedSubscription =
                userSubscriptionRepository.save(subscription);

        return new UserSubscriptionDto(savedSubscription);
    }

    public SubscriptionPlanDto getActiveSubscriptionPlan(Integer userId) {
        Optional<UserSubscription> subscription =
                userSubscriptionRepository.findByUserIdAndStatus(
                        userId,
                        SubscriptionStatus.ACTIVE
                );

        if (subscription.isEmpty()) {
            return null;
        }

        SubscriptionPlan plan = subscription.get().getPlan();

        return new SubscriptionPlanDto(plan);
    }
}
