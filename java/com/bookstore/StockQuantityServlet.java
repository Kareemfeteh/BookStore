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
@WebServlet("/StockQuantityServlet")
public class StockQuantityServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html; charset=UTF-8");

        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession();

        Order order = (Order) session.getAttribute("order");

        // Debug: print the list of books and their ISBN
        for (Book book : order.getBooks()) {
            int ISBN = book.getISBN();  // Get ISBN from the book object
            
            out.println("<p>Processing Book with ISBN: " + ISBN + "</p>"); // Debugging line
            
            Connection con;

            try {
                // Load the Derby driver and connect to the database
                Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
                con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");

                // Fetch current stock quantity for the book
                PreparedStatement pst = con.prepareStatement("SELECT StockQuantity FROM Book WHERE ISBN = ?");
                pst.setInt(1, ISBN);
                ResultSet rs = pst.executeQuery();

                if (rs.next()) {
                    int currentStockQuantity = rs.getInt("StockQuantity");

                    if (currentStockQuantity > 0) {
                        // Decrement the stock quantity by 1
                        PreparedStatement updatePst = con.prepareStatement("UPDATE Book SET StockQuantity = StockQuantity - 1 WHERE ISBN = ?");
                        updatePst.setInt(1, ISBN);
                        int rowsUpdated = updatePst.executeUpdate();
                    
                        if (rowsUpdated > 0) {
                            out.println("<h3>Stock updated successfully. 1 unit of the book has been added to your cart.</h3>");
                        } else {
                            out.println("<h3>Failed to update stock.</h3>");
                        }
                    } else {
                        out.println("<h3>No stock available for this book with ISBN: " + ISBN + "</h3>");
                    }
                } else {
                    out.println("<h3>Book not found with ISBN: " + ISBN + "</h3>");
                }

                pst.close();
                rs.close();
                con.close();
            } catch (ClassNotFoundException e) {
                out.println("<h3>Error: Database driver not found.</h3>");
                e.printStackTrace();
            } catch (SQLException e) {
                out.println("<h3>Error: Database error.</h3>");
                e.printStackTrace();
            }
        }
    }
}
