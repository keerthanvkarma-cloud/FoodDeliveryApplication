package com.DAOimp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.kitta.DAO.OrderTableDAO;
import com.kitta.Models.OrderTable;
import com.kitta.utility.DBConnection;

public class OrderTableDAOImpl implements OrderTableDAO {

    private static final String INSERT_QUERY =
            "INSERT INTO ordertable(userId, restaurantId, totalAmount, status, paymentMode) VALUES(?,?,?,?,?)";

    private static final String SELECT_QUERY =
            "SELECT * FROM ordertable WHERE orderId=?";

    private static final String SELECT_ALL_QUERY =
            "SELECT * FROM ordertable";

    private static final String UPDATE_QUERY =
            "UPDATE ordertable SET userId=?, restaurantId=?, totalAmount=?, status=?, paymentMode=? WHERE orderId=?";

    private static final String DELETE_QUERY =
            "DELETE FROM ordertable WHERE orderId=?";

    @Override
    public void addOrder(OrderTable o) {

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY);

            pstmt.setInt(1, o.getUserId());
            pstmt.setInt(2, o.getRestaurantId());
            pstmt.setDouble(3, o.getTotalAmount());
            pstmt.setString(4, o.getStatus());
            pstmt.setString(5, o.getPaymentMode());

            int i = pstmt.executeUpdate();
            System.out.println("Rows Inserted : " + i);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void updateOrder(OrderTable o) {

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);

            pstmt.setInt(1, o.getUserId());
            pstmt.setInt(2, o.getRestaurantId());
            pstmt.setDouble(3, o.getTotalAmount());
            pstmt.setString(4, o.getStatus());
            pstmt.setString(5, o.getPaymentMode());
            pstmt.setInt(6, o.getOrderId());

            int i = pstmt.executeUpdate();
            System.out.println("Rows Updated : " + i);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteOrder(int id) {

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
    public OrderTable getOrder(int id) {

        Connection connection = DBConnection.getConnection();
        OrderTable order = null;

        try {

            PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);
            pstmt.setInt(1, id);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                order = getOrderByResultSet(rs);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return order;
    }

    @Override
    public List<OrderTable> getAllOrders() {

        List<OrderTable> list = new ArrayList<>();

        Connection connection = DBConnection.getConnection();

        try {

            Statement stmt = connection.createStatement();
            ResultSet rs = stmt.executeQuery(SELECT_ALL_QUERY);

            while (rs.next()) {
                list.add(getOrderByResultSet(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    private OrderTable getOrderByResultSet(ResultSet rs) throws SQLException {

        int orderId = rs.getInt("orderId");
        int userId = rs.getInt("userId");
        int restaurantId = rs.getInt("restaurantId");
        double totalAmount = rs.getDouble("totalAmount");
        String status = rs.getString("status");
        String paymentMode = rs.getString("paymentMode");
        Timestamp orderDate = rs.getTimestamp("orderDate");

        return new OrderTable(
                orderId,
                userId,
                restaurantId,
                totalAmount,
                status,
                paymentMode,
                orderDate);
    }
}