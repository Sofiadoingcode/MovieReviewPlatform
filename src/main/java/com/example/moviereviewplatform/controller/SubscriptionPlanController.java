package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.dto.SubscriptionPlanResponse;
import com.example.moviereviewplatform.service.SubscriptionService;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping(DatabaseType.API_BASE + "/subscription-plans")
public class SubscriptionPlanController {

    private final SubscriptionService subscriptionService;

    public SubscriptionPlanController(SubscriptionService subscriptionService) {
        this.subscriptionService = subscriptionService;
    }

    @GetMapping
    public List<SubscriptionPlanResponse> list(@PathVariable DatabaseType db) {
        return subscriptionService.plans(db);
    }
}
