package com.example.moviereviewplatform.dto;

import com.example.moviereviewplatform.entity.UserSubscription;
import com.example.moviereviewplatform.entity.SubscriptionStatus;

import lombok.Getter;
import lombok.Setter;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class UserSubscriptionDto {

    private Integer id;
    private Integer userId;
    private Integer planId;
    private LocalDateTime startedAt;
    private LocalDateTime expiresAt;
    private SubscriptionStatus status;
    private LocalDateTime createdAt;
    private SubscriptionPlanDto plan;

    public UserSubscriptionDto(UserSubscription subscription) {

        this.id = subscription.getId();

        if (subscription.getUser() != null)
            this.userId = subscription.getUser().getId();

        if (subscription.getPlan() != null) {
            this.planId = subscription.getPlan().getId();
            this.plan = new SubscriptionPlanDto(subscription.getPlan());
        }

        this.startedAt = subscription.getStartedAt();
        this.expiresAt = subscription.getExpiresAt();
        this.status = subscription.getStatus();
        this.createdAt = subscription.getCreatedAt();
    }
}
