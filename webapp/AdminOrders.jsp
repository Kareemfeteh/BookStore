<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.ResultSet, java.util.ArrayList, java.util.List, java.sql.Date" %>
<%
    // Prevent caching of the page
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setHeader("Expires", "0"); // Proxies
    
    // Check if admin is logged in, redirect to login page if not
    HttpSession adminSession = request.getSession(false);
    if (adminSession == null || adminSession.getAttribute("admin") == null) {
        response.sendRedirect("AdminOrCustomer.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookstore | Admin Orders</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .admin-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            padding: 2rem;
            margin: 2rem auto;
            max-width: 1000px;
            animation: fadeInUp 0.6s ease-out;
        }
        
        .admin-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            border-bottom: 1px solid var(--gray-200);
            padding-bottom: 1rem;
        }
        
        .admin-title {
            font-size: 1.75rem;
            font-weight: 700;
            color: var(--dark);
        }
        
        .search-container {
            display: flex;
            margin-bottom: 2rem;
        }
        
        .search-input {
            flex-grow: 1;
            padding: 0.75rem 1rem;
            border: 1px solid var(--gray-200);
            border-radius: 8px 0 0 8px;
            font-size: 1rem;
        }
        
        .search-button {
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 0 8px 8px 0;
            font-weight: 600;
            cursor: pointer;
        }
        
        .orders-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 2rem;
        }
        
        .orders-table th {
            text-align: left;
            padding: 1rem;
            background-color: var(--light);
            border-bottom: 2px solid var(--gray-200);
            font-weight: 600;
        }
        
        .orders-table td {
            padding: 1rem;
            border-bottom: 1px solid var(--gray-200);
        }
        
        .orders-table tr:hover {
            background-color: var(--light);
        }
        
        .view-button {
            background-color: var(--primary);
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 4px;
            font-size: 0.875rem;
            text-decoration: none;
            display: inline-block;
        }
        
        .view-button:hover {
            background-color: var(--primary-light);
        }
        
        .empty-orders {
            text-align: center;
            padding: 3rem 0;
            color: var(--gray-400);
        }
        
        .signout-btn {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.5rem 1rem;
            background: linear-gradient(135deg, var(--danger), #F87171);
            color: white;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.875rem;
            cursor: pointer;
            transition: all 0.3s ease;
            border: none;
            text-decoration: none;
        }

        .signout-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.2);
        }
    </style>
    <script>
        // Prevent browser back button after logout
        (function() {
            window.history.pushState(null, null, document.URL);
            window.addEventListener('popstate', function() {
                window.history.pushState(null, null, document.URL);
            });
        })();
    </script>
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
                <a href="HomePageAdmin.jsp" class="nav-link">Dashboard</a>
                <a href="AdminOrders.jsp" class="nav-link active">Orders</a>
                <a href="admin/email-admin.jsp" class="nav-link">Email</a>
                <a href="signout-redirect.jsp" class="signout-btn">
                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
                        <polyline points="16 17 21 12 16 7"></polyline>
                        <line x1="21" y1="12" x2="9" y2="12"></line>
                    </svg> Sign Out
                </a>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="admin-container">
            <div class="admin-header">
                <h2 class="admin-title">Manage Orders</h2>
            </div>
            
            <form action="AdminOrders.jsp" method="get">
                <div class="search-container">
                    <input type="text" name="search" placeholder="Search by Order ID or Customer ID" class="search-input" 
                           value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                    <button type="submit" class="search-button">Search</button>
                </div>
            </form>
            
            <% 
                // Retrieve orders from the database
                Connection conn = null;
                List<Integer> orderIds = new ArrayList<>();
                List<Integer> customerIds = new ArrayList<>();
                List<Date> orderDates = new ArrayList<>();
                List<Integer> totalPrices = new ArrayList<>();
                List<String> paymentStatuses = new ArrayList<>();
                
                try {
                    Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
                    conn = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
                    
                    String sql = "SELECT * FROM Orders";
                    
                    // Add search condition if a search parameter is provided
                    String searchParam = request.getParameter("search");
                    if (searchParam != null && !searchParam.trim().isEmpty()) {
                        try {
                            int searchId = Integer.parseInt(searchParam.trim());
                            sql += " WHERE OrderID = ? OR CustomerID = ?";
                        } catch (NumberFormatException e) {
                            sql += " WHERE CAST(OrderID AS VARCHAR(20)) LIKE ? OR CAST(CustomerID AS VARCHAR(20)) LIKE ?";
                        }
                    }
                    
                    sql += " ORDER BY OrderDate DESC";
                    
                    PreparedStatement pstmt = conn.prepareStatement(sql);
                    
                    // Set search parameters if provided
                    if (searchParam != null && !searchParam.trim().isEmpty()) {
                        try {
                            int searchId = Integer.parseInt(searchParam.trim());
                            pstmt.setInt(1, searchId);
                            pstmt.setInt(2, searchId);
                        } catch (NumberFormatException e) {
                            pstmt.setString(1, "%" + searchParam.trim() + "%");
                            pstmt.setString(2, "%" + searchParam.trim() + "%");
                        }
                    }
                    
                    ResultSet rs = pstmt.executeQuery();
                    
                    while (rs.next()) {
                        orderIds.add(rs.getInt("OrderID"));
                        customerIds.add(rs.getInt("CustomerID"));
                        orderDates.add(rs.getDate("OrderDate"));
                        totalPrices.add(rs.getInt("TotalPrice"));
                        paymentStatuses.add(rs.getString("PaymentStatus"));
                    }
                    
                    rs.close();
                    pstmt.close();
                    conn.close();
                    
                } catch (Exception e) {
                    e.printStackTrace();
                }
            %>
            
            <% if (!orderIds.isEmpty()) { %>
                <table class="orders-table">
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Customer ID</th>
                            <th>Order Date</th>
                            <th>Total Price</th>
                            <th>Payment Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (int i = 0; i < orderIds.size(); i++) { %>
                            <tr>
                                <td><%= orderIds.get(i) %></td>
                                <td><%= customerIds.get(i) %></td>
                                <td><%= orderDates.get(i) %></td>
                                <td>$<%= totalPrices.get(i) %></td>
                                <td><%= paymentStatuses.get(i) %></td>
                                <td>
                                    <a href="AdminDisplayOrderServlet?orderId=<%= orderIds.get(i) %>" class="view-button">View Details</a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %>
                <div class="empty-orders">
                    <p>No orders found. <%= request.getParameter("search") != null ? "Try a different search term." : "" %></p>
                </div>
            <% } %>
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