<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Admin Login Confirmation</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="images/logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <%
        // Set cache control headers to prevent caching
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
        response.setHeader("Pragma", "no-cache"); // HTTP 1.0
        response.setHeader("Expires", "0"); // Proxies
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        boolean isValidUser = false;
        
        if (username != null && password != null) {
            Connection conn = null;
            
            try {
                // Establish connection
                Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
                String dbPath = "jdbc:derby:db/CCIT2;create=true";
                conn = DriverManager.getConnection(dbPath);
                
                boolean adminTableExists = false;
                DatabaseMetaData meta = conn.getMetaData();
                ResultSet tables = meta.getTables(null, null, "ADMIN", null);
                if (tables.next()) {
                    adminTableExists = true;
                }
                tables.close();
                
                if (!adminTableExists) {
                    // Create Admin table
                    Statement stmt = conn.createStatement();
                    String createTable = "CREATE TABLE Admin (ID INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY, UName VARCHAR(50), Password VARCHAR(50))";
                    stmt.executeUpdate(createTable);
                    
                    // Insert default admin
                    PreparedStatement insertAdmin = conn.prepareStatement("INSERT INTO Admin (UName, Password) VALUES (?, ?)");
                    insertAdmin.setString(1, "Admin");
                    insertAdmin.setString(2, "Password");
                    insertAdmin.executeUpdate();
                    insertAdmin.close();
                    stmt.close();
                }
                
                // Query the database
                String sql = "SELECT * FROM Admin WHERE UName = ? AND Password = ?";
                PreparedStatement stmt = conn.prepareStatement(sql);
                stmt.setString(1, username);
                stmt.setString(2, password);
                ResultSet rs = stmt.executeQuery();
                
                if (rs.next()) {
                    isValidUser = true;
                    
                    // Create admin session
                    session.setAttribute("admin", username);
                    session.setAttribute("adminId", rs.getInt("ID"));
                    
                    // Debug messages for troubleshooting
                    System.out.println("Admin login successful for: " + username);
                } else {
                    System.out.println("Admin login failed for: " + username);
                }
                
                rs.close();
                stmt.close();
            } catch (Exception e) {
                out.println("<p>Error: " + e.getMessage() + "</p>");
                e.printStackTrace();
            } finally {
                if (conn != null) {
                    try {
                        conn.close();
                    } catch (SQLException e) {
                        out.println("<p>Error closing connection: " + e.getMessage() + "</p>");
                    }
                }
            }
        }
        
        // Redirect based on login result
        if (isValidUser) {
            response.sendRedirect("HomePageAdmin.jsp");
        } else {
    %>
    <div class="container" style="text-align: center; margin-top: 5rem;">
        <div class="card" style="max-width: 500px; margin: 0 auto; padding: 2rem;">
            <h2 style="color: #EF4444;">Invalid Admin Credentials</h2>
            <p style="margin-bottom: 1.5rem;">Admin username or password is incorrect. Please try again.</p>
            <a href="LoginAdmin.jsp" class="btn btn-primary">Back to Admin Login</a>
        </div>
    </div>
    <%
        }
    %>
</body>
</html>

