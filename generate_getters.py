import os

models_dir = r"c:\Users\hp\OneDrive\Documents\GitHub\EverElement\backend-springboot\src\main\java\com\smartshopping\model"

user_code = """package com.smartshopping.model;
import jakarta.persistence.*;
import lombok.*;

@Entity @Table(name="users") @Data @NoArgsConstructor @AllArgsConstructor
public class User { 
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; 
    private String name; 
    private String email; 
    private String password; 
    private String role; 

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
}
"""

category_code = """package com.smartshopping.model;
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
"""

brand_code = """package com.smartshopping.model;
import jakarta.persistence.*;
import lombok.*;

@Entity @Table(name="brands") @Data @NoArgsConstructor @AllArgsConstructor
public class Brand { 
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; 
    private String name; 
    private String logoUrl; 

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getLogoUrl() { return logoUrl; }
    public void setLogoUrl(String logoUrl) { this.logoUrl = logoUrl; }
}
"""

product_code = """package com.smartshopping.model;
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
"""

cart_code = """package com.smartshopping.model;
import jakarta.persistence.*;
import lombok.*;

@Entity @Table(name="cart") @Data @NoArgsConstructor @AllArgsConstructor
public class Cart { 
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; 
    private Long userId; 
    private Long productId; 
    private Integer quantity; 

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public Long getProductId() { return productId; }
    public void setProductId(Long productId) { this.productId = productId; }
    public Integer getQuantity() { return quantity; }
    public void setQuantity(Integer quantity) { this.quantity = quantity; }
}
"""

order_entity_code = """package com.smartshopping.model;
import jakarta.persistence.*;
import lombok.*;

@Entity @Table(name="orders") @Data @NoArgsConstructor @AllArgsConstructor
public class OrderEntity { 
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; 
    private Long userId; 
    private Double totalPrice; 
    private String orderStatus; 

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public Double getTotalPrice() { return totalPrice; }
    public void setTotalPrice(Double totalPrice) { this.totalPrice = totalPrice; }
    public String getOrderStatus() { return orderStatus; }
    public void setOrderStatus(String orderStatus) { this.orderStatus = orderStatus; }
}
"""

order_item_code = """package com.smartshopping.model;
import jakarta.persistence.*;
import lombok.*;

@Entity @Table(name="order_items") @Data @NoArgsConstructor @AllArgsConstructor
public class OrderItem { 
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; 
    private Long orderId; 
    private Long productId; 
    private Integer quantity; 
    private Double price; 

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public Long getOrderId() { return orderId; }
    public void setOrderId(Long orderId) { this.orderId = orderId; }
    public Long getProductId() { return productId; }
    public void setProductId(Long productId) { this.productId = productId; }
    public Integer getQuantity() { return quantity; }
    public void setQuantity(Integer quantity) { this.quantity = quantity; }
    public Double getPrice() { return price; }
    public void setPrice(Double price) { this.price = price; }
}
"""

review_code = """package com.smartshopping.model;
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
"""

files_to_write = {
    "User.java": user_code,
    "Category.java": category_code,
    "Brand.java": brand_code,
    "Product.java": product_code,
    "Cart.java": cart_code,
    "OrderEntity.java": order_entity_code,
    "OrderItem.java": order_item_code,
    "Review.java": review_code
}

for filename, content in files_to_write.items():
    filepath = os.path.join(models_dir, filename)
    with open(filepath, 'w') as f:
        f.write(content)
    print(f"Updated {filename}")
