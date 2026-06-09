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

@WebServlet("/DeleteBook")
public class DeleteBook extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public DeleteBook() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");

        // Step 1: Retrieve parameters from the request
        String isbnRaw = request.getParameter("ISBN_input");
       
       

        // Step 2: Validate inputs
        if ( isbnRaw == null ) {
            response.getWriter().println("Missing parameters in the request.");
            return;
        }
        PrintWriter out = response.getWriter();
       

        // Parse numeric values
        try {
            int isbn = Integer.parseInt(isbnRaw);
          // Step 3: Load the Derby driver (ensure it's available)
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            out.println("loaded");
            // Step 4: Connect to the Derby database
            Connection con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
            out.print("Connected");
         
            // Step 5: Prepare SQL query to insert the book into the database
            String sql = "SELECT * FROM Book WHERE(ISBN = ?)";
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setInt(1,isbn);
			ResultSet rs = pstmt.executeQuery();
			if (!rs.next()) {
				out.print("Book Not Found");
			}
			else {
				String sqldelete = "DELETE FROM Book WHERE(ISBN = ?)";
				PreparedStatement pstmtdelete= con.prepareStatement(sqldelete);
				pstmtdelete.setInt(1,isbn);
				pstmtdelete.executeUpdate();
				
				RequestDispatcher rd = request.getRequestDispatcher("HomePageAdmin.jsp");
	            rd.forward(request, response);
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
