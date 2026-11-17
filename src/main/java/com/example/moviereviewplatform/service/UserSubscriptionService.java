package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.database.DataAccess;
import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.dto.CreateSubscriptionRequest;
import com.example.moviereviewplatform.dto.SubscriptionPlanDto;
import com.example.moviereviewplatform.dto.UserSubscriptionDto;
import com.example.moviereviewplatform.entity.SubscriptionStatus;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
public class UserSubscriptionService {

    private final Map<DatabaseType, DataAccess> databases;
    private final UserService userService;

    public UserSubscriptionService(List<DataAccess> databases, UserService userService) {
        this.databases = DataAccess.byType(databases);
        this.userService = userService;
    }

    public UserSubscriptionDto createUserSubscription(DatabaseType db, int userId, String callerUsername,
                                                      CreateSubscriptionRequest request) {
        userService.requireSelf(db, userId, callerUsername);
        SubscriptionPlanDto plan = databases.get(db).findPlan(request.planId())
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Subscription plan not found"));
        LocalDateTime start = request.startedAt() != null ? request.startedAt() : LocalDateTime.now();
        return databases.get(db).createSubscription(userId, plan.getId(), start,
                start.plusDays(plan.getDurationDays()), SubscriptionStatus.ACTIVE);
    }

    public List<UserSubscriptionDto> getUserSubscriptions(DatabaseType db, int userId, String callerUsername,
                                                          SubscriptionStatus status) {
        userService.requireSelf(db, userId, callerUsername);
        return databases.get(db).findSubscriptions(userId, status);
    }

    public UserSubscriptionDto getUserSubscription(DatabaseType db, int userId, int subscriptionId,
                                                   String callerUsername) {
        userService.requireSelf(db, userId, callerUsername);
        return databases.get(db).findSubscription(userId, subscriptionId)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Subscription not found"));
    }
}
