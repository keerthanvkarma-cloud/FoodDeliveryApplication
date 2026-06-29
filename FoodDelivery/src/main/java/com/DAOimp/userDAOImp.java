package com.DAOimp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.kitta.DAO.userDAO;
import com.kitta.Models.user;
import com.kitta.utility.DBConnection;

public class userDAOImp implements userDAO {
	private static final String insert_query="insert into user(name,password,email,phone,address,"
			+ "role,lastlogindate) values(?,?,?,?,?,?,?)";
	private static final String getinsert_query="select*from user where id=?";
	private static final String getallinsert_query="select*from user";
	private static final String update_query="update user set name=?,password=?,email=?,phone=?,address=?,lastlogindate=? where id=?";
	static final String delete_query="delete from user where id=?";

	@Override
	public void adduser(user u) {
		Connection connection= DBConnection.getConnection();
		
		try {
			PreparedStatement pstm=connection.prepareStatement(insert_query);
			
			pstm.setString(1, u.getName());
			pstm.setString(2, u.getPassword());
			pstm.setString(3, u.getEmail());
			pstm.setString(4, u.getPhone());
			pstm.setString(5, u.getAddress());
			pstm.setString(6, u.getRole());
			pstm.setTimestamp(7, new Timestamp(System.currentTimeMillis()));

			int i = pstm.executeUpdate();
			System.out.println(i);		
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}

	@Override
	public void updateUser(user u) {
		Connection connection= DBConnection.getConnection();

		try {
			PreparedStatement pstm = connection.prepareStatement(update_query);
			
			pstm.setString(1, u.getName());
			pstm.setString(2, u.getPassword());
			pstm.setString(3, u.getEmail());
			pstm.setString(4, u.getPhone());
			pstm.setString(5, u.getAddress());
			pstm.setTimestamp(6, new Timestamp(System.currentTimeMillis())); // lastlogindate
			pstm.setInt(7, u.getId());                                        // id

			int i = pstm.executeUpdate();
			System.out.println("updateUser rows updated: " + i);
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteUser(int id) {
		Connection connection= DBConnection.getConnection();
		try {
			PreparedStatement pstm = connection.prepareStatement(delete_query);
			pstm.setInt(1, id);
			
			int i=pstm.executeUpdate();
			System.out.println(i);
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}

	@Override
	public user getUser(int id) {
		
		Connection connection= DBConnection.getConnection();
		user u = null;
		try {
			PreparedStatement pstm = connection.prepareStatement(getinsert_query);
			pstm.setInt(1, id);
			ResultSet res = pstm.executeQuery();
			while(res.next()) {
				 u = getUserByResulSet1( res);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return u;
	}


	@Override
	public List<user> getAllUser() {
		List<user> list = new ArrayList<user>();
		Connection connection= DBConnection.getConnection();
		try {
			Statement stmt = connection.createStatement();
			ResultSet res = stmt.executeQuery(getallinsert_query);
			while(res.next()) {
				user u = getUserByResulSet1(res);
				list.add(u);
				
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
	}
	
	private static user getUserByResulSet1(ResultSet res) throws SQLException{
		int userId = res.getInt("id");
		String username = res.getString("name");
		String password = res.getString("password");
		String email = res.getString("email");
		String phone = res.getString("phone");
		String address = res.getString("address");
		String role = res.getString("role");
		Timestamp createdDate = res.getTimestamp("createddate");
		Timestamp lastlodinDate = res.getTimestamp("lastlogindate");
		
		 user u = new user(userId, username, password, email, phone, address, role, createdDate, lastlodinDate);
		return u;
	}

	@Override
	public user getUserByEmail(String email) {
		Connection connection = DBConnection.getConnection();
		user u = null;
		String query = "SELECT * FROM user WHERE email = ?";
		try {
			PreparedStatement pstm = connection.prepareStatement(query);
			pstm.setString(1, email);
			ResultSet res = pstm.executeQuery();
			if (res.next()) {
				u = getUserByResulSet1(res);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return u;
	}

	@Override
	public user getUserByPhone(String phone) {
		Connection connection = DBConnection.getConnection();
		user u = null;
		String query = "SELECT * FROM user WHERE phone = ?";
		try {
			PreparedStatement pstm = connection.prepareStatement(query);
			pstm.setString(1, phone);
			ResultSet res = pstm.executeQuery();
			if (res.next()) {
				u = getUserByResulSet1(res);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return u;
	}

	@Override
	public void updatePassword(String phone, String newPassword) {
		Connection connection = DBConnection.getConnection();
		String query = "UPDATE user SET password = ? WHERE phone = ?";
		try {
			PreparedStatement pstm = connection.prepareStatement(query);
			pstm.setString(1, newPassword);
			pstm.setString(2, phone);
			int i = pstm.executeUpdate();
			System.out.println("updatePassword rows updated: " + i);
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
}
