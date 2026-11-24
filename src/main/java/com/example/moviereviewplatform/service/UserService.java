package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.database.DataAccess;
import com.example.moviereviewplatform.database.DatabaseType;
import com.example.moviereviewplatform.database.UserAccount;
import com.example.moviereviewplatform.dto.UpdateUserRequest;
import com.example.moviereviewplatform.dto.UserResponse;
import com.example.moviereviewplatform.entity.Role;
import com.example.moviereviewplatform.exception.UsernameTakenException;
import java.util.List;
import java.util.Map;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
public class UserService {

    private final Map<DatabaseType, DataAccess> databases;
    private final PasswordEncoder passwordEncoder;

    public UserService(List<DataAccess> databases, PasswordEncoder passwordEncoder) {
        this.databases = DataAccess.byType(databases);
        this.passwordEncoder = passwordEncoder;
    }

    public UserAccount currentUser(DatabaseType db, String username) {
        return databases.get(db).findUserByUsername(username)
                .orElseThrow(() -> new BadCredentialsException("Unknown user"));
    }

    public void requireAdmin(DatabaseType db, String username) {
        if (currentUser(db, username).role() != Role.ADMIN) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Only admins can manage movies");
        }
    }

    public void requireSelf(DatabaseType db, int userId, String callerUsername) {
        databases.get(db).findUser(userId).orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));
        if (currentUser(db, callerUsername).id() != userId) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "You can only access your own account");
        }
    }

    public UserResponse get(DatabaseType db, int userId) {
        return databases.get(db).findUser(userId)
                .map(UserAccount::toResponse)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));
    }

    public UserResponse update(DatabaseType db, int userId, String callerUsername, UpdateUserRequest request) {
        requireSelf(db, userId, callerUsername);
        DataAccess data = databases.get(db);
        boolean renamed = !data.findUser(userId).orElseThrow().username().equals(request.username());
        if (renamed && data.usernameExists(request.username())) {
            throw new UsernameTakenException(request.username());
        }
        try {
            return data.updateUser(userId, request.username(), passwordEncoder.encode(request.password()))
                    .toResponse();
        } catch (DataIntegrityViolationException e) {
            throw new UsernameTakenException(request.username());
        }
    }

    public void delete(DatabaseType db, int userId, String callerUsername) {
        requireSelf(db, userId, callerUsername);
        databases.get(db).deleteUser(userId);
    }
}
