<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.bookstore.DB2" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Database Connection Test</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            line-height: 1.6;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
        h1 {
            color: #333;
        }
        .status {
            padding: 15px;
            margin: 15px 0;
            border-radius: 4px;
        }
        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 8px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Database Connection Test</h1>
        
        <%
        Connection conn = null;
        try {
            // Try to establish a database connection
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            conn = DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");
        %>
            <div class="status success">
                <strong>Success!</strong> Database connection established.
            </div>
            
            <%
            // Test query to retrieve books
            try {
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT ISBN, Title, Author, Price FROM Book");
            %>
                <h2>Book Listing (First 10 Books)</h2>
                <table>
                    <tr>
                        <th>ISBN</th>
                        <th>Title</th>
                        <th>Author</th>
                        <th>Price</th>
                    </tr>
                    <% 
                    int count = 0;
                    while (rs.next() && count < 10) { 
                        count++;
                    %>
                        <tr>
                            <td><%= rs.getInt("ISBN") %></td>
                            <td><%= rs.getString("Title") %></td>
                            <td><%= rs.getString("Author") %></td>
                            <td>$<%= rs.getInt("Price") %></td>
                        </tr>
                    <% } %>
                </table>
                
                <% if (count == 0) { %>
                    <p>No books found in the database.</p>
                <% } %>
                
            <%
                rs.close();
                stmt.close();
            } catch (SQLException e) {
            %>
                <div class="status error">
                    <strong>Error querying books:</strong> <%= e.getMessage() %>
                </div>
            <% } %>
            
        <%
        } catch (Exception e) {
        %>
            <div class="status error">
                <strong>Connection Error:</strong> <%= e.getMessage() %>
            </div>
        <%
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) { /* ignore */ }
            }
        }
        %>
        
        <div style="margin-top: 20px;">
            <a href="HomeServlet">Go to Home Page</a>
        </div>
    </div>
</body>
</html> 