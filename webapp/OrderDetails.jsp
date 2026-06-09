<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bookstore.Order" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookstore | Order Details</title>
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

        .btn-confirm {
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: white;
            border: none;
            padding: 1rem 2rem;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: block;
            width: 200px;
            margin: 2rem auto;
            text-align: center;
        }

        .btn-confirm:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.2);
        }

        .thank-you {
            text-align: center;
            margin-top: 3rem;
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
            animation: fadeInUp 0.8s ease-out;
        }

        .thank-you-subtitle {
            text-align: center;
            color: var(--gray-400);
            font-size: 1rem;
            margin-top: 0.5rem;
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
                <a href="ShoppingCart.jsp" class="nav-link">Cart</a>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="order-container">
            <div class="order-header">
                <h2 class="order-title">Order Summary</h2>
                <p class="order-subtitle">Review your order details before confirming</p>
            </div>
            
            <div class="order-details">
                <%
                    Order order = (Order) session.getAttribute("order");
                    if (order != null) {
                %>
                <div class="detail-row">
                    <div class="detail-label">Order Date</div>
                    <div class="detail-value"><%= order.getOrderDate() %></div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Number of Books</div>
                    <div class="detail-value"><%= order.getListOfBooks() %></div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Total Price</div>
                    <div class="detail-value price-value">$<%= order.getTotalPrice() %></div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Shipping Address</div>
                    <div class="detail-value"><%= (order.getShippingAddress() != null ? order.getShippingAddress() : "Not Provided") %></div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">Payment Method</div>
                    <div class="detail-value">Cash on Delivery</div>
                </div>
                <% } else { %>
                <div class="empty-order">
                    <p>Order details are not available. Please try again later.</p>
                </div>
                <% } %>
            </div>

            <form action="ProcessOrder.jsp" method="post">
                <button type="submit" class="btn-confirm">Complete Order</button>
            </form>
            
            <div class="back-link" style="text-align: center; margin-top: 1rem;">
                <a href="checkout.jsp" class="btn btn-secondary">Back to Checkout</a>
            </div>
        </div>
        
        <div class="thank-you">
            Thank you for your purchase!
            <p class="thank-you-subtitle">Your order will be processed shortly</p>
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


