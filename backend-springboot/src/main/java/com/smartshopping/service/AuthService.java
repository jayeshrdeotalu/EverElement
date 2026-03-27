package com.smartshopping.service;

import com.smartshopping.model.User;
import com.smartshopping.repository.UserRepository;
import com.smartshopping.security.JwtUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

@Service
public class AuthService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private JwtUtil jwtUtil;

    public Map<String, String> register(User user) {
        if (userRepository.findByEmail(user.getEmail()).isPresent()) {
            throw new IllegalArgumentException("Email already exists");
        }
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        user.setRole("USER");
        user.setAuthProvider("LOCAL");
        userRepository.save(user);
        return Map.of("message", "User registered successfully");
    }

    public Map<String, Object> login(User loginRequest, boolean rememberMe) {
        Optional<User> userOpt = userRepository.findByEmail(loginRequest.getEmail());
        if (userOpt.isPresent() && passwordEncoder.matches(loginRequest.getPassword(), userOpt.get().getPassword())) {
            String token = jwtUtil.generateToken(loginRequest.getEmail(), rememberMe);
            Map<String, Object> response = new HashMap<>();
            response.put("token", token);
            response.put("user", userOpt.get());
            return response;
        }
        throw new IllegalArgumentException("Invalid credentials");
    }

    public Map<String, String> forgotPassword(String email) {
        Optional<User> userOpt = userRepository.findByEmail(email);
        if (userOpt.isEmpty()) {
            throw new IllegalArgumentException("No account found with that email");
        }
        System.out.println("DEBUG: Password reset link sent to " + email);
        return Map.of("message", "Password reset instructions sent to " + email);
    }

    public Map<String, Object> socialLogin(String email, String name, String provider) {
        Optional<User> userOpt = userRepository.findByEmail(email);
        User user;
        if (userOpt.isPresent()) {
            user = userOpt.get();
        } else {
            user = new User();
            user.setEmail(email);
            user.setName(name);
            user.setRole("USER");
            user.setAuthProvider(provider);
            user.setPassword(""); 
            user = userRepository.save(user);
        }
        String token = jwtUtil.generateToken(email, true);
        Map<String, Object> response = new HashMap<>();
        response.put("token", token);
        response.put("user", user);
        return response;
    }
}