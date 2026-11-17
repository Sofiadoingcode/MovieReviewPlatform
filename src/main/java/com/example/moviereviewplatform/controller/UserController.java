package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.dto.UpdateUserRequest;
import com.example.moviereviewplatform.dto.UserResponse;
import com.example.moviereviewplatform.service.UserService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping(DatabaseType.API_BASE + "/users")
public class UserController {

    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/{userId}")
    public UserResponse get(@PathVariable DatabaseType db, @PathVariable int userId) {
        return userService.get(db, userId);
    }

    @PutMapping("/{userId}")
    public UserResponse update(@PathVariable DatabaseType db, @PathVariable int userId,
                               @AuthenticationPrincipal Jwt jwt, @Valid @RequestBody UpdateUserRequest request) {
        return userService.update(db, userId, jwt.getSubject(), request);
    }

    @DeleteMapping("/{userId}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable DatabaseType db, @PathVariable int userId, @AuthenticationPrincipal Jwt jwt) {
        userService.delete(db, userId, jwt.getSubject());
    }
}
