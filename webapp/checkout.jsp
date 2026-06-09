<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookstore | Checkout</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .checkout-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            width: 100%;
            max-width: 500px;
            padding: 2.5rem;
            text-align: center;
            transform: translateY(0);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            animation: fadeInUp 0.6s ease-out;
            margin: 4rem auto;
        }

        .checkout-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        }

        .checkout-header {
            margin-bottom: 2rem;
        }

        .checkout-title {
            font-size: 1.75rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: var(--dark);
        }

        .checkout-subtitle {
            color: var(--gray-400);
            font-size: 1rem;
            margin-bottom: 2rem;
        }

        .payment-options {
            display: flex;
            flex-direction: column;
            gap: 1rem;
            margin-top: 2rem;
        }

        .payment-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
            padding: 1rem;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            border: none;
            width: 100%;
        }

        .visa-btn {
            background: linear-gradient(135deg, #1A1F71, #6C4A9E);
            color: white;
        }

        .visa-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(26, 31, 113, 0.2);
        }

        .cash-btn {
            background: linear-gradient(135deg, #2D803D, #3BA959);
            color: white;
        }

        .cash-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(45, 128, 61, 0.2);
        }

        .back-to-cart {
            margin-top: 2rem;
            text-align: center;
        }

        .cart-icon {
            position: relative;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.5rem 1rem;
            background-color: rgba(255, 255, 255, 0.1);
            border-radius: 8px;
            transition: all 0.3s ease;
        }
        
        .cart-icon:hover {
            background-color: rgba(255, 255, 255, 0.2);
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
                <a href="ShoppingCart.jsp" class="nav-link cart-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="9" cy="21" r="1"></circle>
                        <circle cx="20" cy="21" r="1"></circle>
                        <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                    </svg>
                    Cart
                </a>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="checkout-container">
            <div class="checkout-header">
                <h2 class="checkout-title">Checkout</h2>
                <p class="checkout-subtitle">Select your payment method</p>
            </div>
            
            <div class="payment-options">
                <form action="VisaInfo.jsp" method="post">
                    <button type="submit" class="payment-btn visa-btn">
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <rect x="1" y="4" width="22" height="16" rx="2" ry="2"></rect>
                            <line x1="1" y1="10" x2="23" y2="10"></line>
                        </svg>
                        Pay with Credit Card
                    </button>
                </form>
                
                <form action="OrderDetails.jsp" method="post">
                    <button type="submit" class="payment-btn cash-btn">
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M2 17h2m4 0h10M6 17V9c0-1.1.9-2 2-2h8a2 2 0 012 2v8"></path>
                            <path d="M6 13h12"></path>
                            <path d="M14 9l-3.5 3.5M10 9l3.5 3.5"></path>
                            <path d="M13 17v4"></path>
                            <path d="M11 17v4"></path>
                        </svg>
                        Pay with Cash on Delivery
                    </button>
                </form>
            </div>
            
            <div class="back-to-cart">
                <a href="ShoppingCart.jsp" class="btn btn-secondary">Back to Cart</a>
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


