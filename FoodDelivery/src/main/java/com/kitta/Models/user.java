package com.kitta.Models;

import java.sql.Timestamp;

public class user {
	
	private int id;
	private String name;
	private String password;
	private String email;
	private String phone;
	private String address; 
	private String role;
	private Timestamp createddate;
	private Timestamp lastlogindate;	
	public user() {
		// TODO Auto-generated constructor stub
	}
	
	public user(int id, String name, String password, String email, String phone, String address, String role, Timestamp createddate,
			Timestamp lastlogindate) {
		super();
		this.id = id;
		this.name = name;
		this.password = password;
		this.email = email;
		this.phone = phone;
		this.address = address;
		this.role = role;
		this.createddate = createddate;
		this.lastlogindate = lastlogindate;
	}

	public user(String name, String password, String email, String phone, String address, String role) {
		super();
		this.name = name;
		this.password = password;
		this.email = email;
		this.phone = phone;
		this.address = address;
		this.role = role;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getRole() {
		return role;
	}
	public void setRole(String role) {
		this.role = role;
	}
	public Timestamp getCreateddate() {
		return createddate;
	}
	public void setCreateddate(Timestamp createddate) {
		this.createddate = createddate;
	}
	public Timestamp getLastlogindate() {
		return lastlogindate;
	}
	public void setLastlogindate(Timestamp lastlogindate) {
		this.lastlogindate = lastlogindate;
	}
	@Override
	public String toString() {
		return "user [id=" + id + ", name=" + name + ", password=" + password + ", email=" + email
				+ ", phone=" + phone + ", address="
				+ address + ", role=" + role + ", createddate=" + createddate + ", lastlogindate=" + lastlogindate
				+ "]";
	}
	
	
}
