<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bookstore.Book, com.bookstore.Order, java.util.ArrayList, java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.ResultSet" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Verify Order Processing</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .verify-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            padding: 2rem;
            margin: 2rem auto;
            max-width: 800px;
        }
        
        .success {
            color: green;
            font-weight: bold;
        }
        
        .failure {
            color: red;
            font-weight: bold;
        }
        
        .status-table {
            width: 100%;
            border-collapse: collapse;
            margin: 1rem 0;
        }
        
        .status-table th, .status-table td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        
        .status-table th {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>
    <!-- Header Section -->
    <header class="header">
        <div class="container header-content">
            <div class="logo">
                <img src="images/logo.png" alt="Bookstore Logo">
                <h1>Bookstore</h1>
            </div>
            <nav class="nav">
                <a href="CustomerHomePageServlet" class="nav-link">Home</a>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="verify-container">
            <h1>Verification Results</h1>
            
            <h2>Session Status</h2>
            <% 
                // Check if order exists in session
                Order order = (Order) session.getAttribute("order");
                boolean cartCleared = (order == null);
            %>
            <p>Shopping Cart Cleared: 
                <span class="<%= cartCleared ? "success" : "failure" %>">
                    <%= cartCleared ? "Yes ✓" : "No ✗" %>
                </span>
            </p>
            
            <h2>Database Status</h2>
            <table class="status-table">
                <tr>
                    <th>ISBN</th>
                    <th>Title</th>
                    <th>Current Stock</th>
                </tr>
                
                <% 
                    // Get ISBNs from the URL parameter (comma-separated)
                    String isbnParam = request.getParameter("isbns");
                    if (isbnParam != null && !isbnParam.isEmpty()) {
                        String[] isbns = isbnParam.split(",");
                        
                        try {
                            // Connect to database
                            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
                            Connection con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
                            
                            for (String isbn : isbns) {
                                // Get book details
                                PreparedStatement pst = con.prepareStatement("SELECT * FROM Book WHERE ISBN = ?");
                                pst.setInt(1, Integer.parseInt(isbn));
                                ResultSet rs = pst.executeQuery();
                                
                                if (rs.next()) {
                                    String title = rs.getString("Title");
                                    int stockQuantity = rs.getInt("StockQuantity");
                %>
                                    <tr>
                                        <td><%= isbn %></td>
                                        <td><%= title %></td>
                                        <td><%= stockQuantity %></td>
                                    </tr>
                <%
                                }
                                rs.close();
                                pst.close();
                            }
                            
                            con.close();
                        } catch (Exception e) {
                            out.println("<p class='failure'>Error: " + e.getMessage() + "</p>");
                        }
                    } else {
                        out.println("<tr><td colspan='3' class='failure'>No ISBNs provided to check</td></tr>");
                    }
                %>
            </table>
            
            <h2>Summary</h2>
            <ul>
                <li>Cart Status: <%= cartCleared ? "Successfully cleared" : "Not cleared - problem exists" %></li>
                <li>Stock Update: Check if quantities have decreased</li>
                <li>Order Record: Check database 'Orders' table for new entry</li>
            </ul>
            
            <div style="margin-top: 2rem; text-align: center;">
                <a href="CustomerHomePageServlet" class="btn btn-primary">Go to Home</a>
            </div>
        </div>
    </div>

    <!-- Footer Section -->
    <footer class="footer">
        <div class="container footer-content">
            <p>&copy; 2025 Bookstore</p>
            <div class="footer-links">
                <a href="AboutUs.jsp" class="footer-link">About Us</a>
                <a href="PrivacyPolicy.jsp" class="footer-link">Privacy Policy</a>
                <a href="ContactUs.jsp" class="footer-link">Contact Us</a>
            </div>
        </div>
    </footer>
</body>
</html> 