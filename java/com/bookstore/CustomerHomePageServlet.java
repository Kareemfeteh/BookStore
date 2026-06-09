package com.bookstore;
import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
import java.util.*;
@WebServlet("/CustomerHomePageServlet")
public class CustomerHomePageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

      protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        handleRequest(request, response);
    }

   
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
       
        handleRequest(request, response);
    }

   
    private void handleRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.getWriter().write("Request handled");

        
        Connection connection = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

      
        List<Book> books = new ArrayList<>();

        try {
            
            connection = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");

            
            String query = "SELECT * FROM Book";
            stmt = connection.prepareStatement(query);
            rs = stmt.executeQuery();



            while (rs.next()) {
                Book book = new Book(
                    rs.getString("Title"),
                    rs.getString("Author"),
                    rs.getInt("ISBN"),
                    rs.getInt("Price"),
                    rs.getString("Description"),
                    rs.getString("Genre"),
                    rs.getInt("StockQuantity"),
                    rs.getDouble("Rating"),
                    rs.getString("URL")
                );
                books.add(book); 
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            // Close resources (if open)
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
       
        request.setAttribute("books", books);

       
        request.getRequestDispatcher("HomePage.jsp").forward(request, response);
    }
}
