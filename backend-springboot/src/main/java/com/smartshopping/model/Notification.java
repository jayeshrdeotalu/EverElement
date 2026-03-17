package com.smartshopping.model;
import jakarta.persistence.*;
import lombok.*;

@Entity @Table(name="notifications") @Data @NoArgsConstructor @AllArgsConstructor
public class Notification { 
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; 
    private Long userId; 
    private String message; 

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
}