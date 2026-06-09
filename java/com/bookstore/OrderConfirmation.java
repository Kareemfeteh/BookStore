package com.bookstore;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class OrderConfirmation
 */
@WebServlet("/OrderConfirmation")
public class OrderConfirmation extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public OrderConfirmation() {
        super();
    }

    /**
     * Handle POST request for order confirmation.
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect to doPost method to handle the logic
        doPost(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Log the start of the POST request
        response.getWriter().println("Order Confirmation POST request received");

        // Retrieve the session and order details
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        Order order = (Order) session.getAttribute("order");

        // Log session attributes for debugging
        response.getWriter().println("Username in session: " + username);
        response.getWriter().println("Order in session: " + order);
        
        if (order != null && order.getBooks() != null) {
            response.getWriter().println("Number of books in order: " + order.getBooks().size());
            for (Book book : order.getBooks()) {
                response.getWriter().println("Book in order: " + book.getTitle() + ", ISBN: " + book.getISBN());
            }
        } else {
            response.getWriter().println("Order or books list is null");
        }

        // Check if the session contains both the username and order
        if (username == null || order == null) {
            response.getWriter().println("Session expired or order details not found.");
            return; // Stop further processing if session or order is invalid
        }

        // Initialize database connection
        Connection con = null;
        int customerID = 0;

        try {
            // Load the JDBC driver and establish connection
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
            response.getWriter().println("Connected to the database");

            // Retrieve customer ID from the database using the username
            String sql = "SELECT CustomerID FROM Customers WHERE UserName = ?";
            response.getWriter().println("Executing query for username: " + username);
            PreparedStatement pstmt = con.prepareStatement(sql);
            pstmt.setString(1, username); // Set the username parameter

            ResultSet rs = pstmt.executeQuery();
            
            // If customer found, retrieve their ID
            if (rs.next()) {
                customerID = rs.getInt("CustomerID");
                response.getWriter().println("CustomerID found: " + customerID);
            } else {
                response.getWriter().println("Customer not found for username: " + username);
                return;
            }

            // Insert the order details into the Orders table
            Date date = new Date();
            String insertSQL = "INSERT INTO Orders (CustomerID, ListofBooks, OrderDate, ShippingAddress, PaymentStatus, TotalPrice) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = con.prepareStatement(insertSQL);

            // Set parameters for the order insert
            pst.setInt(1, customerID);
            pst.setInt(2, order.getListOfBooks());
            pst.setDate(3, new java.sql.Date(date.getTime())); // Correct date conversion
            pst.setString(4, order.getShippingAddress());
            pst.setString(5, "Paid");
            pst.setInt(6, order.calculateTotalPrice());

            // Log SQL statement before execution
            response.getWriter().println("Executing insert query for the order");

            // Execute the insert and check if the order was successfully added
            int rowsAffected = pst.executeUpdate();
            if (rowsAffected > 0) {
                response.getWriter().println("Order inserted successfully. Now updating stock quantities.");
                
                // Update stock quantities for all books in the order
                boolean stocksUpdated = updateStockQuantities(order, con, response);
                response.getWriter().println("Stock quantities update result: " + stocksUpdated);
                
                // Clear the shopping cart after successful order
                session.removeAttribute("order");
                response.getWriter().println("Shopping cart cleared successfully.");
                
                // Forward to Order Confirmation page if successful
                response.getWriter().println("Order successfully placed. Forwarding to order confirmation page.");
                RequestDispatcher rd = request.getRequestDispatcher("OrderConfirmation.jsp");
                rd.forward(request, response);
            } else {
                response.getWriter().println("Order not added to the database.");
            }

        } catch (SQLException | ClassNotFoundException e) {
            // Log and handle errors
            response.getWriter().println("Error occurred while processing the order: " + e.getMessage());
            e.printStackTrace(response.getWriter());  // This will print the full stack trace to the response output
        } finally {
            // Close the connection to the database
            try {
                if (con != null) {
                    con.close();
                }
            } catch (SQLException e) {
                e.printStackTrace(response.getWriter());  // Print SQL closing error to response
            }
        }
    }
    
    // Helper method to update stock quantities for all books in the order
    private boolean updateStockQuantities(Order order, Connection con, HttpServletResponse response) throws SQLException, IOException {
        if (order == null) {
            response.getWriter().println("Order is null, cannot update stock quantities.");
            return false;
        }
        
        if (order.getBooks() == null) {
            response.getWriter().println("Books list is null, cannot update stock quantities.");
            return false;
        }
        
        if (order.getBooks().isEmpty()) {
            response.getWriter().println("Books list is empty, no stock quantities to update.");
            return false;
        }
        
        response.getWriter().println("Starting to update stock quantities for " + order.getBooks().size() + " books.");
        boolean allUpdatesSuccessful = true;
        
        for (Book book : order.getBooks()) {
            if (book == null) {
                response.getWriter().println("Encountered a null book in the order, skipping.");
                continue;
            }
            
            int ISBN = book.getISBN();
            response.getWriter().println("Processing book: " + book.getTitle() + " with ISBN: " + ISBN);
            
            // Fetch current stock quantity for the book
            PreparedStatement pst = con.prepareStatement("SELECT StockQuantity FROM Book WHERE ISBN = ?");
            pst.setInt(1, ISBN);
            response.getWriter().println("Executing query to get current stock quantity for ISBN: " + ISBN);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                int currentStockQuantity = rs.getInt("StockQuantity");
                response.getWriter().println("Current stock quantity for ISBN " + ISBN + " is: " + currentStockQuantity);

                if (currentStockQuantity > 0) {
                    // Decrement the stock quantity by 1
                    PreparedStatement updatePst = con.prepareStatement("UPDATE Book SET StockQuantity = StockQuantity - 1 WHERE ISBN = ?");
                    updatePst.setInt(1, ISBN);
                    response.getWriter().println("Executing update query to decrease stock quantity for ISBN: " + ISBN);
                    int rowsUpdated = updatePst.executeUpdate();
                    
                    if (rowsUpdated > 0) {
                        response.getWriter().println("Successfully updated stock quantity for ISBN: " + ISBN);
                    } else {
                        response.getWriter().println("Failed to update stock quantity for ISBN: " + ISBN);
                        allUpdatesSuccessful = false;
                    }
                    
                    updatePst.close();
                } else {
                    response.getWriter().println("No stock available for book with ISBN: " + ISBN);
                    allUpdatesSuccessful = false;
                }
            } else {
                response.getWriter().println("Book not found with ISBN: " + ISBN);
                allUpdatesSuccessful = false;
            }
            
            rs.close();
            pst.close();
        }
        
        response.getWriter().println("Stock quantity update process completed. All successful: " + allUpdatesSuccessful);
        return allUpdatesSuccessful;
    }
}
