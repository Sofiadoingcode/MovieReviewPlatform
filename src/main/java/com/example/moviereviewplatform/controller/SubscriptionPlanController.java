package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.dto.SubscriptionPlanDto;
import com.example.moviereviewplatform.service.SubscriptionPlanService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;

@RestController
@RequestMapping("/api/subscriptionplans")
public class SubscriptionPlanController {

    @Autowired
    private SubscriptionPlanService subscriptionPlanService;

    @GetMapping
    public ArrayList<SubscriptionPlanDto> getAllSubscriptionPlans() {
        return subscriptionPlanService.getAllSubscriptionPlans();
    }
}
