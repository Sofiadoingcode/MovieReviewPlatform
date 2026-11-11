package com.example.demo.service;

import com.example.demo.dto.SubscriptionPlanDto;
import com.example.demo.repository.SubscriptionPlanRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.ArrayList;

@Service
public class SubscriptionPlanService {

    @Autowired
    private SubscriptionPlanRepository repository;

    public ArrayList<SubscriptionPlanDto> getAllSubscriptionPlans() {
        return repository.getAllSubscriptionPlans();
    }
}
