package com.example.demo.controller;

import com.example.demo.dto.SubscriptionPlanDto;
import com.example.demo.service.SubscriptionPlanService;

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
