package com.bookstore;

import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;
import java.io.FileWriter;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;

public class EmailUtil {
    
    // Outlook/Hotmail SMTP server configuration
    private static final String SMTP_HOST = "smtp-mail.outlook.com";
    private static final String SMTP_PORT = "587";
    
    // Hotmail credentials
    private static final String SENDER_EMAIL = "bookstroreapaproject@hotmail.com";
    private static final String SENDER_PASSWORD = "Project@2025";
    
    // File to log emails (as backup in case sending fails)
    private static final String EMAIL_LOG_FILE = "email_log.txt";
    
    /**
     * Sends an order confirmation email to the customer
     * 
     * @param recipientEmail Customer's email address
     * @param orderId Order ID
     * @param totalPrice Total price of the order
     * @param books List of books in the order as a formatted string
     * @param shippingAddress Shipping address
     * @return true if email was sent successfully, false otherwise
     */
    public static boolean sendOrderConfirmationEmail(String recipientEmail, int orderId, 
                                                  int totalPrice, String books, 
                                                  String shippingAddress) {
        try {
            // Create the email content
            String emailContent = buildOrderConfirmationEmail(orderId, totalPrice, books, shippingAddress);
            
            // First log the email as backup
            logEmail(recipientEmail, "Order Confirmation #" + orderId, emailContent);
            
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
            
            // Create a new message
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(SENDER_EMAIL));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
            message.setSubject("Bookstore - Order Confirmation #" + orderId);
            
            message.setContent(emailContent, "text/html; charset=utf-8");
            
            // Send the message
            Transport.send(message);
            
            System.out.println("Email sent successfully to: " + recipientEmail);
            return true;
        } catch (Exception e) {
            System.out.println("Failed to send email: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Logs the email to a file as backup
     */
    private static void logEmail(String to, String subject, String content) throws IOException {
        try (PrintWriter writer = new PrintWriter(new FileWriter(EMAIL_LOG_FILE, true))) {
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            writer.println("===========================================");
            writer.println("Date: " + dateFormat.format(new Date()));
            writer.println("To: " + to);
            writer.println("Subject: " + subject);
            writer.println("===========================================");
            writer.println(content.replaceAll("\\<.*?\\>", ""));  // Remove HTML tags for readability
            writer.println("\n\n");
        }
    }
    
    /**
     * Builds the HTML content for the order confirmation email
     */
    private static String buildOrderConfirmationEmail(int orderId, int totalPrice, 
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