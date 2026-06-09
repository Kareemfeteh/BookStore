package com.bookstore;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import javax.mail.*;
import javax.mail.internet.*;

/**
 * Servlet to process pending emails
 * Visit http://localhost:8080/YourAppName/EmailProcessor to trigger manual email sending
 */
@WebServlet("/EmailProcessor")
public class EmailProcessor extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        java.io.PrintWriter out = response.getWriter();
        out.println("<html><head><title>Email Processor</title></head><body>");
        out.println("<h1>Email Processing Report</h1>");
        
        Connection conn = null;
        try {
            // Load Derby driver and connect to database
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            conn = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
            
            // Get all pending emails
            PreparedStatement pst = conn.prepareStatement(
                "SELECT * FROM PendingEmails WHERE Sent = 0 ORDER BY CreatedAt");
            ResultSet rs = pst.executeQuery();
            
            int processedCount = 0;
            int successCount = 0;
            
            while (rs.next()) {
                int id = rs.getInt("ID");
                String email = rs.getString("RecipientEmail");
                int orderId = rs.getInt("OrderID");
                int totalPrice = rs.getInt("TotalPrice");
                String books = rs.getString("Books");
                String address = rs.getString("ShippingAddress");
                
                processedCount++;
                out.println("<p>Processing email #" + id + " to " + email + " for order #" + orderId + "...</p>");
                
                boolean success = false;
                try {
                    // Gmail SMTP configuration
                    final String SMTP_HOST = "smtp.gmail.com";
                    final String SMTP_PORT = "587";
                    final String SENDER_EMAIL = "kareemfeteh@gmail.com";
                    final String SENDER_PASSWORD = "radsaaxgprhyyikz"; // App password (without spaces)
                    
                    // Set up mail properties
                    java.util.Properties props = new java.util.Properties();
                    props.put("mail.smtp.auth", "true");
                    props.put("mail.smtp.starttls.enable", "true");
                    props.put("mail.smtp.host", SMTP_HOST);
                    props.put("mail.smtp.port", SMTP_PORT);
                    
                    // Create session with authenticator
                    Session session = Session.getInstance(props, new Authenticator() {
                        @Override
                        protected PasswordAuthentication getPasswordAuthentication() {
                            return new PasswordAuthentication(SENDER_EMAIL, SENDER_PASSWORD);
                        }
                    });
                    
                    // For debugging
                    session.setDebug(true);
                    
                    // Create and send message
                    Message message = new MimeMessage(session);
                    message.setFrom(new InternetAddress(SENDER_EMAIL));
                    message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(email));
                    message.setSubject("Bookstore - Order Confirmation #" + orderId);
                    
                    // Build HTML email content
                    String emailContent = buildOrderConfirmationEmail(
                            orderId, totalPrice, books, address);
                    
                    message.setContent(emailContent, "text/html; charset=utf-8");
                    Transport.send(message);
                    
                    System.out.println("Email sent successfully to: " + email);
                    success = true;
                    successCount++;
                    
                } catch (Exception e) {
                    out.println("<p style='color:red'>Failed to send email #" + id + ": " + e.getMessage() + "</p>");
                    e.printStackTrace();
                }
                
                // Update the record status regardless of outcome to prevent endless retries
                PreparedStatement updateStmt = conn.prepareStatement(
                    "UPDATE PendingEmails SET Sent = ? WHERE ID = ?");
                updateStmt.setInt(1, success ? 1 : 2); // 1 = sent, 2 = failed
                updateStmt.setInt(2, id);
                updateStmt.executeUpdate();
                updateStmt.close();
            }
            
            rs.close();
            pst.close();
            
            out.println("<hr><h2>Summary</h2>");
            out.println("<p>Processed " + processedCount + " pending emails</p>");
            out.println("<p>Successfully processed: " + successCount + "</p>");
            out.println("<p>Failed: " + (processedCount - successCount) + "</p>");
            
        } catch (Exception e) {
            out.println("<p style='color:red'>Error processing emails: " + e.getMessage() + "</p>");
            e.printStackTrace();
        } finally {
            if (conn != null) {
                try { conn.close(); } catch (Exception e) { /* ignore */ }
            }
        }
        
        out.println("<p><a href='" + request.getContextPath() + "/'>Return to Home</a></p>");
        out.println("</body></html>");
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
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
            .append("<style>")
            .append("body { font-family: Arial, sans-serif; line-height: 1.6; color: #333; }")
            .append(".container { max-width: 600px; margin: 0 auto; padding: 20px; }")
            .append(".header { text-align: center; margin-bottom: 20px; }")
            .append(".logo { font-size: 24px; font-weight: bold; color: #4F46E5; }")
            .append(".order-details { background-color: #f9f9f9; padding: 15px; border-radius: 5px; margin-bottom: 20px; }")
            .append(".order-id { font-weight: bold; color: #4F46E5; }")
            .append(".shipping { margin-top: 20px; border-top: 1px solid #eee; padding-top: 20px; }")
            .append(".footer { margin-top: 30px; font-size: 12px; color: #666; text-align: center; }")
            .append("</style>")
            .append("</head>")
            .append("<body>")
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