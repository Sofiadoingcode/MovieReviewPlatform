package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.dto.CreateSubscriptionRequest;
import com.example.moviereviewplatform.dto.UserSubscriptionResponse;
import com.example.moviereviewplatform.entity.SubscriptionStatus;
import com.example.moviereviewplatform.service.SubscriptionService;
import jakarta.validation.Valid;
import java.net.URI;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

@RestController
@RequestMapping(DatabaseType.API_BASE + "/users/{userId}/subscriptions")
public class UserSubscriptionController {

    private final SubscriptionService subscriptionService;

    public UserSubscriptionController(SubscriptionService subscriptionService) {
        this.subscriptionService = subscriptionService;
    }

    @GetMapping
    public List<UserSubscriptionResponse> list(@PathVariable DatabaseType db, @PathVariable int userId,
                                               @AuthenticationPrincipal Jwt jwt,
                                               @RequestParam(required = false) SubscriptionStatus status) {
        return subscriptionService.list(db, userId, jwt.getSubject(), status);
    }

    @GetMapping("/{subscriptionId}")
    public UserSubscriptionResponse get(@PathVariable DatabaseType db, @PathVariable int userId,
                                        @PathVariable int subscriptionId, @AuthenticationPrincipal Jwt jwt) {
        return subscriptionService.get(db, userId, subscriptionId, jwt.getSubject());
    }

    @PostMapping
    public ResponseEntity<UserSubscriptionResponse> create(@PathVariable DatabaseType db, @PathVariable int userId,
                                                           @AuthenticationPrincipal Jwt jwt,
                                                           @Valid @RequestBody CreateSubscriptionRequest request) {
        UserSubscriptionResponse subscription = subscriptionService.subscribe(db, userId, jwt.getSubject(), request);
        URI location = ServletUriComponentsBuilder.fromCurrentRequestUri()
                .path("/{id}").buildAndExpand(subscription.id()).toUri();
        return ResponseEntity.created(location).body(subscription);
    }
}
