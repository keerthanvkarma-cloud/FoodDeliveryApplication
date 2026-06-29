package com.kitta.DAO;

import java.util.List;

import com.kitta.Models.OrderTable;



public interface OrderTableDAO {
	
	void addOrder(OrderTable o);
    void updateOrder(OrderTable o);
    void deleteOrder(int id);
    OrderTable getOrder(int id);
    List<OrderTable> getAllOrders();
}
	
	
