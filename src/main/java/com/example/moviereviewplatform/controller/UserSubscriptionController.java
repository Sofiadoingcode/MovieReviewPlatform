package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.dto.SubscriptionPlanDto;
import com.example.moviereviewplatform.dto.UserSubscriptionDto;
import com.example.moviereviewplatform.service.SubscriptionPlanService;
import com.example.moviereviewplatform.service.UserSubscriptionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/usersubscriptions")
public class UserSubscriptionController {

    @Autowired
    private UserSubscriptionService userSubscriptionService;

    @PostMapping
    public UserSubscriptionDto createUserSubscription(
            @RequestBody UserSubscriptionDto dto) {
        return userSubscriptionService.createUserSubscription(dto);
    }

    @GetMapping("/{userId}/active-subscription-plan")
    public ResponseEntity<SubscriptionPlanDto> getActiveSubscriptionPlan(
            @PathVariable Integer userId) {

        SubscriptionPlanDto plan = userSubscriptionService.getActiveSubscriptionPlan(userId);

        if (plan == null) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(plan);
    }

}
