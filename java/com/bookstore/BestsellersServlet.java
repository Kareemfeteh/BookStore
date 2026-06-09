package com.bookstore;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet("/BestsellersServlet")
public class BestsellersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger LOGGER = Logger.getLogger(BestsellersServlet.class.getName());
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Book> bestsellers = new ArrayList<>();
        Connection connection = null;
        
        try {
            // Get database connection
            connection = DatabaseConnection.getConnection();
            
            // Query to get top 5 bestselling books based on order quantity
            String query = "SELECT b.ISBN, b.Title, b.Author, b.Price, b.URL, " +
                          "SUM(o.Quantity) as TotalSold " +
                          "FROM Book b " +
                          "JOIN OrderDetails o ON b.ISBN = o.ISBN " +
                          "GROUP BY b.ISBN, b.Title, b.Author, b.Price, b.URL " +
                          "ORDER BY TotalSold DESC " +
                          "FETCH FIRST 5 ROWS ONLY";
            
            try (PreparedStatement statement = connection.prepareStatement(query);
                 ResultSet resultSet = statement.executeQuery()) {
                
                while (resultSet.next()) {
                    String isbn = resultSet.getString("ISBN");
                    String title = resultSet.getString("Title");
                    String author = resultSet.getString("Author");
                    double price = resultSet.getDouble("Price");
                    String url = resultSet.getString("URL");
                    
                    Book book = new Book();
                    book.setISBN(isbn);
                    book.setTitle(title);
                    book.setAuthor(author);
                    book.setPrice(price);
                    book.setURL(url);
                    
                    bestsellers.add(book);
                }
            }
            
            // If no bestsellers found, get top 5 books by default
            if (bestsellers.isEmpty()) {
                String defaultQuery = "SELECT ISBN, Title, Author, Price, URL FROM Book FETCH FIRST 5 ROWS ONLY";
                
                try (PreparedStatement statement = connection.prepareStatement(defaultQuery);
                     ResultSet resultSet = statement.executeQuery()) {
                    
                    while (resultSet.next()) {
                        String isbn = resultSet.getString("ISBN");
                        String title = resultSet.getString("Title");
                        String author = resultSet.getString("Author");
                        double price = resultSet.getDouble("Price");
                        String url = resultSet.getString("URL");
                        
                        Book book = new Book();
                        book.setISBN(isbn);
                        book.setTitle(title);
                        book.setAuthor(author);
                        book.setPrice(price);
                        book.setURL(url);
                        
                        bestsellers.add(book);
                    }
                }
            }
            
            // Set bestsellers as request attribute
            request.setAttribute("bestsellers", bestsellers);
            
            // Forward to Bestsellers JSP
            request.getRequestDispatcher("Bestsellers.jsp").forward(request, response);
            
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Database error occurred", e);
            response.sendRedirect("Error.jsp");
        } finally {
            if (connection != null) {
                try {
                    connection.close();
                } catch (SQLException e) {
                    LOGGER.log(Level.WARNING, "Error closing database connection", e);
                }
            }
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
} 