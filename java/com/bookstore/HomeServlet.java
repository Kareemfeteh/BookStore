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

@WebServlet("/HomeServlet")
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger LOGGER = Logger.getLogger(HomeServlet.class.getName());
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Book> books = new ArrayList<>();
        Connection connection = null;
        
        try {
            // Get database connection using DB2 class
            connection = new DB2().con;
            
            if (connection == null) {
                LOGGER.log(Level.SEVERE, "Failed to establish database connection");
                response.sendRedirect("Error.jsp");
                return;
            }
            
            // Query to get featured books for home page
            String query = "SELECT ISBN, Title, Author, Price, Description, Genre, StockQuantity, Rating, URL FROM Book";
            
            try (PreparedStatement statement = connection.prepareStatement(query);
                 ResultSet resultSet = statement.executeQuery()) {
                
                while (resultSet.next()) {
                    int isbn = resultSet.getInt("ISBN");
                    String title = resultSet.getString("Title");
                    String author = resultSet.getString("Author");
                    int price = resultSet.getInt("Price");
                    String description = resultSet.getString("Description");
                    String genre = resultSet.getString("Genre");
                    int stockQuantity = resultSet.getInt("StockQuantity");
                    double rating = resultSet.getDouble("Rating");
                    String url = resultSet.getString("URL");
                    
                    Book book = new Book();
                    book.setISBN(isbn);
                    book.setTitle(title);
                    book.setAuthor(author);
                    book.setPrice(price);
                    book.setDescription(description);
                    book.setGenre(genre);
                    book.setStockQuantity(stockQuantity);
                    book.setRating(rating);
                    book.setURL(url);
                    
                    books.add(book);
                }
            }
            
            // Set books as request attribute
            request.setAttribute("books", books);
            
            // Forward to HomePage JSP
            request.getRequestDispatcher("HomePage.jsp").forward(request, response);
            
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Database error occurred", e);
            response.sendRedirect("Error.jsp");
        } finally {
            // Don't close the connection here as DB2 class handles it
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
} 