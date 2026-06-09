<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bookstore.Book" %>
<%@ page import="com.bookstore.Order" %>
<%@ page import="java.util.List" %>
<%
    // Prevent caching of the page
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setHeader("Expires", "0"); // Proxies
    
    // Check if user is logged in, redirect to login page if not
    HttpSession userSession = request.getSession(false);
    if (userSession == null || userSession.getAttribute("username") == null) {
        response.sendRedirect("AdminOrCustomer.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookstore | Shopping Cart</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .cart-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            padding: 2rem;
            margin: 2rem auto;
            max-width: 1000px;
            animation: fadeInUp 0.6s ease-out;
        }

        .cart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid var(--gray-200);
        }

        .cart-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--dark);
        }

        .cart-item {
            display: flex;
            border-bottom: 1px solid var(--gray-200);
            padding: 1.5rem 0;
            margin-bottom: 1rem;
        }

        .cart-item-image {
            width: 120px;
            height: 160px;
            object-fit: cover;
            border-radius: 8px;
            margin-right: 1.5rem;
        }

        .cart-item-details {
            flex-grow: 1;
        }

        .cart-item-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--dark);
            margin-bottom: 0.5rem;
        }

        .cart-item-author {
            font-size: 0.875rem;
            color: var(--gray-400);
            margin-bottom: 0.5rem;
        }

        .cart-item-price {
            font-weight: 700;
            color: var(--primary);
            margin-top: 1rem;
        }

        .cart-summary {
            background-color: var(--light);
            border-radius: 12px;
            padding: 1.5rem;
            margin-top: 2rem;
        }

        .cart-total {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 0;
            border-top: 1px solid var(--gray-200);
        }

        .total-label {
            font-size: 1.125rem;
            font-weight: 600;
            color: var(--dark);
        }

        .total-amount {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
        }

        .cart-actions {
            display: flex;
            justify-content: space-between;
            margin-top: 2rem;
        }

        .empty-cart {
            text-align: center;
            padding: 3rem 0;
        }

        .empty-cart-icon {
            font-size: 3rem;
            color: var(--gray-300);
            margin-bottom: 1rem;
        }

        .empty-cart-message {
            font-size: 1.25rem;
            color: var(--gray-400);
            margin-bottom: 2rem;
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
                <a href="CustomerHomePageServlet" class="nav-link">Home</a>
                <a href="Categories.jsp" class="nav-link">Categories</a>
                <a href="BestsellersServlet" class="nav-link">Bestsellers</a>
                <a href="ShoppingCart.jsp" class="nav-link active">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="9" cy="21" r="1"></circle>
                        <circle cx="20" cy="21" r="1"></circle>
                        <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                    </svg> Cart
                </a>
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
        <div class="cart-container">
            <div class="cart-header">
                <h2 class="cart-title">Your Shopping Cart</h2>
            </div>

            <%
                Order order = (Order) session.getAttribute("order");

                if (order != null && order.getBooks() != null && !order.getBooks().isEmpty()) {
                    // Iterate through the books in the cart
                    for (Book book : order.getBooks()) {
            %>
                <div class="cart-item">
                    <img src="<%= book.getURL() %>" alt="<%= book.getTitle() %>" class="cart-item-image">
                    <div class="cart-item-details">
                        <h3 class="cart-item-title"><%= book.getTitle() %></h3>
                        <p class="cart-item-author">by <%= book.getAuthor() %></p>
                        <p><%= book.getDescription() %></p>
                        <p class="cart-item-price">$<%= book.getPrice() %></p>
                    </div>
                </div>
            <%
                    }
            %>

                <div class="cart-summary">
                    <div class="cart-total">
                        <span class="total-label">Total</span>
                        <span class="total-amount">$<%= order.calculateTotalPrice() %></span>
                    </div>
                </div>

                <div class="cart-actions">
                    <a href="CustomerHomePageServlet" class="btn btn-secondary">Continue Shopping</a>
                    <a href="checkout.jsp" class="btn btn-primary">Proceed to Checkout</a>
                </div>

            <% 
                } else { 
            %>
                <div class="empty-cart">
                    <div class="empty-cart-icon">🛒</div>
                    <p class="empty-cart-message">Your shopping cart is empty.</p>
                    <a href="CustomerHomePageServlet" class="btn btn-primary">Browse Books</a>
                </div>
            <% 
                } 
            %>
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
