package com.DAOimp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.kitta.DAO.MenuDAO;
import com.kitta.Models.Menu;
import com.kitta.utility.DBConnection;

public class MenuDAOImpl implements MenuDAO  {

    private static final String INSERT_QUERY =
            "INSERT INTO menu(restaurantId,itemName,description,price,isAvailable,imagePath) VALUES(?,?,?,?,?,?)";

    private static final String SELECT_QUERY =
            "SELECT * FROM menu WHERE menuId=?";

    private static final String SELECT_ALL_QUERY =
            "SELECT * FROM menu";

    private static final String UPDATE_QUERY =
            "UPDATE menu SET restaurantId=?, itemName=?, description=?, price=?, isAvailable=?, imagePath=? WHERE menuId=?";

    private static final String DELETE_QUERY =
            "DELETE FROM menu WHERE menuId=?";

    private static final String SELECT_MENU_BY_RESTAURANT_ID =
            "SELECT * FROM menu WHERE restaurantId=?";

    @Override
    public void addMenu(Menu m) {

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY);

            pstmt.setInt(1, m.getRestaurantId());
            pstmt.setString(2, m.getItemName());
            pstmt.setString(3, m.getDescription());
            pstmt.setDouble(4, m.getPrice());
            pstmt.setBoolean(5, m.getIsAvailable());
            pstmt.setString(6, m.getImagePath());

            int i = pstmt.executeUpdate();

            System.out.println("Rows Inserted : " + i);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void updateMenu(Menu m) {

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);

            pstmt.setInt(1, m.getRestaurantId());
            pstmt.setString(2, m.getItemName());
            pstmt.setString(3, m.getDescription());
            pstmt.setDouble(4, m.getPrice());
            pstmt.setBoolean(5, m.getIsAvailable());
            pstmt.setString(6, m.getImagePath());
            pstmt.setInt(7, m.getMenuId());

            int i = pstmt.executeUpdate();

            System.out.println("Rows Updated : " + i);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteMenu(int id) {

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(DELETE_QUERY);

            pstmt.setInt(1, id);

            int i = pstmt.executeUpdate();

            System.out.println("Rows Deleted : " + i);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Menu getMenu(int id) {

        Connection connection = DBConnection.getConnection();

        Menu menu = null;

        try {

            PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);

            pstmt.setInt(1, id);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                menu = getMenuByResultSet(rs);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return menu;
    }

    @Override
    public List<Menu> getAllMenus() {

        List<Menu> list = new ArrayList<>();

        Connection connection = DBConnection.getConnection();

        try {

            Statement stmt = connection.createStatement();

            ResultSet rs = stmt.executeQuery(SELECT_ALL_QUERY);

            while (rs.next()) {
                list.add(getMenuByResultSet(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public List<Menu> getMenuByRestaurantId(int restaurantId) {

        List<Menu> menuList = new ArrayList<>();

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(SELECT_MENU_BY_RESTAURANT_ID);

            pstmt.setInt(1, restaurantId);

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                menuList.add(getMenuByResultSet(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return menuList;
    }

    private Menu getMenuByResultSet(ResultSet rs) throws SQLException {

        int menuId = rs.getInt("menuId");
        int restaurantId = rs.getInt("restaurantId");
        String itemName = rs.getString("itemName");
        String description = rs.getString("description");
        double price = rs.getDouble("price");
        boolean isAvailable = rs.getBoolean("isAvailable");
        String imagePath = rs.getString("imagePath");

        return new Menu(menuId, restaurantId, itemName, description, price, isAvailable, imagePath);
    }

}