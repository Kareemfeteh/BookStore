<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Make sure the cart is cleared when this page loads
    session.removeAttribute("order");
    
    // Get the last order ID from session
    Integer lastOrderId = (Integer) session.getAttribute("lastOrderId");
    
    // Get email status information
    Boolean emailSent = (Boolean) session.getAttribute("emailSent");
    String customerEmail = (String) session.getAttribute("customerEmail");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookstore | Order Confirmation</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .confirmation-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            width: 100%;
            max-width: 600px;
            padding: 3rem;
            margin: 4rem auto;
            text-align: center;
            animation: fadeInUp 0.6s ease-out;
        }

        .confirmation-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 2rem;
            background: linear-gradient(135deg, var(--success), var(--secondary));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 2.5rem;
        }

        .confirmation-title {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: var(--dark);
            background: linear-gradient(90deg, var(--primary), var(--primary-light));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .confirmation-message {
            color: var(--gray-400);
            font-size: 1.1rem;
            margin-bottom: 2.5rem;
            line-height: 1.6;
        }

        .home-button {
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: white;
            border: none;
            padding: 1rem 2rem;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-block;
        }

        .home-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.2);
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        .pulse {
            animation: pulse 2s infinite;
        }
        
        .confirmation-detail {
            background-color: #f8f9fa;
            border-radius: 8px;
            padding: 1rem;
            margin-bottom: 1.5rem;
            text-align: left;
            border-left: 4px solid var(--success);
        }
        
        .detail-title {
            font-weight: 600;
            margin-bottom: 0.5rem;
            color: var(--dark);
        }
        
        .button-group {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 1rem;
        }
        
        .verify-button {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            padding: 0.5rem 1rem;
            border-radius: 4px;
            font-size: 0.9rem;
            transition: all 0.3s ease;
            text-decoration: none;
        }
        
        .verify-button:hover {
            background: #f5c6cb;
        }
        
        .order-id {
            font-weight: bold;
            color: var(--primary);
        }
        
        .order-id-container {
            margin-bottom: 2rem;
            padding: 0.75rem;
            background-color: rgba(79, 70, 229, 0.1);
            border-radius: 8px;
            display: inline-block;
        }
        
        .email-notification {
            margin-top: 1rem;
            padding: 0.75rem;
            border-radius: 8px;
            background-color: rgba(52, 211, 153, 0.1);
            border-left: 4px solid #34D399;
            text-align: left;
        }
        
        .email-error {
            background-color: rgba(239, 68, 68, 0.1);
            border-left: 4px solid #EF4444;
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
                <a href="Categories.jsp" class="nav-link">Categories</a>
                <a href="BestsellersServlet" class="nav-link">Bestsellers</a>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="confirmation-container">
            <div class="confirmation-icon pulse">
                <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
                    <polyline points="22 4 12 14.01 9 11.01"></polyline>
                </svg>
            </div>
            
            <h2 class="confirmation-title">Order Confirmed!</h2>
            
            <% if (lastOrderId != null) { %>
            <div class="order-id-container">
                Your Order #<span class="order-id"><%= lastOrderId %></span> has been placed
            </div>
            <% } %>
            
            <p class="confirmation-message">
                Thank you for your purchase! Your order has been successfully placed and is being processed.
                <% if (emailSent != null && emailSent) { %>
                A confirmation email has been sent to your registered email address.
                <% } %>
            </p>
            
            <div class="confirmation-detail">
                <p class="detail-title">Order Status:</p>
                <ul>
                    <li>Items have been removed from your cart</li>
                    <li>Product inventory has been updated</li>
                    <li>Order has been recorded in our system</li>
                </ul>
                
                <% if (lastOrderId != null) { %>
                <p class="detail-title" style="margin-top: 1rem;">Admin Actions:</p>
                <ul>
                    <li>View this order in admin panel: <a href="AdminDisplayOrderServlet?orderId=<%= lastOrderId %>">Order #<%= lastOrderId %></a></li>
                </ul>
                <% } %>
            </div>
            
            <% if (emailSent != null) { %>
                <div class="email-notification <%= emailSent ? "" : "email-error" %>">
                    <p class="detail-title">Email Confirmation:</p>
                    <% if (emailSent) { %>
                        <p>A confirmation email has been sent to <strong><%= customerEmail %></strong>.</p>
                        <p>Please check your inbox for order details.</p>
                    <% } else { %>
                        <p>We couldn't send a confirmation email to your address.</p>
                        <p>Please contact customer support if you need a copy of your receipt.</p>
                    <% } %>
                </div>
            <% } %>
            
            <div class="button-group">
                <form action="CustomerHomePageServlet">
                    <button type="submit" class="home-button">
                        Continue Shopping
                    </button>
                </form>
                
                <% 
                    // If this is a test session, show the verify button
                    String testIsbns = (String) session.getAttribute("test_isbns");
                    if (testIsbns != null && !testIsbns.isEmpty()) {
                %>
                    <a href="VerifyOrderResult.jsp?isbns=<%= testIsbns %>" class="verify-button">
                        Verify Results
                    </a>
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


