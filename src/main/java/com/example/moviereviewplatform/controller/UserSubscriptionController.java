package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.dto.CreateSubscriptionRequest;
import com.example.moviereviewplatform.dto.UserSubscriptionDto;
import com.example.moviereviewplatform.entity.SubscriptionStatus;
import com.example.moviereviewplatform.service.UserSubscriptionService;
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

    private final UserSubscriptionService userSubscriptionService;

    public UserSubscriptionController(UserSubscriptionService userSubscriptionService) {
        this.userSubscriptionService = userSubscriptionService;
    }

    @GetMapping
    public List<UserSubscriptionDto> list(@PathVariable DatabaseType db, @PathVariable int userId,
                                               @AuthenticationPrincipal Jwt jwt,
                                               @RequestParam(required = false) SubscriptionStatus status) {
        return userSubscriptionService.getUserSubscriptions(db, userId, jwt.getSubject(), status);
    }

    @GetMapping("/{subscriptionId}")
    public UserSubscriptionDto get(@PathVariable DatabaseType db, @PathVariable int userId,
                                        @PathVariable int subscriptionId, @AuthenticationPrincipal Jwt jwt) {
        return userSubscriptionService.getUserSubscription(db, userId, subscriptionId, jwt.getSubject());
    }

    @PostMapping
    public ResponseEntity<UserSubscriptionDto> create(@PathVariable DatabaseType db, @PathVariable int userId,
                                                           @AuthenticationPrincipal Jwt jwt,
                                                           @Valid @RequestBody CreateSubscriptionRequest request) {
        UserSubscriptionDto subscription = userSubscriptionService.createUserSubscription(db, userId, jwt.getSubject(), request);
        URI location = ServletUriComponentsBuilder.fromCurrentRequestUri()
                .path("/{id}").buildAndExpand(subscription.getId()).toUri();
        return ResponseEntity.created(location).body(subscription);
    }
}
