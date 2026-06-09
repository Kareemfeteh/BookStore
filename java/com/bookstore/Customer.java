package com.bookstore;
public class Customer {
	//public int customerID;
	public String UserName;
	public String password;
	public String Email;
	public String address;
	public String OrderHistory;
	
	public Customer( String userName, String password, String email, String address, String orderHistory) {
		super();
		//this.customerID = customerID;
		this.UserName = userName;
		this.password = password;
		this.Email = email;
		this.address = address;
		this.OrderHistory = orderHistory;
	}
	
/*	public int getCustomerID() {
		return customerID;
	}


	public void setCustomerID(int customerID) {
		this.customerID = customerID;
	}
*/

	public String getUserName() {
		return UserName;
	}
	
	public void setUserName(String userName) {
		UserName = userName;
	}
	
	public String getPassword() {
		return password;
	}
	
	public void setPassword(String password) {
		this.password = password;
	}
	
	public String getEmail() {
		return Email;
	}
	
	public void setEmail(String email) {
		Email = email;
	}
	
	public String getAddress() {
		return address;
	}
	
	public void setAddress(String address) {
		this.address = address;
	}
	
	public String getOrderHistory() {
		return OrderHistory;
	}
	
	public void setOrderHistory(String orderHistory) {
		OrderHistory = orderHistory;
	}

}