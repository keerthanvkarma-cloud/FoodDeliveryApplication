package com.kitta.DAO;

import java.util.List;

import com.kitta.Models.Restaurant;

public interface RestaurantDAO {
	
	 	void addRestaurant(Restaurant r);
	 	void updateRestaurant(Restaurant r);
	    void deleteRestaurant(int id);
	    Restaurant getRestaurant(int id);
	    List<Restaurant> getAllRestaurants();
}
