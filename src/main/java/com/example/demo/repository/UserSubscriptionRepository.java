package com.example.demo.repository;

import com.example.demo.entity.UserSubscription;
import com.example.demo.entity.User;
import com.example.demo.entity.SubscriptionPlan;
import com.example.demo.entity.SubscriptionStatus;
import com.example.demo.dto.UserSubscriptionDto;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;

import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;

@Repository
public class UserSubscriptionRepository {
    @PersistenceContext
    private EntityManager em;

    @Transactional
    public UserSubscriptionDto createUserSubscription(UserSubscriptionDto dto) {

        User user = em.find(User.class, dto.getUserId());

        SubscriptionPlan plan = em.find(
                SubscriptionPlan.class,
                dto.getPlanId()
        );

        if (user == null || plan == null) {
            throw new IllegalArgumentException(
                    "User or Subscription Plan not found"
            );
        }

        UserSubscription subscription = new UserSubscription();

        subscription.setUser(user);
        subscription.setPlan(plan);

        LocalDateTime startDate = dto.getStartedAt() != null
                ? dto.getStartedAt()
                : LocalDateTime.now();

        subscription.setStartedAt(startDate);

        subscription.setExpiresAt(
                startDate.plusDays(plan.getDurationDays())
        );

        subscription.setStatus(
                dto.getStatus() != null
                        ? dto.getStatus()
                        : SubscriptionStatus.ACTIVE
        );

        em.persist(subscription);

        em.flush();

        return new UserSubscriptionDto(subscription);
    }

}
