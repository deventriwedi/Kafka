package com.kafka.producer.controller;

import com.kafka.producer.dto.Order;
import com.kafka.producer.service.OrderProducer;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/orders")
public class OrderController {

    private final OrderProducer producer;

    public OrderController(OrderProducer producer) {
        this.producer = producer;
    }

    @PostMapping("/create")
    public String create(@RequestBody Order order) {
        producer.sendOrder(order);
        return "Order sent to Kafka";
    }
}