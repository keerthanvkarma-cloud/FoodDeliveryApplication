package com.DAOimp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.kitta.DAO.OrderItemDAO;
import com.kitta.Models.OrderItem;
import com.kitta.utility.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO {

    private static final String INSERT_QUERY =
            "INSERT INTO orderitem(orderId, menuId, restaurantId, itemName, price, quantity, itemTotal) VALUES(?,?,?,?,?,?,?)";

    private static final String SELECT_QUERY =
            "SELECT * FROM orderitem WHERE orderItemId=?";

    private static final String SELECT_ALL_QUERY =
            "SELECT * FROM orderitem";

    private static final String UPDATE_QUERY =
            "UPDATE orderitem SET orderId=?, menuId=?, restaurantId=?, itemName=?, price=?, quantity=?, itemTotal=? WHERE orderItemId=?";

    private static final String DELETE_QUERY =
            "DELETE FROM orderitem WHERE orderItemId=?";

    @Override
    public void addOrderItem(OrderItem oi) {

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY);

            pstmt.setInt(1, oi.getOrderId());
            pstmt.setInt(2, oi.getMenuId());
            pstmt.setInt(3, oi.getRestaurantId());
            pstmt.setString(4, oi.getItemName());
            pstmt.setDouble(5, oi.getPrice());
            pstmt.setInt(6, oi.getQuantity());
            pstmt.setDouble(7, oi.getItemTotal());

            int i = pstmt.executeUpdate();

            System.out.println("Rows Inserted : " + i);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void updateOrderItem(OrderItem oi) {

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);

            pstmt.setInt(1, oi.getOrderId());
            pstmt.setInt(2, oi.getMenuId());
            pstmt.setInt(3, oi.getRestaurantId());
            pstmt.setString(4, oi.getItemName());
            pstmt.setDouble(5, oi.getPrice());
            pstmt.setInt(6, oi.getQuantity());
            pstmt.setDouble(7, oi.getItemTotal());
            pstmt.setInt(8, oi.getOrderItemId());

            int i = pstmt.executeUpdate();

            System.out.println("Rows Updated : " + i);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteOrderItem(int id) {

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
    public OrderItem getOrderItem(int id) {

        Connection connection = DBConnection.getConnection();

        OrderItem orderItem = null;

        try {

            PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);

            pstmt.setInt(1, id);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {

                orderItem = getOrderItemByResultSet(rs);

            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return orderItem;
    }

    @Override
    public List<OrderItem> getAllOrderItems() {

        List<OrderItem> list = new ArrayList<>();

        Connection connection = DBConnection.getConnection();

        try {

            Statement stmt = connection.createStatement();

            ResultSet rs = stmt.executeQuery(SELECT_ALL_QUERY);

            while (rs.next()) {

                list.add(getOrderItemByResultSet(rs));

            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    private OrderItem getOrderItemByResultSet(ResultSet rs) throws SQLException {

        int orderItemId = rs.getInt("orderItemId");
        int orderId = rs.getInt("orderId");
        int menuId = rs.getInt("menuId");
        int restaurantId = rs.getInt("restaurantId");
        String itemName = rs.getString("itemName");
        double price = rs.getDouble("price");
        int quantity = rs.getInt("quantity");
        double itemTotal = rs.getDouble("itemTotal");

        return new OrderItem(
                orderItemId,
                orderId,
                menuId,
                restaurantId,
                itemName,
                price,
                quantity,
                itemTotal
        );
    }
}