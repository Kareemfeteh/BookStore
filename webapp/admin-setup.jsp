<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Setup Admin Account</title>
</head>
<body>
    <%
        Connection conn = null;
        Statement stmt = null;
        
        try {
            // Register JDBC driver
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            
            // Open a connection
            String dbPath = "jdbc:derby:db/CCIT2;create=true";
            conn = DriverManager.getConnection(dbPath);
            
            // Check if Admin table exists
            boolean tableExists = false;
            DatabaseMetaData meta = conn.getMetaData();
            ResultSet tables = meta.getTables(null, null, "ADMIN", null);
            if (tables.next()) {
                tableExists = true;
            }
            tables.close();
            
            // If table doesn't exist, create it
            if (!tableExists) {
                stmt = conn.createStatement();
                String createTable = "CREATE TABLE Admin (ID INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY, UName VARCHAR(50), Password VARCHAR(50))";
                stmt.executeUpdate(createTable);
                out.println("<p>Admin table created successfully.</p>");
            } else {
                out.println("<p>Admin table already exists.</p>");
            }
            
            // Check if default admin already exists
            PreparedStatement checkAdmin = conn.prepareStatement("SELECT COUNT(*) FROM Admin WHERE UName = ?");
            checkAdmin.setString(1, "Admin");
            ResultSet adminCount = checkAdmin.executeQuery();
            int count = 0;
            if (adminCount.next()) {
                count = adminCount.getInt(1);
            }
            adminCount.close();
            checkAdmin.close();
            
            // If default admin doesn't exist, create it
            if (count == 0) {
                PreparedStatement insertAdmin = conn.prepareStatement("INSERT INTO Admin (UName, Password) VALUES (?, ?)");
                insertAdmin.setString(1, "Admin");
                insertAdmin.setString(2, "Password");
                insertAdmin.executeUpdate();
                out.println("<p>Default admin created with username 'Admin' and password 'Password'.</p>");
            } else {
                out.println("<p>Default admin already exists.</p>");
            }
            
            // Show all admin accounts
            Statement showAdmins = conn.createStatement();
            ResultSet rs = showAdmins.executeQuery("SELECT ID, UName, Password FROM Admin");
            
            out.println("<h3>Current Admin Accounts:</h3>");
            out.println("<table border='1'>");
            out.println("<tr><th>ID</th><th>Username</th><th>Password</th></tr>");
            
            while (rs.next()) {
                out.println("<tr>");
                out.println("<td>" + rs.getInt("ID") + "</td>");
                out.println("<td>" + rs.getString("UName") + "</td>");
                out.println("<td>" + rs.getString("Password") + "</td>");
                out.println("</tr>");
            }
            
            out.println("</table>");
            rs.close();
            showAdmins.close();
            
        } catch (Exception e) {
            out.println("<p>Error: " + e.getMessage() + "</p>");
            e.printStackTrace();
        } finally {
            // Close connections
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                out.println("<p>Error closing connection: " + e.getMessage() + "</p>");
            }
        }
    %>
    
    <p><a href="AdminOrCustomer.jsp">Return to Welcome Page</a></p>
</body>
</html> 