package com.kitta.DAO;


import java.util.List;

import com.kitta.Models.Menu;



public interface MenuDAO {
	
	void addMenu(Menu m);
    void updateMenu(Menu m);
    void deleteMenu(int id);
    Menu getMenu(int id);
    List<Menu> getAllMenus();
	List<Menu> getMenuByRestaurantId(int restaurantId);

}
