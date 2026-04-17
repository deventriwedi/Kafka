
package com.kafka.consumer.dto;
import lombok.Data;

@Data
public class Order {

    private String orderId;
    private String product;
    private int quantity;

    public Order() {}
}
