package com.example.demo.service;

import com.example.demo.dto.UserSubscriptionDto;
import com.example.demo.repository.UserSubscriptionRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserSubscriptionService {

    @Autowired
    private UserSubscriptionRepository repository;

    public UserSubscriptionDto createUserSubscription(
            UserSubscriptionDto dto) {
        return repository.createUserSubscription(dto);
    }
}
