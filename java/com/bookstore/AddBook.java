package com.bookstore;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddBook")
public class AddBook extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AddBook() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");

        // Step 1: Retrieve parameters from the request
        String title = request.getParameter("Title");
        String author = request.getParameter("Author");
        String isbnRaw = request.getParameter("ISBN_input");
        String priceRaw = request.getParameter("price_input");
        String genre = request.getParameter("Genre");
        String description = request.getParameter("Description");
        String ratingRaw = request.getParameter("rating_input");
        String stockRaw = request.getParameter("stockQuantity_input");
        String URL = request.getParameter("URL");

        // Step 2: Validate inputs
        if (title == null || author == null || isbnRaw == null || priceRaw == null || genre == null
                || description == null || ratingRaw == null || stockRaw == null || URL == null) {
            response.getWriter().println("Missing parameters in the request.");
            return;
        }
        PrintWriter out = response.getWriter();
        out.print("testing");

        // Parse numeric values
        try {
            int price = Integer.parseInt(priceRaw);
            double rating = Double.parseDouble(ratingRaw);
            int stockQuantity = Integer.parseInt(stockRaw);
            int isbn = Integer.parseInt(isbnRaw);

            // Step 3: Load the Derby driver (ensure it's available)
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            out.print("loaded");
            // Step 4: Connect to the Derby database
            Connection con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
            out.print("Connected");
         
            // Step 5: Prepare SQL query to insert the book into the database
            String sql = "INSERT INTO Book (title, author, isbn, price, genre, description, rating, stockQuantity, URL) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?,?)";

            PreparedStatement pstmt = con.prepareStatement(sql);
            pstmt.setString(1, title);
            pstmt.setString(2, author);
            pstmt.setLong(3, isbn);
            pstmt.setDouble(4, price);
            pstmt.setString(5, genre);
            pstmt.setString(6, description);
            pstmt.setDouble(7, rating);
            pstmt.setInt(8, stockQuantity);
            pstmt.setString(9, URL);
            // Step 6: Execute the query
            int rowsAffected = pstmt.executeUpdate();
            if (rowsAffected > 0) {

                // Forward the request to HomePageAdmin.jsp
                RequestDispatcher rd = request.getRequestDispatcher("HomePageAdmin.jsp");
                rd.forward(request, response);
            } else {
                response.getWriter().println("Failed to add the book.");
            }

            // Step 7: Close resources
            pstmt.close();
            con.close();

        } catch (ClassNotFoundException e) {
            response.getWriter().println("Database driver not found: " + e.getMessage());
            e.printStackTrace();
        } catch (SQLException e) {
            response.getWriter().println("Database connection or SQL query failed: " + e.getMessage());
            e.printStackTrace();
        } catch (NumberFormatException e) {
            response.getWriter().println("Invalid number format in the input: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
