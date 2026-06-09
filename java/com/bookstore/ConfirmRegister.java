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

@WebServlet("/ConfirmRegister")
public class ConfirmRegister extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ConfirmRegister() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");

        // Step 1: Retrieve parameters from the request
        String Username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmpassword = request.getParameter("cpassword");
        String Email = request.getParameter("Email");
        String Address = request.getParameter("address");

        // Step 2: Validate inputs
        if (Username == null || password == null || confirmpassword ==null || Email == null || Address == null) {
            response.getWriter().println("Missing parameters in the request.");
            return;
        }
        PrintWriter out = response.getWriter();
        out.print("testing");

        // Parse numeric values
        try {
          
            // Step 3: Load the Derby driver (ensure it's available)
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            out.print("loaded");
            // Step 4: Connect to the Derby database
            Connection con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
            out.print("Connected");
            
            // Step 5: Prepare SQL query to insert the book into the database
            PreparedStatement pst=con.prepareStatement("insert into Customers(UserName, Password,Email,address,OrderHistory)Values(?,?,?,?,?)");
	        pst.setString(1, Username);
	        pst.setString(2, password);
	        pst.setString(3, Email);
	        pst.setString(4, Address);
	        pst.setString(5, "None");
	      
            // Step 6: Execute the query
            int rowsAffected = pst.executeUpdate();
            if (rowsAffected > 0) {

                // Forward the request to HomePageAdmin.jsp
                RequestDispatcher rd = request.getRequestDispatcher("Login.jsp");
                rd.forward(request, response);
            } else {
                response.getWriter().println("Failed to add the book.");
            }

            // Step 7: Close resources
            pst.close();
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
