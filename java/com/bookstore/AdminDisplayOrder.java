package com.bookstore;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Date;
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

@WebServlet("/AdminDisplayOrder")
public class AdminDisplayOrder extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AdminDisplayOrder() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");

        // Step 1: Retrieve parameters from the request
        String IDraw = request.getParameter("OrderID");

        // Step 2: Validate inputs
        if (IDraw == null) {
            response.getWriter().println("Missing parameters in the request.");
            return;
        }
        PrintWriter out = response.getWriter();

        // Parse numeric values
        try {
            int ID = Integer.parseInt(IDraw);

            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            Connection con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
            

            PreparedStatement pst = con.prepareStatement(
                "SELECT * FROM Orders WHERE OrderID = ?"
            );
            pst.setInt(1, ID);

            // Execute the query
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                // If order is found, create a map of order details
                int orderID = rs.getInt("OrderID");
                int custID = rs.getInt("CustomerID");
                int noOfBooks = rs.getInt("ListofBooks");
                Date orderDate = rs.getDate("OrderDate");
                String address = rs.getString("ShippingAddress");
                String paymentStatus = rs.getString("PaymentStatus");
                int price = rs.getInt("TotalPrice");

                // Set the order details as request attributes
                request.setAttribute("orderID", orderID);
                request.setAttribute("custID", custID);
                request.setAttribute("noOfBooks", noOfBooks);
                request.setAttribute("orderDate", orderDate);
                request.setAttribute("address", address);
                request.setAttribute("paymentStatus", paymentStatus);
                request.setAttribute("price", price);

                // Forward to the JSP to display the order details
                RequestDispatcher rd = request.getRequestDispatcher("AdminDisplayOrder.jsp");
                rd.forward(request, response);

            } else {
                // If no order found, forward to an error page or home page
                RequestDispatcher rd = request.getRequestDispatcher("HomePageAdmin.jsp");
                rd.forward(request, response);
            }

            // Close resources
            pst.close();
            con.close();

        } catch (ClassNotFoundException | SQLException | NumberFormatException e) {
            response.getWriter().println("Error: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
