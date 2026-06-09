package com.bookstore;

import java.util.Date;
import java.util.ArrayList;
import java.util.List;

public class Order {
    private int orderId; // Changed variable names to follow Java naming conventions
    private Customer customer; // Renamed for clarity
    private int listOfBooks;
    private List<Book> books; // This will hold the books in the order
    private Date orderDate;
    private String shippingAddress;
    private String paymentStatus;
    private int totalPrice;

    // Default constructor (initialize books list)
    public Order() {
        this.books = new ArrayList<>(); // Initialize the books list
    }

    // Parameterized constructor
    public Order(int orderId, Customer customer, int listOfBooks, Date orderDate, String shippingAddress,
                 String paymentStatus, int totalPrice) {
        this.orderId = orderId;
        this.customer = customer;
        this.listOfBooks = listOfBooks;
        this.orderDate = orderDate;
        this.shippingAddress = shippingAddress;
        this.paymentStatus = paymentStatus;
        this.totalPrice = totalPrice;
        this.books = new ArrayList<>(); // Initialize the books list
    }

    // Add a book to the order
    public void addBookToOrder(Book book) {
        if (book != null) {
            books.add(book); // Add the book to the list
            calculateTotalPrice(); // Recalculate the total price
        }
    }

    // Calculate the total price of the books in the order
    public int calculateTotalPrice() {
        totalPrice = books.stream().mapToInt(Book::getPrice).sum(); // Use Java Streams for clarity
        return totalPrice;
    }

    // Getters and Setters
    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public String getCustomerName() {
        return (customer != null && customer.getUserName() != null) ? customer.getUserName() : "Unknown Customer";
    }

    public void setCustomer(Customer customer) {
        this.customer = customer;
    }

    public int getListOfBooks() {
        return books.size();
    }

    public void setListOfBooks(int listOfBooks) {
        this.listOfBooks = listOfBooks;
    }

    public Date getOrderDate() {
      
		return  new Date();
    }

    public void setOrderDate(Date orderDate) {
        this.orderDate = orderDate;
    }

    public String getShippingAddress() {
        return shippingAddress != null ? shippingAddress : "Not Provided";
    }

    public void setShippingAddress(String shippingAddress) {
        this.shippingAddress = shippingAddress;
    }

    public String getPaymentStatus() {
        return paymentStatus != null ? paymentStatus : "Not Paid";
    }

    public void setPaymentStatus(String paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    public int getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(int totalPrice) {
        this.totalPrice = totalPrice;
    }

    public List<Book> getBooks() {
        return books;
    }

    public void setBooks(List<Book> books) {
        this.books = books;
        calculateTotalPrice(); // Recalculate total price when books are set
    }

    // Override toString method for better null safety and readability
    @Override
    public String toString() {

        return "Order Details: " +
               // "\nOrder ID: " + orderId +
                "\nNumber of Books: " + books.size() +
                "\nShipping Address: " + getShippingAddress() +
                "\nOrder Date : "+getOrderDate()+
                "\nTotal Price: $" + calculateTotalPrice();
    }
}
