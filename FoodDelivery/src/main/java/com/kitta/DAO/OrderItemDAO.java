package com.kitta.DAO;

import java.util.List;

import com.kitta.Models.OrderItem;

public interface OrderItemDAO {
	
	   	void addOrderItem(OrderItem oi);
	    void updateOrderItem(OrderItem oi);
	    void deleteOrderItem(int id);
	    OrderItem getOrderItem(int id);
	    List<OrderItem> getAllOrderItems();
	}


