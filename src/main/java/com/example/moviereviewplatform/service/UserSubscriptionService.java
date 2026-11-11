package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.dto.UserSubscriptionDto;
import com.example.moviereviewplatform.repository.UserSubscriptionRepository;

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
