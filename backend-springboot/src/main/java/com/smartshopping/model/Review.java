package com.smartshopping.model;
import jakarta.persistence.*;
import lombok.*;

@Entity @Table(name="reviews") @Data @NoArgsConstructor @AllArgsConstructor
public class Review { 
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; 
    private Long productId; 
    private Long userId; 
    private Double rating; 
    private String reviewText; 

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public Long getProductId() { return productId; }
    public void setProductId(Long productId) { this.productId = productId; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public Double getRating() { return rating; }
    public void setRating(Double rating) { this.rating = rating; }
    public String getReviewText() { return reviewText; }
    public void setReviewText(String reviewText) { this.reviewText = reviewText; }
}
