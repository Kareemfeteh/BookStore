<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookstore | Email Details</title>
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
        
        .email-details {
            margin-bottom: 2rem;
        }
        
        .email-content {
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 1rem;
            margin-top: 1rem;
            background-color: #f8fafc;
        }
        
        .email-preview {
            width: 100%;
            height: 600px;
            border: none;
            overflow: auto;
        }
        
        .btn-back {
            background-color: #64748b;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 0.375rem;
            text-decoration: none;
            display: inline-block;
            margin-bottom: 1rem;
        }
        
        .btn-download {
            background-color: #10b981;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 0.375rem;
            text-decoration: none;
            display: inline-block;
            margin-left: 0.5rem;
        }

        .status-box {
            display: inline-block;
            padding: 0.25rem 0.5rem;
            border-radius: 0.25rem;
            font-weight: 500;
            margin-left: 0.5rem;
        }
        
        .status-pending {
            background-color: #fef3c7;
            color: #92400e;
        }
        
        .status-sent {
            background-color: #d1fae5;
            color: #065f46;
        }
        
        .status-failed {
            background-color: #fee2e2;
            color: #b91c1c;
        }
    </style>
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
                <a href="../CustomerHomePageServlet" class="nav-link">Home</a>
                <a href="../Categories.jsp" class="nav-link">Categories</a>
                <a href="../BestsellersServlet" class="nav-link">Bestsellers</a>
                <a href="../admin/AdminHomeServlet" class="nav-link">Admin</a>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="admin-container">
            <h1>Email Details</h1>
            
            <a href="email-admin.jsp" class="btn-back">Back to Email List</a>
            <a href="../EmailPdfServlet?id=${emailId}" class="btn-download">Download as PDF</a>
            
            <div class="email-details">
                <h2>Email #${emailId}
                    <% 
                    int status = (Integer)request.getAttribute("status");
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
                    <span class="status-box <%= statusClass %>"><%= statusText %></span>
                </h2>
                
                <p><strong>Order ID:</strong> ${orderId}</p>
                <p><strong>Recipient:</strong> ${recipientEmail}</p>
                <p><strong>Total Price:</strong> $${totalPrice}</p>
                <p><strong>Created:</strong> 
                    <% 
                    java.sql.Timestamp createdAt = (java.sql.Timestamp)request.getAttribute("createdAt");
                    SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
                    out.print(createdAt != null ? dateFormat.format(createdAt) : "N/A");
                    %>
                </p>
            </div>
            
            <h2>Email Preview</h2>
            <div class="email-content">
                <iframe class="email-preview" srcdoc='${emailContent}'></iframe>
            </div>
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