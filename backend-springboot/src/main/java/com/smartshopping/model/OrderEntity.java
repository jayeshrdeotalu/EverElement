package com.smartshopping.model;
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
