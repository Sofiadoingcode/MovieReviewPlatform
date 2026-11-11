package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.dto.UserSubscriptionDto;
import com.example.moviereviewplatform.service.SubscriptionPlanService;
import com.example.moviereviewplatform.service.UserSubscriptionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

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

}
