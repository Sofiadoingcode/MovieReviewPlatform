package com.example.moviereviewplatform.controller;

import com.example.moviereviewplatform.entity.User;
import com.example.moviereviewplatform.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/users")
public class UserController {

    @Autowired
    private UserService userService;


    @DeleteMapping("/{id}")
    public ResponseEntity<String> deleteUser(@PathVariable Integer id) {

        boolean deleted = userService.deleteUser(id);

        if (!deleted) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok("User deleted successfully");
    }

    @PutMapping("/{id}")
    public ResponseEntity<String> updateUser(
            @PathVariable Integer id,
            @RequestBody User updatedUser) {

        boolean updated = userService.updateUser(id, updatedUser);

        if (!updated) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok("User updated successfully");
    }
}
