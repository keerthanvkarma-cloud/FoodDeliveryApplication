package com.kitta.utility;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

	private static final String URL      = "jdbc:mysql://localhost:3306/fooddelivery";
	private static final String USERNAME = "root";
	private static final String PASSWORD = "Root"; // fixed typo: "passward" → "PASSWORD"

	/**
	 * Returns a NEW database connection each time it is called.
	 * This ensures thread-safety under concurrent Tomcat requests.
	 * Caller is responsible for closing the connection after use.
	 */
	public static Connection getConnection() {
		Connection con = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection(URL, USERNAME, PASSWORD);
		} catch (ClassNotFoundException e) {
			System.out.println("DBConnection ERROR: MySQL driver not found!");
			e.printStackTrace();
		} catch (SQLException e) {
			System.out.println("DBConnection ERROR: Could not connect to database!");
			e.printStackTrace();
		}
		return con;
	}

}
