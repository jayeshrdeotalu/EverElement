package com.smartshopping.controller;

import com.smartshopping.model.User;
import com.smartshopping.service.AuthService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    @Autowired
    private AuthService authService;

    @PostMapping("/register")
    public ResponseEntity<?> register(@RequestBody User user) {
        try {
            return ResponseEntity.ok(authService.register(user));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("message", e.getMessage()));
        }
    }

    public record LoginRequest(String email, String password, boolean rememberMe) {}

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody LoginRequest login) {
        try {
            User userReq = new User();
            userReq.setEmail(login.email());
            userReq.setPassword(login.password());
            return ResponseEntity.ok(authService.login(userReq, login.rememberMe()));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.status(401).body(Map.of("message", e.getMessage()));
        }
    }

    public record ForgotPasswordRequest(String email) {}

    @PostMapping("/forgot-password")
    public ResponseEntity<?> forgotPassword(@RequestBody ForgotPasswordRequest request) {
        try {
            return ResponseEntity.ok(authService.forgotPassword(request.email()));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("message", e.getMessage()));
        }
    }

    public record SocialAuthRequest(String email, String name, String token) {}

    @PostMapping("/google")
    public ResponseEntity<?> googleLogin(@RequestBody SocialAuthRequest request) {
        return ResponseEntity.ok(authService.socialLogin(request.email(), request.name(), "GOOGLE"));
    }

    @PostMapping("/facebook")
    public ResponseEntity<?> facebookLogin(@RequestBody SocialAuthRequest request) {
        return ResponseEntity.ok(authService.socialLogin(request.email(), request.name(), "FACEBOOK"));
    }
}
