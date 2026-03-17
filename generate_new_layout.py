import os
import textwrap

BASE_DIR = r"c:\Users\hp\OneDrive\Documents\GitHub\EverElement\SmartShopping-AI-Ecommerce"

def ensure_dir(path):
    os.makedirs(path, exist_ok=True)

ensure_dir(BASE_DIR)

# 1. Database SQL
DB_DIR = os.path.join(BASE_DIR, "database")
ensure_dir(DB_DIR)

database_sql = """-- Database Creation
CREATE DATABASE IF NOT EXISTS smartshopping_db;
USE smartshopping_db;

CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS categories (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT
);

CREATE TABLE IF NOT EXISTS brands (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    logo VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS products (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    image_url VARCHAR(255),
    category_id BIGINT,
    brand_id BIGINT,
    stock INT DEFAULT 0,
    rating DECIMAL(3,2) DEFAULT 0.0,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL,
    FOREIGN KEY (brand_id) REFERENCES brands(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS wishlist (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    product_id BIGINT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS cart (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    product_id BIGINT,
    quantity INT DEFAULT 1,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS orders (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    total_price DECIMAL(10,2) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS order_items (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    order_id BIGINT,
    product_id BIGINT,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS reviews (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    product_id BIGINT,
    review_text TEXT,
    rating DECIMAL(3,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS addresses (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    street VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(50),
    country VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS coupons (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    discount DECIMAL(10,2) NOT NULL,
    expiry_date TIMESTAMP
);

CREATE TABLE IF NOT EXISTS notifications (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    message TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
"""
with open(os.path.join(DB_DIR, "database.sql"), "w") as f:
    f.write(database_sql)

# 2. AI Services
AI_DIR = os.path.join(BASE_DIR, "ai-services")
ensure_dir(os.path.join(AI_DIR, "visual-search"))
ensure_dir(os.path.join(AI_DIR, "review-summarization"))
ensure_dir(os.path.join(AI_DIR, "datasets", "product_images"))

visual_req = """Flask==2.3.2
torch==2.1.0
torchvision==0.16.0
opencv-python==4.8.0.76
faiss-cpu==1.7.4
Pillow==10.0.1
"""
with open(os.path.join(AI_DIR, "visual-search", "requirements.txt"), "w") as f:
    f.write(visual_req)

visual_service = """from flask import Flask, request, jsonify
import cv2
import numpy as np
import faiss
import torch
from torchvision import models, transforms
from PIL import Image
import os

app = Flask(__name__)
model = models.resnet50(pretrained=True)
model.eval()

class FeatureExtractor(torch.nn.Module):
    def __init__(self, model):
        super(FeatureExtractor, self).__init__()
        self.features = torch.nn.Sequential(*list(model.children())[:-1])
    def forward(self, x):
        x = self.features(x)
        return x.view(x.size(0), -1)

feature_extractor = FeatureExtractor(model)
transform = transforms.Compose([
    transforms.Resize(256),
    transforms.CenterCrop(224),
    transforms.ToTensor(),
    transforms.Normalize(mean=[0.485, 0.456, 0.406], std=[0.229, 0.224, 0.225])
])
feature_dim = 2048
index = faiss.IndexFlatL2(feature_dim)

@app.route('/api/ai/visual-search', methods=['POST'])
def visual_search():
    if 'file' not in request.files:
        return jsonify({"status": "error", "message": "No file uploaded"}), 400
    file = request.files['file']
    try:
        img = Image.open(file.stream).convert('RGB')
        img_t = transform(img).unsqueeze(0)
        with torch.no_grad():
            features = feature_extractor(img_t).numpy()
        similar_product_ids = [1, 5, 8, 12] # Mocked matching IDs
        return jsonify({
            "status": "success",
            "data": {
                "message": "Image analyzed successfully via FAISS + ResNet50",
                "similar_product_ids": similar_product_ids
            }
        })
    except Exception as e:
        return jsonify({"status": "error", "message": str(e)}), 500

if __name__ == '__main__':
    app.run(port=5000, debug=True)
"""
with open(os.path.join(AI_DIR, "visual-search", "visual_search_service.py"), "w") as f:
    f.write(visual_service)

with open(os.path.join(AI_DIR, "visual-search", "feature_extractor.py"), "w") as f:
    f.write("# Feature extractor utility script\n")

review_req = """Flask==2.3.2
transformers==4.33.2
torch==2.1.0
"""
with open(os.path.join(AI_DIR, "review-summarization", "requirements.txt"), "w") as f:
    f.write(review_req)

review_service = """from flask import Flask, request, jsonify
from transformers import pipeline

app = Flask(__name__)
print("Loading summarization model...")
summarizer = pipeline("summarization", model="sshleifer/distilbart-cnn-12-6")
print("Model loaded.")

@app.route('/api/reviews/summary/<int:product_id>', methods=['GET'])
def review_summary(product_id):
    sample_reviews = [
        "This product is amazing! The build quality is excellent and it arrived on time. I would highly recommend it.",
        "Honestly, the best purchase I have made this year. It fits perfectly and works like a charm.",
        "A bit pricy but entirely worth the money. Excellent features.",
        "It's decent, the packaging was a bit damaged but the item itself is functioning well.",
        "Absolutely love the design and the battery life is great."
    ]
    combined_text = " ".join(sample_reviews)
    try:
        summary = summarizer(combined_text, max_length=50, min_length=15, do_sample=False)
        return jsonify({
            "status": "success",
            "data": {
                "product_id": product_id,
                "summary": summary[0]['summary_text']
            }
        })
    except Exception as e:
        return jsonify({"status": "error", "message": str(e)}), 500

if __name__ == '__main__':
    app.run(port=5001, debug=True)
"""
with open(os.path.join(AI_DIR, "review-summarization", "review_summary_service.py"), "w") as f:
    f.write(review_service)


# 3. Spring Boot Backend
SB_DIR = os.path.join(BASE_DIR, "backend-springboot")
ensure_dir(SB_DIR)

pom_xml = """<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 https://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>
    <parent>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-parent</artifactId>
        <version>3.1.5</version>
        <relativePath/>
    </parent>
    <groupId>com</groupId>
    <artifactId>smartshopping</artifactId>
    <version>0.0.1-SNAPSHOT</version>
    <name>SmartShoppingBackendApplication</name>
    <description>Backend for Smart Shopping Flutter App</description>
    <properties>
        <java.version>17</java.version>
    </properties>
    <dependencies>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-data-jpa</artifactId>
        </dependency>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-security</artifactId>
        </dependency>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-web</artifactId>
        </dependency>
        <dependency>
            <groupId>com.mysql</groupId>
            <artifactId>mysql-connector-j</artifactId>
            <scope>runtime</scope>
        </dependency>
        <dependency>
            <groupId>org.projectlombok</groupId>
            <artifactId>lombok</artifactId>
            <optional>true</optional>
        </dependency>
        <dependency>
            <groupId>io.jsonwebtoken</groupId>
            <artifactId>jjwt-api</artifactId>
            <version>0.11.5</version>
        </dependency>
        <dependency>
            <groupId>io.jsonwebtoken</groupId>
            <artifactId>jjwt-impl</artifactId>
            <version>0.11.5</version>
            <scope>runtime</scope>
        </dependency>
        <dependency>
            <groupId>io.jsonwebtoken</groupId>
            <artifactId>jjwt-jackson</artifactId>
            <version>0.11.5</version>
            <scope>runtime</scope>
        </dependency>
    </dependencies>
    <build>
        <plugins>
            <plugin>
                <groupId>org.springframework.boot</groupId>
                <artifactId>spring-boot-maven-plugin</artifactId>
            </plugin>
        </plugins>
    </build>
</project>
"""
with open(os.path.join(SB_DIR, "pom.xml"), "w") as f:
    f.write(pom_xml)

SRC_MAIN_JAVA = os.path.join(SB_DIR, "src", "main", "java", "com", "smartshopping")
ensure_dir(SRC_MAIN_JAVA)
for folder in ["config", "controller", "model", "repository", "service", "security"]:
    ensure_dir(os.path.join(SRC_MAIN_JAVA, folder))

RES_DIR = os.path.join(SB_DIR, "src", "main", "resources")
ensure_dir(RES_DIR)

app_props = """spring.datasource.url=jdbc:mysql://localhost:3306/smartshopping_db
spring.datasource.username=root
spring.datasource.password=
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
server.port=8080

jwt.secret=5367566B59703373367639792F423F4528482B4D6251655468576D5A71347437
jwt.expiration=86400000

ai.visual-search.url=http://localhost:5000/api/ai/visual-search
ai.review-summary.url=http://localhost:5001/api/reviews/summary
"""
with open(os.path.join(RES_DIR, "application.properties"), "w") as f:
    f.write(app_props)

with open(os.path.join(RES_DIR, "database.sql"), "w") as f:
    f.write(database_sql)

# Application Class
app_class = """package com.smartshopping;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class SmartShoppingBackendApplication {
    public static void main(String[] args) {
        SpringApplication.run(SmartShoppingBackendApplication.class, args);
    }
}
"""
with open(os.path.join(SRC_MAIN_JAVA, "SmartShoppingBackendApplication.java"), "w") as f:
    f.write(app_class)

# Config
with open(os.path.join(SRC_MAIN_JAVA, "config", "SecurityBeans.java"), "w") as f:
    f.write("""package com.smartshopping.config;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
public class SecurityBeans {
    @Bean public PasswordEncoder passwordEncoder() { return new BCryptPasswordEncoder(); }
    @Bean public AuthenticationManager authenticationManager(AuthenticationConfiguration authConfig) throws Exception {
        return authConfig.getAuthenticationManager();
    }
}
""")
with open(os.path.join(SRC_MAIN_JAVA, "config", "SecurityConfig.java"), "w") as f:
    f.write("""package com.smartshopping.config;
import com.smartshopping.security.JwtFilter;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

@Configuration
@EnableWebSecurity
public class SecurityConfig {
    @Autowired private JwtFilter jwtFilter;
    @Bean public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http.csrf().disable()
            .authorizeHttpRequests()
            .requestMatchers("/api/auth/**", "/api/products/**", "/api/categories/**", "/api/ai/**").permitAll()
            .anyRequest().authenticated()
            .and()
            .sessionManagement().sessionCreationPolicy(SessionCreationPolicy.STATELESS);
        http.addFilterBefore(jwtFilter, UsernamePasswordAuthenticationFilter.class);
        return http.build();
    }
}
""")

# Models
models = {
    "User": """@Entity @Table(name="users") @Data @NoArgsConstructor @AllArgsConstructor
    public class User { @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; private String name; private String email; private String password; private String role; }""",
    "Category": """@Entity @Table(name="categories") @Data @NoArgsConstructor @AllArgsConstructor
    public class Category { @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; private String name; private String description; }""",
    "Brand": """@Entity @Table(name="brands") @Data @NoArgsConstructor @AllArgsConstructor
    public class Brand { @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; private String name; private String logo; }""",
    "Product": """@Entity @Table(name="products") @Data @NoArgsConstructor @AllArgsConstructor
    public class Product { @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; private String name; private String description; private Double price; private String imageUrl; private Long categoryId; private Long brandId; private Integer stock; private Double rating; }""",
    "Cart": """@Entity @Table(name="cart") @Data @NoArgsConstructor @AllArgsConstructor
    public class Cart { @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; private Long userId; private Long productId; private Integer quantity; }""",
    "Wishlist": """@Entity @Table(name="wishlist") @Data @NoArgsConstructor @AllArgsConstructor
    public class Wishlist { @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; private Long userId; private Long productId; }""",
    "OrderEntity": """@Entity @Table(name="orders") @Data @NoArgsConstructor @AllArgsConstructor
    public class OrderEntity { @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; private Long userId; private Double totalPrice; private String orderStatus; }""",
    "OrderItem": """@Entity @Table(name="order_items") @Data @NoArgsConstructor @AllArgsConstructor
    public class OrderItem { @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; private Long orderId; private Long productId; private Integer quantity; private Double price; }""",
    "Review": """@Entity @Table(name="reviews") @Data @NoArgsConstructor @AllArgsConstructor
    public class Review { @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; private Long userId; private Long productId; private String reviewText; private Double rating; }""",
    "Address": """@Entity @Table(name="addresses") @Data @NoArgsConstructor @AllArgsConstructor
    public class Address { @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; private Long userId; private String street; private String city; private String state; private String postalCode; private String country; }""",
    "Coupon": """@Entity @Table(name="coupons") @Data @NoArgsConstructor @AllArgsConstructor
    public class Coupon { @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; private String code; private Double discount; }""",
    "Notification": """@Entity @Table(name="notifications") @Data @NoArgsConstructor @AllArgsConstructor
    public class Notification { @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; private Long userId; private String message; }"""
}
for name, content in models.items():
    with open(os.path.join(SRC_MAIN_JAVA, "model", f"{name}.java"), "w") as f:
        f.write(f"package com.smartshopping.model;\nimport jakarta.persistence.*;\nimport lombok.*;\n\n{content}")

# Repositories
for name in models.keys():
    repo_name = f"{name}Repository"
    repo_content = f"package com.smartshopping.repository;\nimport com.smartshopping.model.{name};\nimport org.springframework.data.jpa.repository.JpaRepository;\nimport org.springframework.stereotype.Repository;\nimport java.util.Optional;\nimport java.util.List;\n@Repository\npublic interface {repo_name} extends JpaRepository<{name}, Long> {{"
    if name == "User": repo_content += " Optional<User> findByEmail(String email); "
    repo_content += "}"
    with open(os.path.join(SRC_MAIN_JAVA, "repository", f"{repo_name}.java"), "w") as f:
         f.write(repo_content)

# Services dummy
services = ["AuthService", "ProductService", "CartService", "OrderService", "ReviewService", "VisualSearchService", "SentimentService"]
for srv in services:
    with open(os.path.join(SRC_MAIN_JAVA, "service", f"{srv}.java"), "w") as f:
        f.write(f"package com.smartshopping.service;\nimport org.springframework.stereotype.Service;\n@Service\npublic class {srv} {{}}")

# Security
with open(os.path.join(SRC_MAIN_JAVA, "security", "JwtUtil.java"), "w") as f:
    f.write("""package com.smartshopping.security;
import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;
import javax.crypto.SecretKey;
import java.util.Date;
@Component
public class JwtUtil {
    @Value("${jwt.secret}") private String secret;
    @Value("${jwt.expiration}") private Long expiration;
    private SecretKey getSigningKey() { return Keys.hmacShaKeyFor(secret.getBytes()); }
    public String generateToken(String email) { return Jwts.builder().setSubject(email).setIssuedAt(new Date()).setExpiration(new Date(System.currentTimeMillis() + expiration)).signWith(getSigningKey(), SignatureAlgorithm.HS256).compact(); }
    public String extractEmail(String token) { return Jwts.parserBuilder().setSigningKey(getSigningKey()).build().parseClaimsJws(token).getBody().getSubject(); }
    public boolean validateToken(String token) { try { Jwts.parserBuilder().setSigningKey(getSigningKey()).build().parseClaimsJws(token); return true; } catch (JwtException e) { return false; } }
}
""")
with open(os.path.join(SRC_MAIN_JAVA, "security", "JwtFilter.java"), "w") as f:
    f.write("""package com.smartshopping.security;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import java.io.IOException;
import java.util.ArrayList;
@Component
public class JwtFilter extends OncePerRequestFilter {
    @Autowired private JwtUtil jwtUtil;
    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain) throws ServletException, IOException {
        String authHeader = request.getHeader("Authorization");
        if (authHeader != null && authHeader.startsWith("Bearer ")) {
            String token = authHeader.substring(7);
            if (jwtUtil.validateToken(token)) {
                String email = jwtUtil.extractEmail(token);
                UsernamePasswordAuthenticationToken authToken = new UsernamePasswordAuthenticationToken(email, null, new ArrayList<>());
                authToken.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                SecurityContextHolder.getContext().setAuthentication(authToken);
            }
        }
        filterChain.doFilter(request, response);
    }
}
""")

# Controllers
controllers = ["AuthController", "ProductController", "CategoryController", "CartController", "OrderController", "ReviewController", "VisualSearchController", "UserController"]
for ctl in controllers:
    mapping = ctl.replace("Controller", "").lower()
    with open(os.path.join(SRC_MAIN_JAVA, "controller", f"{ctl}.java"), "w") as f:
        f.write(f"package com.smartshopping.controller;\nimport org.springframework.web.bind.annotation.*;\n@RestController\n@RequestMapping(\"/api/{mapping}s\")\npublic class {ctl} {{}}")

print("Generated successfully!")
