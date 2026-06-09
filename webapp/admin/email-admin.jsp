<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.ResultSet, java.util.Date, java.text.SimpleDateFormat" %>
<%
    // Prevent caching of the page
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setHeader("Expires", "0"); // Proxies
    
    // Check if admin is logged in, redirect to login page if not
    HttpSession adminSession = request.getSession(false);
    if (adminSession == null || adminSession.getAttribute("admin") == null) {
        response.sendRedirect("../AdminOrCustomer.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookstore | Email Administration</title>
    <link rel="icon" type="image/png" href="../images/logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../css/styles.css">
    <style>
        .admin-container {
            padding: 2rem;
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 2rem;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 1rem;
        }
        
        th, td {
            padding: 0.75rem;
            text-align: left;
            border-bottom: 1px solid #e2e8f0;
        }
        
        th {
            background-color: #f8fafc;
            font-weight: 600;
        }
        
        tr:hover {
            background-color: #f1f5f9;
        }
        
        .status-pending {
            color: #f59e0b;
            font-weight: 500;
        }
        
        .status-sent {
            color: #10b981;
            font-weight: 500;
        }
        
        .status-failed {
            color: #ef4444;
            font-weight: 500;
        }
        
        .btn-refresh {
            background-color: #3b82f6;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 0.375rem;
            text-decoration: none;
            display: inline-block;
            margin-bottom: 1rem;
        }
        
        .btn-process {
            background-color: #10b981;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 0.375rem;
            text-decoration: none;
            display: inline-block;
            margin-left: 0.5rem;
        }
        
        .summary {
            display: flex;
            gap: 2rem;
            margin-bottom: 1rem;
        }
        
        .summary-box {
            background-color: #f8fafc;
            padding: 1rem;
            border-radius: 0.375rem;
            flex: 1;
            text-align: center;
        }
        
        .summary-count {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }
        
        .summary-label {
            color: #64748b;
        }

        .big-button {
            display: block;
            width: 100%;
            background-color: #10b981;
            color: white;
            padding: 1rem;
            text-align: center;
            font-size: 1.2rem;
            font-weight: bold;
            border-radius: 0.5rem;
            margin: 1.5rem 0;
            text-decoration: none;
            border: 2px solid #047857;
        }

        .big-button:hover {
            background-color: #047857;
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
                <img src="../images/logo.png" alt="Bookstore Logo">
                <h1>Bookstore</h1>
            </div>
            
            <nav class="nav">
                <a href="../HomePageAdmin.jsp" class="nav-link">Dashboard</a>
                <a href="../AdminOrders.jsp" class="nav-link">Orders</a>
                <a href="email-admin.jsp" class="nav-link active">Email</a>
                <a href="../signout-redirect.jsp" class="signout-btn">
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
                        <h1>Email Administration</h1>            <p>This page shows all order confirmation emails and their status.</p>                        <!-- Refresh and Process buttons removed as requested -->                        <!-- Email Dashboard Actions -->            <div style="display: flex; flex-wrap: wrap; gap: 20px; margin: 20px 0;">                <a href="../EmailProcessor" class="big-button" style="flex: 1; min-width: 250px;">                    PROCESS ALL PENDING EMAILS                </a>                <a href="#pending-emails-section" class="big-button" style="flex: 1; min-width: 250px; background-color: #3b82f6; border-color: #2563eb;">                    VIEW ALL PENDING EMAILS                </a>            </div>
            
            <%
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;
                
                int totalEmails = 0;
                int pendingEmails = 0;
                int sentEmails = 0;
                int failedEmails = 0;
                
                try {
                    // Connect to the database
                    Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
                    conn = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
                    
                    // Check if PendingEmails table exists
                    try {
                        stmt = conn.prepareStatement("SELECT COUNT(*) FROM PendingEmails");
                        rs = stmt.executeQuery();
                        
                        if (rs.next()) {
                            totalEmails = rs.getInt(1);
                        }
                        
                        rs.close();
                        stmt.close();
                        
                        // Get counts by status
                        stmt = conn.prepareStatement("SELECT Sent, COUNT(*) FROM PendingEmails GROUP BY Sent");
                        rs = stmt.executeQuery();
                        
                        while (rs.next()) {
                            int status = rs.getInt(1);
                            int count = rs.getInt(2);
                            
                            if (status == 0) pendingEmails = count;
                            else if (status == 1) sentEmails = count;
                            else if (status == 2) failedEmails = count;
                        }
                        
                        rs.close();
                        stmt.close();
                    } catch (Exception e) {
                        // Table doesn't exist yet, create it
                        stmt = conn.prepareStatement(
                            "CREATE TABLE PendingEmails (" +
                            "ID INT NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1), " +
                            "RecipientEmail VARCHAR(255), " +
                            "OrderID INT, " +
                            "TotalPrice INT, " +
                            "Books CLOB, " +
                            "ShippingAddress VARCHAR(500), " +
                            "CreatedAt TIMESTAMP, " +
                            "Sent SMALLINT DEFAULT 0, " +
                            "PRIMARY KEY (ID))");
                        stmt.executeUpdate();
                        stmt.close();
                    }
            %>
            
            <div class="summary">
                <div class="summary-box">
                    <div class="summary-count"><%= totalEmails %></div>
                    <div class="summary-label">Total Emails</div>
                </div>
                <div class="summary-box">
                    <div class="summary-count" style="color: #f59e0b;"><%= pendingEmails %></div>
                    <div class="summary-label">Pending</div>
                </div>
                <div class="summary-box">
                    <div class="summary-count" style="color: #10b981;"><%= sentEmails %></div>
                    <div class="summary-label">Sent</div>
                </div>
                <div class="summary-box">
                    <div class="summary-count" style="color: #ef4444;"><%= failedEmails %></div>
                    <div class="summary-label">Failed</div>
                </div>
            </div>
            
                        <h2 id="pending-emails-section">All Email Records</h2>            <table>                <thead>                    <tr>                        <th>ID</th>                        <th>Order #</th>                        <th>Customer Email</th>                        <th>Created</th>                        <th>Total</th>                        <th>Status</th>                        <th>Actions</th>                    </tr>                </thead>
                <tbody>
                    <%
                        // Get all emails ordered by creation time
                        stmt = conn.prepareStatement("SELECT * FROM PendingEmails ORDER BY CreatedAt DESC");
                        rs = stmt.executeQuery();
                        
                        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
                        
                        while (rs.next()) {
                            int id = rs.getInt("ID");
                            String email = rs.getString("RecipientEmail");
                            int orderId = rs.getInt("OrderID");
                            int totalPrice = rs.getInt("TotalPrice");
                            java.sql.Timestamp createdAt = rs.getTimestamp("CreatedAt");
                            int status = rs.getInt("Sent");
                            
                            String statusClass = "";
                            String statusText = "";
                            
                            if (status == 0) {
                                statusClass = "status-pending";
                                statusText = "Pending";
                            } else if (status == 1) {
                                statusClass = "status-sent";
                                statusText = "Sent";
                            } else {
                                statusClass = "status-failed";
                                statusText = "Failed";
                            }
                    %>
                                        <tr>                        <td><%= id %></td>                        <td><a href="../AdminDisplayOrderServlet?orderId=<%= orderId %>"><%= orderId %></a></td>                        <td><%= email %></td>                        <td><%= createdAt != null ? dateFormat.format(createdAt) : "N/A" %></td>                        <td>$<%= totalPrice %></td>                        <td class="<%= statusClass %>"><%= statusText %></td>                        <td>                            <!-- Actions removed as requested -->                        </td>                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
            
                        <!-- Email Dashboard Actions (Bottom) -->            <div style="display: flex; flex-wrap: wrap; gap: 20px; margin: 20px 0;">                <a href="../EmailProcessor" class="big-button" style="flex: 1; min-width: 250px;">                    PROCESS ALL PENDING EMAILS                </a>                <a href="#" onclick="window.scrollTo(0, 0);" class="big-button" style="flex: 1; min-width: 250px; background-color: #64748b; border-color: #475569;">                    BACK TO TOP                </a>            </div>
            
            <%
                } catch (Exception e) {
                    out.println("<p style='color: red;'>Error: " + e.getMessage() + "</p>");
                    e.printStackTrace();
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (stmt != null) stmt.close();
                        if (conn != null) conn.close();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            %>
        </div>
    </div>
    
    <!-- Footer Section -->
    <footer class="footer">
        <div class="container">
            <p>&copy; 2025 Bookstore. All rights reserved.</p>
        </div>
    </footer>
</body>
</html> 