package com.bookstore;

public class payment {
	int paymentID;
	int OrderNumber;
	String PaymentMethod; //(Credit Card, PayPal, etc.)
	String PaymentStatus;
	Customer user;
	public payment() {
		super();
		// TODO Auto-generated constructor stub
	}
	public payment(int paymentID, int orderNumber, String paymentMethod, String paymentStatus, Customer user) {
		super();
		this.paymentID = paymentID;
		OrderNumber = orderNumber;
		PaymentMethod = paymentMethod;
		PaymentStatus = paymentStatus;
		this.user = user;
	}
	public int getPaymentID() {
		return paymentID;
	}
	public void setPaymentID(int paymentID) {
		this.paymentID = paymentID;
	}
	public int getOrderNumber() {
		return OrderNumber;
	}
	public void setOrderNumber(int orderNumber) {
		OrderNumber = orderNumber;
	}
	public String getPaymentMethod() {
		return PaymentMethod;
	}
	public void setPaymentMethod(String paymentMethod) {
		PaymentMethod = paymentMethod;
	}
	public String getPaymentStatus() {
		return PaymentStatus;
	}
	public void setPaymentStatus(String paymentStatus) {
		PaymentStatus = paymentStatus;
	}
	public Customer getUser() {
		return user;
	}
	public void setUser(Customer user) {
		this.user =user;
	}
	
	
}