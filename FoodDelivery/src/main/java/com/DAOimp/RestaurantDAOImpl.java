package com.DAOimp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.kitta.DAO.RestaurantDAO;
import com.kitta.Models.Restaurant;
import com.kitta.utility.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

    private static final String INSERT_QUERY =
            "INSERT INTO restaurant (restaurantName, cuisineType, deliveryTime, address, rating, isActive, imagePath) VALUES (?,?,?,?,?,?,?)";

    private static final String SELECT_QUERY =
            "SELECT * FROM restaurant WHERE restaurantId=?";

    private static final String SELECT_ALL_QUERY =
            "SELECT * FROM restaurant";

    private static final String UPDATE_QUERY =
            "UPDATE restaurant SET restaurantName=?, cuisineType=?, deliveryTime=?, address=?, rating=?, isActive=?, imagePath=? WHERE restaurantId=?";

    private static final String DELETE_QUERY =
            "DELETE FROM restaurant WHERE restaurantId=?";

    @Override
    public void addRestaurant(Restaurant r) {

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY);

            pstmt.setString(1, r.getRestaurantName());
            pstmt.setString(2, r.getCuisineType());
            pstmt.setInt(3, r.getDeliveryTime());
            pstmt.setString(4, r.getAddress());
            pstmt.setDouble(5, r.getRating());
            pstmt.setBoolean(6, r.getIsActive());
            pstmt.setString(7, r.getImagePath());

            int i = pstmt.executeUpdate();
            System.out.println("Rows Inserted : " + i);

        } catch (SQLException e) {
            e.printStackTrace();
        }

    }

    @Override
    public void updateRestaurant(Restaurant r) {

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);

            pstmt.setString(1, r.getRestaurantName());
            pstmt.setString(2, r.getCuisineType());
            pstmt.setInt(3, r.getDeliveryTime());
            pstmt.setString(4, r.getAddress());
            pstmt.setDouble(5, r.getRating());
            pstmt.setBoolean(6, r.getIsActive());
            pstmt.setString(7, r.getImagePath());
            pstmt.setInt(8, r.getRestaurantId());

            int i = pstmt.executeUpdate();
            System.out.println("Rows Updated : " + i);

        } catch (SQLException e) {
            e.printStackTrace();
        }

    }

    @Override
    public void deleteRestaurant(int id) {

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
    public Restaurant getRestaurant(int id) {

        Connection connection = DBConnection.getConnection();

        Restaurant restaurant = null;

        try {

            PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);

            pstmt.setInt(1, id);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {

                restaurant = getRestaurantByResultSet(rs);

            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return restaurant;
    }

    @Override
    public List<Restaurant> getAllRestaurants() {

        List<Restaurant> list = new ArrayList<>();

        Connection connection = DBConnection.getConnection();

        try {

            Statement stmt = connection.createStatement();

            ResultSet rs = stmt.executeQuery(SELECT_ALL_QUERY);

            while (rs.next()) {

                list.add(getRestaurantByResultSet(rs));

            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    private Restaurant getRestaurantByResultSet(ResultSet rs) throws SQLException {

        int restaurantId = rs.getInt("restaurantId");
        String restaurantName = rs.getString("restaurantName");
        String cuisineType = rs.getString("cuisineType");
        int deliveryTime = rs.getInt("deliveryTime");
        String address = rs.getString("address");
        double rating = rs.getDouble("rating");
        boolean isActive = rs.getBoolean("isActive");
        String imagePath = rs.getString("imagePath");

        return new Restaurant(
                restaurantId,
                restaurantName,
                cuisineType,
                deliveryTime,
                address,
                rating,
                isActive,
                imagePath);
    }
}