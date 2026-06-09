package com.bookstore;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Test servlet to diagnose and fix the order confirmation process
 */
@WebServlet("/TestOrderConfirmation")
public class TestOrderConfirmationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        out.println("<html><head><title>Order Confirmation Test</title></head><body>");
        out.println("<h1>Testing Order Confirmation Process</h1>");
        
        // Create a test order with books
        HttpSession session = request.getSession();
        
        // Create a new order
        Order order = new Order();
        
        try {
            // Connect to database to get some books
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            Connection con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
            
            // Get 2 sample books from the database
            PreparedStatement pst = con.prepareStatement("SELECT * FROM Book WHERE StockQuantity > 0 FETCH FIRST 2 ROWS ONLY");
            ResultSet rs = pst.executeQuery();
            
            List<Book> books = new ArrayList<>();
            while (rs.next()) {
                int isbn = rs.getInt("ISBN");
                String title = rs.getString("Title");
                String author = rs.getString("Author");
                String description = rs.getString("Description");
                int price = rs.getInt("Price");
                int stockQuantity = rs.getInt("StockQuantity");
                String category = rs.getString("Category");
                String url = rs.getString("URL");
                
                Book book = new Book(isbn, title, author, description, price, stockQuantity, category, url);
                books.add(book);
                out.println("<p>Added book to test order: " + title + " (ISBN: " + isbn + ")</p>");
            }
            
            // Add books to the order
            for (Book book : books) {
                order.addBookToOrder(book);
            }
            
            rs.close();
            pst.close();
            con.close();
            
        } catch (ClassNotFoundException | SQLException e) {
            out.println("<p>Error creating test order: " + e.getMessage() + "</p>");
            e.printStackTrace(out);
        }
        
        // Set shipping address and store in session
        order.setShippingAddress("123 Test Street, Test City");
        session.setAttribute("username", "testuser");
        session.setAttribute("order", order);
        
        out.println("<p>Test order created with " + order.getBooks().size() + " books</p>");
        out.println("<p>Total price: $" + order.calculateTotalPrice() + "</p>");
        
        // Display information about what will be tested
        out.println("<h3>The following will be tested:</h3>");
        out.println("<ol>");
        out.println("<li>Updating stock quantities in the database</li>");
        out.println("<li>Clearing the cart (removing order from session)</li>");
        out.println("<li>Recording the order in the database</li>");
        out.println("</ol>");
        
        // Form to test the order confirmation process
        out.println("<form action='OrderConfirmation' method='post'>");
        out.println("<button type='submit' style='padding: 10px; background-color: green; color: white;'>Test Order Confirmation Process</button>");
        out.println("</form>");
        
        out.println("</body></html>");
    }
} 