package com.kitta.Models;

import java.util.HashMap;
import java.util.Map;

public class Order {
	
	Map<Integer, OrderItem> items;

	public Order() {
		items = new HashMap<Integer, OrderItem>();
	}

	public Map<Integer, OrderItem> getItems() {
		return items;
	}
}
