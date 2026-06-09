<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Setup User Account</title>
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
            
            // Check if Users table exists
            boolean tableExists = false;
            DatabaseMetaData meta = conn.getMetaData();
            ResultSet tables = meta.getTables(null, null, "USERS", null);
            if (tables.next()) {
                tableExists = true;
            }
            tables.close();
            
            // If table doesn't exist, create it
            if (!tableExists) {
                stmt = conn.createStatement();
                String createTable = "CREATE TABLE Users (ID INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY, UName VARCHAR(50), Password VARCHAR(50), Email VARCHAR(100))";
                stmt.executeUpdate(createTable);
                out.println("<p>Users table created successfully.</p>");
            } else {
                out.println("<p>Users table already exists.</p>");
            }
            
            // Check if demo user already exists
            PreparedStatement checkUser = conn.prepareStatement("SELECT COUNT(*) FROM Users WHERE UName = ?");
            checkUser.setString(1, "user");
            ResultSet userCount = checkUser.executeQuery();
            int count = 0;
            if (userCount.next()) {
                count = userCount.getInt(1);
            }
            userCount.close();
            checkUser.close();
            
            // If demo user doesn't exist, create it
            if (count == 0) {
                PreparedStatement insertUser = conn.prepareStatement("INSERT INTO Users (UName, Password, Email) VALUES (?, ?, ?)");
                insertUser.setString(1, "user");
                insertUser.setString(2, "password");
                insertUser.setString(3, "user@example.com");
                insertUser.executeUpdate();
                out.println("<p>Demo user created with username 'user' and password 'password'.</p>");
            } else {
                out.println("<p>Demo user already exists.</p>");
            }
            
            // Show all user accounts
            Statement showUsers = conn.createStatement();
            ResultSet rs = showUsers.executeQuery("SELECT ID, UName, Password, Email FROM Users");
            
            out.println("<h3>Current User Accounts:</h3>");
            out.println("<table border='1'>");
            out.println("<tr><th>ID</th><th>Username</th><th>Password</th><th>Email</th></tr>");
            
            while (rs.next()) {
                out.println("<tr>");
                out.println("<td>" + rs.getInt("ID") + "</td>");
                out.println("<td>" + rs.getString("UName") + "</td>");
                out.println("<td>" + rs.getString("Password") + "</td>");
                out.println("<td>" + rs.getString("Email") + "</td>");
                out.println("</tr>");
            }
            
            out.println("</table>");
            rs.close();
            showUsers.close();
            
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