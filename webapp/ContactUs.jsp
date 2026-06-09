<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us | Bookstore</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .contact-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            padding: 2.5rem;
            margin: 2rem auto;
            max-width: 800px;
            animation: fadeInUp 0.6s ease-out;
        }
        
        .contact-title {
            font-size: 2rem;
            color: var(--dark);
            margin-bottom: 1.5rem;
            text-align: center;
        }
        
        .contact-content {
            line-height: 1.8;
            color: var(--dark);
        }
        
        .contact-form {
            margin-top: 2rem;
        }
        
        .contact-info {
            display: flex;
            flex-wrap: wrap;
            gap: 2rem;
            margin-top: 2rem;
        }
        
        .info-item {
            flex: 1;
            min-width: 200px;
        }
        
        .info-title {
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--dark);
            margin-bottom: 0.5rem;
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
        <!-- Contact Us Content -->
        <div class="contact-container">
            <h1 class="contact-title">Contact Us</h1>
            
            <div class="contact-content">
                <p>We're here to help! If you have any questions, suggestions, or concerns, please don't hesitate to get in touch with us. Our customer service team is available Monday through Friday, 9:00 AM to 5:00 PM.</p>
                
                <div class="contact-form">
                    <form action="#" method="post">
                        <div class="form-group">
                            <label for="name">Your Name</label>
                            <input type="text" id="name" name="name" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="email">Email Address</label>
                            <input type="email" id="email" name="email" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="subject">Subject</label>
                            <input type="text" id="subject" name="subject" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="message">Message</label>
                            <textarea id="message" name="message" rows="5" style="width: 100%; padding: 0.875rem 1rem; border: 1px solid var(--gray-200); border-radius: 8px; font-size: 0.9375rem;" required></textarea>
                        </div>
                        
                        <button type="submit" class="btn btn-primary" style="width: 100%;">Send Message</button>
                    </form>
                </div>
                
                <div class="contact-info">
                    <div class="info-item">
                        <h3 class="info-title">Email Us</h3>
                        <p>support@bookstore.com</p>
                    </div>
                    
                    <div class="info-item">
                        <h3 class="info-title">Call Us</h3>
                        <p>+1 (555) 123-4567</p>
                    </div>
                    
                    <div class="info-item">
                        <h3 class="info-title">Visit Us</h3>
                        <p>123 Book Street<br>Reading, CA 98765<br>United States</p>
                    </div>
                </div>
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