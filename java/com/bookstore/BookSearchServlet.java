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
@WebServlet("/BookSearchServlet")
public class BookSearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public BookSearchServlet() {
        super();
    }

    // Handle both GET and POST requests
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect to doPost method to handle the logic
        doPost(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html; charset=UTF-8");
        PrintWriter out = response.getWriter();

        String title = request.getParameter("title");

        if (title == null || title.trim().isEmpty()) {
            response.getWriter().println("Please provide a book title.");
            return;
        }

        try {
            // Load the Derby driver and connect to the database
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            Connection con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");

            // Prepare SQL query
            PreparedStatement pst = con.prepareStatement(
                "SELECT * FROM Book WHERE Title = ?"
            );
            pst.setString(1, title);

            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                // Store book details in request attributes
                request.setAttribute("title", rs.getString("Title"));
                request.setAttribute("author", rs.getString("Author"));
                request.setAttribute("description", rs.getString("Description"));
                request.setAttribute("genre", rs.getString("Genre"));
                request.setAttribute("price", rs.getDouble("Price"));
                request.setAttribute("stockQuantity", rs.getInt("StockQuantity"));
                request.setAttribute("rating", rs.getFloat("Rating"));
                request.setAttribute("URL", rs.getString("URL"));

                // Forward to the JSP page to display the book's details
                RequestDispatcher rd = request.getRequestDispatcher("displayBook.jsp");
                rd.forward(request, response);
            } else {
                // No book found
                out.println("<h3>No book found with the title \"" + title + "\"</h3>");
                out.println("<a href=\"CustomerHomePageServlet\">Back to Search</a>");
            }

            pst.close();
            con.close();
        } catch (ClassNotFoundException e) {
            response.getWriter().println("Database driver not found: " + e.getMessage());
        } catch (SQLException e) {
            response.getWriter().println("Database error: " + e.getMessage());
        }
    }
}
