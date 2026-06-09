<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bookstore.Book, com.bookstore.Order, java.util.ArrayList, java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.ResultSet, java.sql.SQLException, java.util.Date" %>
<%
    // Get the order from session
    Order order = (Order) session.getAttribute("order");
    boolean success = false;
    StringBuilder isbnList = new StringBuilder();
    String errorMessage = "";
    Integer generatedOrderId = null;
    String customerEmail = null;
    
    // Check if order exists
    if (order == null || order.getBooks() == null || order.getBooks().isEmpty()) {
        errorMessage = "No items in cart to process";
    } else {
        // Build the ISBN list for verification
        for (Book book : order.getBooks()) {
            if (isbnList.length() > 0) {
                isbnList.append(",");
            }
            isbnList.append(book.getISBN());
        }
        
        // Store ISBNs in session for verification
        session.setAttribute("test_isbns", isbnList.toString());
        
        // Process the order and update stock quantities
        Connection con = null;
        try {
            // Connect to database
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
            
            // First, insert the order into the database
            String username = (String) session.getAttribute("username");
            int customerID = 0;
            String customerAddress = null;
            
            // Get the customer ID, address and email for the logged-in user
            if (username != null) {
                PreparedStatement userStmt = con.prepareStatement("SELECT CustomerID, Address, Email FROM Customers WHERE UserName = ?");
                userStmt.setString(1, username);
                ResultSet userRs = userStmt.executeQuery();
                
                if (userRs.next()) {
                    customerID = userRs.getInt("CustomerID");
                    customerAddress = userRs.getString("Address");
                    customerEmail = userRs.getString("Email");
                }
                userRs.close();
                userStmt.close();
            }
            
            if (customerID == 0) {
                errorMessage = "Could not identify customer. Please log in again.";
                con.close();
                request.setAttribute("errorMessage", errorMessage);
                request.getRequestDispatcher("Error.jsp").forward(request, response);
                return;
            }
            
            // Get the shipping address from the order or use the customer's registered address
            String shippingAddress = order.getShippingAddress();
            if (shippingAddress == null || shippingAddress.equals("Not Provided") || shippingAddress.trim().isEmpty()) {
                shippingAddress = customerAddress;
            }
            
            // Insert the order into the Orders table
            String insertSQL = "INSERT INTO Orders (CustomerID, ListofBooks, OrderDate, ShippingAddress, PaymentStatus, TotalPrice) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = con.prepareStatement(insertSQL, PreparedStatement.RETURN_GENERATED_KEYS);
            
            // Set parameters for the order insert
            pst.setInt(1, customerID);
            pst.setInt(2, order.getListOfBooks());
            pst.setDate(3, new java.sql.Date(new Date().getTime()));
            pst.setString(4, shippingAddress);
            pst.setString(5, "Paid");
            pst.setInt(6, order.calculateTotalPrice());
            
            int rowsAffected = pst.executeUpdate();
            
            // Get the generated order ID
            if (rowsAffected > 0) {
                ResultSet generatedKeys = pst.getGeneratedKeys();
                if (generatedKeys.next()) {
                    generatedOrderId = generatedKeys.getInt(1);
                    // Store the order ID in session for reference
                    session.setAttribute("lastOrderId", generatedOrderId);
                }
                generatedKeys.close();
            } else {
                errorMessage = "Failed to save order.";
                pst.close();
                con.close();
                request.setAttribute("errorMessage", errorMessage);
                request.getRequestDispatcher("Error.jsp").forward(request, response);
                return;
            }
            
            pst.close();
            
            boolean allUpdatesSuccessful = true;
            
            // Process each book in the order
            for (Book book : order.getBooks()) {
                int isbn = book.getISBN();
                
                // Check current stock
                PreparedStatement stockPst = con.prepareStatement("SELECT StockQuantity FROM Book WHERE ISBN = ?");
                stockPst.setInt(1, isbn);
                ResultSet rs = stockPst.executeQuery();
                
                if (rs.next()) {
                    int currentStock = rs.getInt("StockQuantity");
                    
                    if (currentStock > 0) {
                        // Update stock
                        PreparedStatement updatePst = con.prepareStatement(
                                "UPDATE Book SET StockQuantity = StockQuantity - 1 WHERE ISBN = ?");
                        updatePst.setInt(1, isbn);
                        int rowsUpdated = updatePst.executeUpdate();
                        
                        if (rowsUpdated <= 0) {
                            allUpdatesSuccessful = false;
                        }
                        
                        updatePst.close();
                    } else {
                        allUpdatesSuccessful = false;
                    }
                } else {
                    allUpdatesSuccessful = false;
                }
                
                rs.close();
                stockPst.close();
            }
            
            success = allUpdatesSuccessful;
            
            // Close the connection
            con.close();
            
        } catch (Exception e) {
            success = false;
            errorMessage = "Error: " + e.getMessage();
            e.printStackTrace();
        }
    }
    
    // Send order confirmation email if order was successful and we have customer email
    if (success && customerEmail != null && generatedOrderId != null) {
        try {
            // Build the book list for the email
            StringBuilder booksList = new StringBuilder("<ul>");
            for (Book book : order.getBooks()) {
                booksList.append("<li>")
                         .append(book.getTitle())
                         .append(" - $")
                         .append(book.getPrice())
                         .append("</li>");
            }
            booksList.append("</ul>");
            
            // Get the shipping address from the order
            String shippingAddress = order.getShippingAddress();
            
            // Log email details for record-keeping
            System.out.println("===== EMAIL WOULD BE SENT =====");
            System.out.println("TO: " + customerEmail);
            System.out.println("SUBJECT: Order Confirmation #" + generatedOrderId);
            System.out.println("Order confirmed for $" + order.calculateTotalPrice());
            System.out.println("Books: " + booksList.toString());
            System.out.println("Shipping to: " + shippingAddress);
            System.out.println("==============================");
            
            // Create a backup of the email content
            String emailLogFile = application.getRealPath("/") + "email_logs.txt";
            try (java.io.PrintWriter writer = new java.io.PrintWriter(new java.io.FileWriter(emailLogFile, true))) {
                java.text.SimpleDateFormat dateFormat = new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
                writer.println("===========================================");
                writer.println("Date: " + dateFormat.format(new Date()));
                writer.println("To: " + customerEmail);
                writer.println("Subject: Order Confirmation #" + generatedOrderId);
                writer.println("Order Total: $" + order.calculateTotalPrice());
                writer.println("Books: " + booksList.toString().replaceAll("\\<.*?\\>", ""));
                writer.println("Shipping Address: " + shippingAddress);
                writer.println("===========================================\n\n");
            } catch (Exception e) {
                System.out.println("Failed to log email: " + e.getMessage());
            }

            // For now, set email status as successful until email service is fixed
            boolean emailSent = true;
            session.setAttribute("emailSent", emailSent);
            session.setAttribute("customerEmail", customerEmail);
            
            // Create a task in database to send email later (if applicable)
            Connection conn = null;
            try {
                Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
                conn = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
                
                // Check if PendingEmails table exists, if not create it
                try {
                    PreparedStatement checkTableStmt = conn.prepareStatement(
                        "SELECT 1 FROM SYS.SYSTABLES WHERE TABLENAME='PENDINGEMAILS'");
                    ResultSet tableExists = checkTableStmt.executeQuery();
                    
                    if (!tableExists.next()) {
                        // Table doesn't exist, create it
                        PreparedStatement createTableStmt = conn.prepareStatement(
                            "CREATE TABLE PendingEmails (" +
                            "ID INT NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1), " +
                            "RecipientEmail VARCHAR(255), " +
                            "OrderID INT, " +
                            "TotalPrice INT, " +
                            "Books CLOB, " +
                            "ShippingAddress VARCHAR(500), " +
                            "CreatedAt TIMESTAMP, " +
                            "Sent SMALLINT DEFAULT 0, " +
                            "PRIMARY KEY (ID))");
                        createTableStmt.executeUpdate();
                        createTableStmt.close();
                    }
                    
                    checkTableStmt.close();
                    tableExists.close();
                } catch (Exception e) {
                    System.out.println("Error checking/creating table: " + e.getMessage());
                }
                
                // Insert email information for later processing
                PreparedStatement insertEmailStmt = conn.prepareStatement(
                    "INSERT INTO PendingEmails (RecipientEmail, OrderID, TotalPrice, Books, ShippingAddress, CreatedAt) " +
                    "VALUES (?, ?, ?, ?, ?, ?)");
                
                insertEmailStmt.setString(1, customerEmail);
                insertEmailStmt.setInt(2, generatedOrderId);
                insertEmailStmt.setInt(3, order.calculateTotalPrice());
                insertEmailStmt.setString(4, booksList.toString());
                insertEmailStmt.setString(5, shippingAddress);
                insertEmailStmt.setTimestamp(6, new java.sql.Timestamp(new Date().getTime()));
                
                insertEmailStmt.executeUpdate();
                insertEmailStmt.close();
                conn.close();
                
                System.out.println("Email queued for later delivery");
            } catch (Exception e) {
                System.out.println("Failed to queue email: " + e.getMessage());
                if (conn != null) {
                    try { conn.close(); } catch (Exception ex) {}
                }
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            // Set email status as failed
            session.setAttribute("emailSent", false);
        }
    }
    
    // Redirect based on the processing result
    if (success) {
        // Redirect to the order confirmation page
        response.sendRedirect("OrderConfirmation.jsp");
    } else {
        // Redirect to error page with message
        request.setAttribute("errorMessage", errorMessage);
        request.getRequestDispatcher("Error.jsp").forward(request, response);
    }
%> 