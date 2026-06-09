package com.bookstore;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.text.SimpleDateFormat;

@WebServlet("/EmailPdfServlet")
public class EmailPdfServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String emailId = request.getParameter("id");
        if (emailId == null || emailId.isEmpty()) {
            response.sendRedirect("admin/email-admin.jsp");
            return;
        }
        
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            // Connect to the database
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            conn = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
            
            // Get the email details
            stmt = conn.prepareStatement("SELECT * FROM PendingEmails WHERE ID = ?");
            stmt.setInt(1, Integer.parseInt(emailId));
            rs = stmt.executeQuery();
            
            if (rs.next()) {
                String recipientEmail = rs.getString("RecipientEmail");
                int orderId = rs.getInt("OrderID");
                int totalPrice = rs.getInt("TotalPrice");
                String books = rs.getString("Books");
                String shippingAddress = rs.getString("ShippingAddress");
                java.sql.Timestamp createdAt = rs.getTimestamp("CreatedAt");
                
                // Generate HTML content instead of PDF
                String emailContent = buildOrderConfirmationEmail(
                        orderId, totalPrice, books, shippingAddress);
                
                // Set response properties
                response.setContentType("text/html");
                response.setCharacterEncoding("UTF-8");
                
                // Write to response
                response.getWriter().write(emailContent);
                
            } else {
                response.sendRedirect("admin/email-admin.jsp");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/email-admin.jsp");
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
    
    /**
     * Builds the HTML content for the order confirmation email
     */
    private String buildOrderConfirmationEmail(int orderId, int totalPrice, 
                                              String books, String shippingAddress) {
        StringBuilder html = new StringBuilder();
        
        html.append("<!DOCTYPE html>")
            .append("<html>")
            .append("<head>")
            .append("<meta charset='UTF-8'>")
            .append("<title>Order Confirmation #").append(orderId).append("</title>")
            .append("<style>")
            .append("body { font-family: Arial, sans-serif; line-height: 1.6; color: #333; max-width: 800px; margin: 0 auto; padding: 20px; }")
            .append(".container { max-width: 600px; margin: 0 auto; padding: 20px; }")
            .append(".header { text-align: center; margin-bottom: 20px; }")
            .append(".print-button { text-align: center; margin: 20px 0; }")
            .append(".print-button button { padding: 10px 20px; font-size: 16px; cursor: pointer; background-color: #4F46E5; color: white; border: none; border-radius: 5px; }")
            .append(".logo { font-size: 24px; font-weight: bold; color: #4F46E5; }")
            .append(".order-details { background-color: #f9f9f9; padding: 15px; border-radius: 5px; margin-bottom: 20px; }")
            .append(".order-id { font-weight: bold; color: #4F46E5; }")
            .append(".shipping { margin-top: 20px; border-top: 1px solid #eee; padding-top: 20px; }")
            .append(".footer { margin-top: 30px; font-size: 12px; color: #666; text-align: center; }")
            .append("@media print { .print-button { display: none; } }")
            .append("</style>")
            .append("</head>")
            .append("<body>")
            .append("<div class='print-button'><button onclick='window.print()'>Print this page</button></div>")
            .append("<div class='container'>")
            .append("<div class='header'>")
            .append("<div class='logo'>Bookstore</div>")
            .append("<p>Thank you for your order!</p>")
            .append("</div>")
            .append("<p>Dear Customer,</p>")
            .append("<p>Your order has been successfully processed. Here are your order details:</p>")
            .append("<div class='order-details'>")
            .append("<p><strong>Order Number:</strong> <span class='order-id'>").append(orderId).append("</span></p>")
            .append("<p><strong>Total Amount:</strong> $").append(totalPrice).append("</p>")
            .append("<p><strong>Items Ordered:</strong></p>")
            .append("<p>").append(books).append("</p>")
            .append("</div>")
            .append("<div class='shipping'>")
            .append("<p><strong>Shipping Address:</strong></p>")
            .append("<p>").append(shippingAddress).append("</p>")
            .append("</div>")
            .append("<p>Your order will be processed and shipped soon. You will receive another email with tracking information once your order ships.</p>")
            .append("<p>If you have any questions about your order, please contact our customer service at support@bookstore.com.</p>")
            .append("<p>Thank you for shopping with us!</p>")
            .append("<div class='footer'>")
            .append("<p>&copy; 2025 Bookstore. All rights reserved.</p>")
            .append("</div>")
            .append("</div>")
            .append("</body>")
            .append("</html>");
        
        return html.toString();
    }
} 