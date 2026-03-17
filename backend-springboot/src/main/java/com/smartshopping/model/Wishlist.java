package com.smartshopping.model;
import jakarta.persistence.*;
import lombok.*;

@Entity @Table(name="wishlist") @Data @NoArgsConstructor @AllArgsConstructor
public class Wishlist { 
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; 
    private Long userId; 
    private Long productId; 

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public Long getProductId() { return productId; }
    public void setProductId(Long productId) { this.productId = productId; }
}