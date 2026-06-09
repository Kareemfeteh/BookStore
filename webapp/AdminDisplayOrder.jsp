<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
    <title>Bookstore | Admin Order Details</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .order-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            padding: 2rem;
            margin: 2rem auto;
            max-width: 800px;
            animation: fadeInUp 0.6s ease-out;
        }

        .order-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .order-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .order-title {
            font-size: 1.75rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            color: var(--dark);
        }

        .order-subtitle {
            color: var(--gray-400);
            font-size: 0.95rem;
            font-weight: 400;
        }

        .order-details {
            background-color: var(--light);
            border-radius: 12px;
            padding: 1.5rem;
            margin-bottom: 2rem;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 0.75rem 0;
            border-bottom: 1px solid var(--gray-200);
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            font-weight: 600;
            color: var(--dark);
        }

        .detail-value {
            color: var(--gray-400);
        }

        .price-value {
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--primary);
        }

        .empty-order {
            text-align: center;
            padding: 2rem;
            color: var(--gray-400);
        }

        .admin-actions {
            display: flex;
            justify-content: center;
            gap: 1rem;
            margin-top: 2rem;
        }

        .btn-admin {
            padding: 0.75rem 1.5rem;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            text-align: center;
        }

        .btn-back {
            background-color: #f8f9fa;
            color: #6c757d;
            border: 1px solid #dee2e6;
        }

        .btn-update {
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: white;
            border: none;
        }

        .btn-back:hover, .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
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
                <a href="AdminOrders.jsp" class="nav-link">Orders</a>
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
        <div class="order-container">
            <div class="order-header">
                <h2 class="order-title">Order Details</h2>
                <p class="order-subtitle">Complete information about this order</p>
            </div>
            
            <%
                // Retrieve order details from the request attributes
                Integer orderID = (Integer) request.getAttribute("orderID");
                Integer custID = (Integer) request.getAttribute("custID");
                Integer noOfBooks = (Integer) request.getAttribute("noOfBooks");
                java.sql.Date sqlDate = (java.sql.Date) request.getAttribute("orderDate");
                String address = (String) request.getAttribute("address");
                String paymentStatus = (String) request.getAttribute("paymentStatus");
                Integer price = (Integer) request.getAttribute("price");

                // Check if the order details are available and display them
                if (orderID != null) {
            %>
            <div class="order-details">
                <div class="detail-row">
                    <div class="detail-label">Order ID</div>
                    <div class="detail-value"><%= orderID %></div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Customer ID</div>
                    <div class="detail-value"><%= custID %></div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Number of Books</div>
                    <div class="detail-value"><%= noOfBooks %></div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Order Date</div>
                    <div class="detail-value"><%= sqlDate %></div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Shipping Address</div>
                    <div class="detail-value"><%= address %></div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Payment Status</div>
                    <div class="detail-value"><span class="<%= "Paid".equals(paymentStatus) ? "text-success" : "text-warning" %>">
                        <%= paymentStatus %>
                    </span></div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Total Price</div>
                    <div class="detail-value price-value">$<%= price %></div>
                </div>
            </div>
            <% } else { %>
            <div class="empty-order">
                <p>Order details are not available.</p>
            </div>
            <% } %>
            
            <div class="admin-actions">
                <a href="AdminOrders.jsp" class="btn-admin btn-back">Back to Orders</a>
                <% if (orderID != null) { %>
                <a href="UpdateOrderServlet?orderId=<%= orderID %>" class="btn-admin btn-update">Update Order</a>
                <% } %>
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


