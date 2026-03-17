package com.smartshopping.controller;

import com.smartshopping.model.OrderEntity;
import com.smartshopping.repository.OrderEntityRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/orders")
public class OrderController {

    @Autowired
    private OrderEntityRepository orderRepository;

    @GetMapping("/user/{userId}")
    public ResponseEntity<List<OrderEntity>> getOrdersByUser(@PathVariable Long userId) {
        return ResponseEntity.ok(orderRepository.findAll().stream().filter(o -> o.getUserId().equals(userId)).toList());
    }

    @PostMapping
    public ResponseEntity<OrderEntity> createOrder(@RequestBody OrderEntity order) {
        order.setOrderStatus("PENDING");
        return ResponseEntity.ok(orderRepository.save(order));
    }
}
