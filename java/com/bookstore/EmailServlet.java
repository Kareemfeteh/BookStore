package com.bookstore;

import java.io.IOException;
import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/EmailServlet")
public class EmailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Gmail SMTP configuration
    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final String SMTP_PORT = "587";
    
    // Gmail credentials 
    private static final String SENDER_EMAIL = "kareemfeteh@gmail.com";
    private static final String SENDER_PASSWORD = "radsaaxgprhyyikz"; // App password (without spaces)
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get parameters from the request
        String recipientEmail = request.getParameter("email");
        String orderId = request.getParameter("orderId");
        String totalPrice = request.getParameter("totalPrice");
        String books = request.getParameter("books");
        String shippingAddress = request.getParameter("address");
        
        // Check if all required parameters are present
        if (recipientEmail == null || orderId == null || totalPrice == null) {
            response.getWriter().println("Missing required parameters");
            return;
        }
        
        boolean success = false;
        
        try {
            // Set properties for the mail session
            Properties props = new Properties();
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            props.put("mail.smtp.host", SMTP_HOST);
            props.put("mail.smtp.port", SMTP_PORT);
            
            // Create a new session with an authenticator
            Session session = Session.getInstance(props, new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(SENDER_EMAIL, SENDER_PASSWORD);
                }
            });
            
            // For debugging
            session.setDebug(true);
            
            // Create a new message
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(SENDER_EMAIL));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
            message.setSubject("Bookstore - Order Confirmation #" + orderId);
            
            // Build HTML email content
            String emailContent = buildOrderConfirmationEmail(
                    Integer.parseInt(orderId), 
                    Integer.parseInt(totalPrice), 
                    books, 
                    shippingAddress);
            
            message.setContent(emailContent, "text/html; charset=utf-8");
            
            // Send the message
            Transport.send(message);
            
            System.out.println("Email sent successfully to: " + recipientEmail);
            success = true;
            
        } catch (Exception e) {
            System.out.println("Failed to send email: " + e.getMessage());
            e.printStackTrace();
        }
        
        // Send back the result
        response.setContentType("text/plain");
        response.getWriter().write(success ? "success" : "failure");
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