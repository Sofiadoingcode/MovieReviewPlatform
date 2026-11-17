package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.dto.SubscriptionPlanDto;
import com.example.moviereviewplatform.service.SubscriptionPlanService;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping(DatabaseType.API_BASE + "/subscription-plans")
public class SubscriptionPlanController {

    private final SubscriptionPlanService subscriptionPlanService;

    public SubscriptionPlanController(SubscriptionPlanService subscriptionPlanService) {
        this.subscriptionPlanService = subscriptionPlanService;
    }

    @GetMapping
    public List<SubscriptionPlanDto> list(@PathVariable DatabaseType db) {
        return subscriptionPlanService.getAllSubscriptionPlans(db);
    }
}
