package com.kitta.DAO;

import java.util.List;

import com.kitta.Models.user;

public interface userDAO {
	void adduser(user u);
	void updateUser(user u);
	void deleteUser(int id);
	user getUser(int id);
	List<user> getAllUser();
	user getUserByEmail(String email); // needed for login authentication
	user getUserByPhone(String phone); // needed for forgot-password lookup
	void updatePassword(String phone, String newPassword); // needed for password reset
}
