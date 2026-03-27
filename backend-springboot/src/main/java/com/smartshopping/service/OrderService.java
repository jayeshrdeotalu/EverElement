package com.smartshopping.service;
import com.smartshopping.model.OrderEntity;
import com.smartshopping.repository.OrderEntityRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class OrderService {
    @Autowired
    private OrderEntityRepository orderRepository;

    public List<OrderEntity> getOrdersByUser(Long userId) {
        return orderRepository.findByUserId(userId);
    }

    public OrderEntity createOrder(OrderEntity order) {
        order.setOrderStatus("PENDING");
        return orderRepository.save(order);
    }
}