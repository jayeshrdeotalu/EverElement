package com.smartshopping.model;
import jakarta.persistence.*;
import lombok.*;

@Entity @Table(name="products") @Data @NoArgsConstructor @AllArgsConstructor
public class Product { 
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; 
    private String name; 
    private String description; 
    private Double price; 
    private Double rating; 
    private String imageUrl; 
    private Long categoryId; 
    private Long brandId; 
    
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public Double getPrice() { return price; }
    public void setPrice(Double price) { this.price = price; }
    public Double getRating() { return rating; }
    public void setRating(Double rating) { this.rating = rating; }
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    public Long getCategoryId() { return categoryId; }
    public void setCategoryId(Long categoryId) { this.categoryId = categoryId; }
    public Long getBrandId() { return brandId; }
    public void setBrandId(Long brandId) { this.brandId = brandId; }
}
