<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Privacy Policy | Bookstore</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .privacy-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            padding: 2.5rem;
            margin: 2rem auto;
            max-width: 800px;
            animation: fadeInUp 0.6s ease-out;
        }
        
        .privacy-title {
            font-size: 2rem;
            color: var(--dark);
            margin-bottom: 1.5rem;
            text-align: center;
        }
        
        .privacy-content {
            line-height: 1.8;
            color: var(--dark);
        }
        
        .section-title {
            font-size: 1.3rem;
            color: var(--dark);
            margin: 2rem 0 1rem;
            font-weight: 600;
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
                <a href="ShoppingCart.jsp" class="nav-link">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="9" cy="21" r="1"></circle>
                        <circle cx="20" cy="21" r="1"></circle>
                        <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                    </svg> Cart
                </a>
            </nav>
        </div>
    </header>

    <div class="container">
        <!-- Privacy Policy Content -->
        <div class="privacy-container">
            <h1 class="privacy-title">Privacy Policy</h1>
            
            <div class="privacy-content">
                <p>At Bookstore, we value your privacy and are committed to protecting your personal information. This Privacy Policy outlines how we collect, use, and safeguard your data when you use our website.</p>
                
                <h2 class="section-title">Information We Collect</h2>
                <p>We collect personal information such as your name, email address, shipping address, and payment details when you create an account or place an order. We also collect browsing data and cookies to enhance your shopping experience.</p>
                
                <h2 class="section-title">How We Use Your Information</h2>
                <p>We use your information to process orders, provide customer support, improve our services, and send you relevant updates and promotions. We do not sell or share your personal information with third parties except as necessary to provide our services.</p>
                
                <h2 class="section-title">Data Security</h2>
                <p>We implement appropriate security measures to protect your personal information against unauthorized access, alteration, disclosure, or destruction. Your payment information is encrypted and processed securely.</p>
                
                <h2 class="section-title">Your Rights</h2>
                <p>You have the right to access, correct, or delete your personal information. You can manage your preferences for receiving communications from us and opt out of marketing emails at any time.</p>
                
                <h2 class="section-title">Changes to This Policy</h2>
                <p>We may update this Privacy Policy periodically to reflect changes in our practices or legal requirements. We will notify you of any significant changes through our website or by email.</p>
                
                <p style="margin-top: 2rem;">If you have any questions about our Privacy Policy, please contact us through our Contact Us page.</p>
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