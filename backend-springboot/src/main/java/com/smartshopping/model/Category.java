package com.smartshopping.model;
import jakarta.persistence.*;
import lombok.*;

@Entity @Table(name="categories") @Data @NoArgsConstructor @AllArgsConstructor
public class Category { 
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; 
    private String name; 
    private String imageUrl; 

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
}
