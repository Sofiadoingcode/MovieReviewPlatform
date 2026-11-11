package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.dto.AuthResponse;
import com.example.moviereviewplatform.dto.LoginRequest;
import com.example.moviereviewplatform.dto.RegisterRequest;
import com.example.moviereviewplatform.entity.User;
import com.example.moviereviewplatform.exception.UsernameTakenException;
import com.example.moviereviewplatform.repository.UserRepository;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class AuthService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final TokenService tokenService;

    private final String dummyHash;

    public AuthService(UserRepository userRepository, PasswordEncoder passwordEncoder, TokenService tokenService) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
        this.tokenService = tokenService;
        this.dummyHash = passwordEncoder.encode("unknown-user-placeholder");
    }

    public AuthResponse login(LoginRequest request) {
        Optional<User> user = userRepository.findByUsername(request.username());
        String hash = user.map(User::getPasswordHash).orElse(dummyHash);
        boolean matches = passwordEncoder.matches(request.password(), hash);
        if (user.isEmpty() || !matches) {
            throw new BadCredentialsException("Invalid username or password");
        }
        return new AuthResponse(tokenService.issue(request.username()));
    }

    public AuthResponse register(RegisterRequest request) {
        if (userRepository.existsByUsername(request.username())) {
            throw new UsernameTakenException(request.username());
        }
        User user = new User();
        user.setUsername(request.username());
        user.setPasswordHash(passwordEncoder.encode(request.password()));
        userRepository.save(user);
        return new AuthResponse(tokenService.issue(user.getUsername()));
    }
}
