package com.smartshopping.model;
import jakarta.persistence.*;
import lombok.*;

@Entity @Table(name="coupons") @Data @NoArgsConstructor @AllArgsConstructor
public class Coupon { 
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id; 
    private String code; 
    private Double discount; 

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }
    public Double getDiscount() { return discount; }
    public void setDiscount(Double discount) { this.discount = discount; }
}