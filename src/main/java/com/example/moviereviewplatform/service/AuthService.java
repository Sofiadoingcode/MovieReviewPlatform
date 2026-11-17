package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.database.DataAccess;
import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.database.UserAccount;
import com.example.moviereviewplatform.dto.AuthResponse;
import com.example.moviereviewplatform.dto.LoginRequest;
import com.example.moviereviewplatform.dto.RegisterRequest;
import com.example.moviereviewplatform.exception.UsernameTakenException;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class AuthService {

    private final Map<DatabaseType, DataAccess> databases;
    private final PasswordEncoder passwordEncoder;
    private final TokenService tokenService;
    private final String dummyHash;

    public AuthService(List<DataAccess> databases, PasswordEncoder passwordEncoder, TokenService tokenService) {
        this.databases = DataAccess.byType(databases);
        this.passwordEncoder = passwordEncoder;
        this.tokenService = tokenService;
        this.dummyHash = passwordEncoder.encode("unknown-user-placeholder");
    }

    public AuthResponse login(DatabaseType db, LoginRequest request) {
        Optional<UserAccount> user = databases.get(db).findUserByUsername(request.username());
        String hash = user.map(UserAccount::passwordHash).orElse(dummyHash);
        boolean matches = passwordEncoder.matches(request.password(), hash);
        if (user.isEmpty() || !matches) {
            throw new BadCredentialsException("Invalid username or password");
        }
        return new AuthResponse(tokenService.issue(request.username()));
    }

    public Registration register(DatabaseType db, RegisterRequest request) {
        DataAccess data = databases.get(db);
        if (data.usernameExists(request.username())) {
            throw new UsernameTakenException(request.username());
        }
        UserAccount user;
        try {
            user = data.createUser(request.username(), passwordEncoder.encode(request.password()));
        } catch (DataIntegrityViolationException e) {
            throw new UsernameTakenException(request.username());
        }
        return new Registration(user.id(), new AuthResponse(tokenService.issue(user.username())));
    }

    public record Registration(int userId, AuthResponse token) {
    }
}
