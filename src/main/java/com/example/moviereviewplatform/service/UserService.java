package com.example.moviereviewplatform.service;

import com.example.moviereviewplatform.entity.User;
import com.example.moviereviewplatform.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    public boolean deleteUser(Integer id) {

        if (!userRepository.existsById(id)) {
            return false;
        }

        userRepository.deleteById(id);

        return true;
    }

    public boolean updateUser(Integer id, User updatedUser) {

        User user = userRepository.findById(id).orElse(null);

        if (user == null) {
            return false;
        }

        user.setUsername(updatedUser.getUsername());
        user.setPasswordHash(updatedUser.getPasswordHash());

        userRepository.save(user);

        return true;
    }
}
