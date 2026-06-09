package com.bookstore;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AdminDisplayOrderServlet")
public class AdminDisplayOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get the order ID from the request parameters
        String orderIdParam = request.getParameter("orderId");
        
        if (orderIdParam == null || orderIdParam.isEmpty()) {
            // If no order ID is provided, redirect to the admin orders page
            response.sendRedirect("AdminOrders.jsp");
            return;
        }
        
        try {
            int orderId = Integer.parseInt(orderIdParam);
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            
            try {
                Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
                conn = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
                
                // Query to get order details
                String sql = "SELECT * FROM Orders WHERE OrderID = ?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, orderId);
                
                rs = pstmt.executeQuery();
                
                if (rs.next()) {
                    // Order found, set attributes for the JSP
                    request.setAttribute("orderID", orderId);
                    
                    try {
                        request.setAttribute("custID", rs.getInt("CustomerID"));
                    } catch (Exception e) {
                        request.setAttribute("custID", 0);
                    }
                    
                    try {
                        request.setAttribute("noOfBooks", rs.getInt("ListofBooks"));
                    } catch (Exception e) {
                        // If column doesn't exist or is null, set a default value
                        request.setAttribute("noOfBooks", 1);
                    }
                    
                    try {
                        request.setAttribute("orderDate", rs.getDate("OrderDate"));
                    } catch (Exception e) {
                        request.setAttribute("orderDate", new java.sql.Date(System.currentTimeMillis()));
                    }
                    
                    try {
                        request.setAttribute("address", rs.getString("ShippingAddress"));
                    } catch (Exception e) {
                        request.setAttribute("address", "Address not available");
                    }
                    
                    try {
                        request.setAttribute("paymentStatus", rs.getString("PaymentStatus"));
                    } catch (Exception e) {
                        request.setAttribute("paymentStatus", "Unknown");
                    }
                    
                    try {
                        request.setAttribute("price", rs.getInt("TotalPrice"));
                    } catch (Exception e) {
                        request.setAttribute("price", 0);
                    }
                } else {
                    // Order not found
                    request.setAttribute("errorMessage", "Order #" + orderId + " not found");
                }
                
                // Forward to the admin display order JSP
                RequestDispatcher dispatcher = request.getRequestDispatcher("AdminDisplayOrder.jsp");
                dispatcher.forward(request, response);
                
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("errorMessage", "Error: " + e.getMessage());
                RequestDispatcher dispatcher = request.getRequestDispatcher("AdminDisplayOrder.jsp");
                dispatcher.forward(request, response);
            } finally {
                // Close database resources
                try {
                    if (rs != null) rs.close();
                    if (pstmt != null) pstmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            
        } catch (NumberFormatException e) {
            // Invalid order ID format
            response.sendRedirect("AdminOrders.jsp");
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
} 