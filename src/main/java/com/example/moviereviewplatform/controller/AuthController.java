package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.dto.AuthResponse;
import com.example.moviereviewplatform.dto.LoginRequest;
import com.example.moviereviewplatform.dto.RegisterRequest;
import com.example.moviereviewplatform.service.AuthService;
import com.example.moviereviewplatform.service.AuthService.Registration;
import jakarta.validation.Valid;
import java.net.URI;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

@RestController
@RequestMapping(DatabaseType.API_BASE + "/auth")
public class AuthController {

    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    @PostMapping("/register")
    public ResponseEntity<AuthResponse> register(@PathVariable DatabaseType db,
                                                 @Valid @RequestBody RegisterRequest request) {
        Registration registration = authService.register(db, request);
        URI location = ServletUriComponentsBuilder.fromCurrentContextPath()
                .path("/api/{db}/users/{id}").buildAndExpand(db, registration.userId()).toUri();
        return ResponseEntity.created(location).body(registration.token());
    }

    @PostMapping("/login")
    public AuthResponse login(@PathVariable DatabaseType db, @Valid @RequestBody LoginRequest request) {
        return authService.login(db, request);
    }

    @PostMapping("/logout")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void logout(@PathVariable DatabaseType db) {
    }
}
