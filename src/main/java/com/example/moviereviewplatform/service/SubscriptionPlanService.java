package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.dto.SubscriptionPlanDto;
import com.example.moviereviewplatform.entity.SubscriptionPlan;
import com.example.moviereviewplatform.repository.SubscriptionPlanRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.ArrayList;
import java.util.List;

@Service
public class SubscriptionPlanService {

    @Autowired
    private SubscriptionPlanRepository repository;

    public ArrayList<SubscriptionPlanDto> getAllSubscriptionPlans() {

        List<SubscriptionPlan> plans = repository.findAll();

        ArrayList<SubscriptionPlanDto> planDtos = new ArrayList<>();

        for (SubscriptionPlan plan : plans) {
            planDtos.add(new SubscriptionPlanDto(plan));
        }

        return planDtos;
    }
}
