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

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html; charset=UTF-8");

        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession();
        Order order = (Order) session.getAttribute("order");

        // Create a new Order object if it doesn't exist
        if (order == null) {
            order = new Order();
            session.setAttribute("order", order);  // Save the order in session
        }

        try {
            // Load the Derby driver and connect to the database
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            Connection con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");

            // Prepare SQL query
            PreparedStatement pst = con.prepareStatement("SELECT * FROM Book WHERE Title = ?");
            String title = request.getParameter("title");
            pst.setString(1, title);

            ResultSet rs = pst.executeQuery();
            Book b = new Book();
            if (rs.next()) {
                // Store book details
            	b.setISBN(rs.getInt("ISBN"));
                b.setTitle(rs.getString("Title"));
                b.setAuthor(rs.getString("Author"));
                b.setDescription(rs.getString("Description"));
                b.setGenre(rs.getString("Genre"));
                b.setPrice(rs.getInt("Price"));
                b.setStockQuantity(rs.getInt("StockQuantity"));
                b.setRating(rs.getDouble("Rating"));
                b.setURL(rs.getString("URL"));

                // Add the book to the order
                order.addBookToOrder(b);
                out.println("Book added to cart.");

                // Forward to the JSP page to display the order
                RequestDispatcher rd = request.getRequestDispatcher("BookSearchServlet");
                rd.include(request, response);  // Use forward to pass the request and session state
            } else {
                // No book found
                out.println("<h3>No book found with the title \"" + title + "\"</h3>");
                out.println("<a href=\"searchBook.jsp\">Back to Search</a>");
            }

            pst.close();
            con.close();
        } catch (ClassNotFoundException e) {
            out.println("Database driver not found: " + e.getMessage());
        } catch (SQLException e) {
            out.println("Database error: " + e.getMessage());
        }
    }
}