package com.bookstore;

import java.io.IOException;
import java.io.PrintWriter;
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
import javax.servlet.http.HttpSession;

/**
 * Simplified order processing servlet
 */
@WebServlet("/ProcessOrderServlet")
public class ProcessOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        HttpSession session = request.getSession();
        Order order = (Order) session.getAttribute("order");
        
        // Check if order exists
        if (order == null || order.getBooks() == null || order.getBooks().isEmpty()) {
            out.println("<p>No items in cart to process</p>");
            out.println("<a href='CustomerHomePageServlet'>Return to Home</a>");
            return;
        }
        
        boolean success = updateStockQuantities(order, out);
        
        if (success) {
            // Record the ISBNs for verification
            StringBuilder isbnList = new StringBuilder();
            for (Book book : order.getBooks()) {
                if (isbnList.length() > 0) {
                    isbnList.append(",");
                }
                isbnList.append(book.getISBN());
            }
            session.setAttribute("test_isbns", isbnList.toString());
            
            // Forward to order confirmation page
            RequestDispatcher rd = request.getRequestDispatcher("OrderConfirmation.jsp");
            rd.forward(request, response);
        } else {
            out.println("<p>Error processing order. <a href='ShoppingCart.jsp'>Return to cart</a></p>");
        }
    }
    
    private boolean updateStockQuantities(Order order, PrintWriter out) {
        Connection con = null;
        boolean allSuccessful = true;
        
        try {
            // Connect to database
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
            
            // Process each book in the order
            for (Book book : order.getBooks()) {
                int isbn = book.getISBN();
                out.println("<p>Processing book: " + book.getTitle() + " (ISBN: " + isbn + ")</p>");
                
                // Check current stock
                PreparedStatement pst = con.prepareStatement("SELECT StockQuantity FROM Book WHERE ISBN = ?");
                pst.setInt(1, isbn);
                ResultSet rs = pst.executeQuery();
                
                if (rs.next()) {
                    int currentStock = rs.getInt("StockQuantity");
                    
                    if (currentStock > 0) {
                        // Update stock
                        PreparedStatement updatePst = con.prepareStatement(
                                "UPDATE Book SET StockQuantity = StockQuantity - 1 WHERE ISBN = ?");
                        updatePst.setInt(1, isbn);
                        int rowsUpdated = updatePst.executeUpdate();
                        
                        if (rowsUpdated > 0) {
                            out.println("<p>Updated stock for " + book.getTitle() + "</p>");
                        } else {
                            out.println("<p>Failed to update stock for " + book.getTitle() + "</p>");
                            allSuccessful = false;
                        }
                        
                        updatePst.close();
                    } else {
                        out.println("<p>Out of stock: " + book.getTitle() + "</p>");
                        allSuccessful = false;
                    }
                } else {
                    out.println("<p>Book not found: " + book.getTitle() + "</p>");
                    allSuccessful = false;
                }
                
                rs.close();
                pst.close();
            }
            
            con.close();
        } catch (Exception e) {
            out.println("<p>Error: " + e.getMessage() + "</p>");
            e.printStackTrace(out);
            allSuccessful = false;
        }
        
        return allSuccessful;
    }
} 