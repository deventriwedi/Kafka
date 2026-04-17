package com.kafka.consumer.service;

import com.kafka.consumer.dto.Order;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Service;

@Service
public class InventoryConsumer {

    @KafkaListener(topics = "order-topic", groupId = "inventory-group")
    public void consume(Order order) {

        System.out.println("Order received:");
        System.out.println(order.getOrderId());
        System.out.println(order.getProduct());
        System.out.println(order.getQuantity());

        System.out.println("Inventory updated!");
    }
}
