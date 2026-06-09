<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us | Bookstore</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .about-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            padding: 2.5rem;
            margin: 2rem auto;
            max-width: 800px;
            animation: fadeInUp 0.6s ease-out;
        }
        
        .about-title {
            font-size: 2rem;
            color: var(--dark);
            margin-bottom: 1.5rem;
            text-align: center;
        }
        
        .about-content {
            line-height: 1.8;
            color: var(--dark);
        }
        
        .team-section {
            margin-top: 3rem;
        }
        
        .team-title {
            font-size: 1.5rem;
            color: var(--dark);
            margin-bottom: 1.5rem;
            text-align: center;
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
        <!-- About Us Content -->
        <div class="about-container">
            <h1 class="about-title">About Us</h1>
            
            <div class="about-content">
                <p>Welcome to Bookstore, your premier destination for books of all genres and formats. Since our establishment, we have been dedicated to providing readers with access to a vast collection of literature, from bestsellers to classics and everything in between.</p>
                
                <p>Our mission is to foster a love for reading by making books accessible, affordable, and enjoyable for everyone. We believe that books have the power to educate, inspire, and transform lives.</p>
                
                <p>At Bookstore, we carefully curate our collection to ensure that our customers have access to high-quality books from diverse authors and publishers. Whether you're looking for fiction, non-fiction, academic textbooks, or children's literature, we have something for everyone.</p>
                
                <div class="team-section">
                    <h2 class="team-title">Our Team</h2>
                    <p>Our team consists of passionate book lovers who are committed to providing you with the best book shopping experience possible. From our knowledgeable customer service representatives to our efficient shipping department, every member of our team works tirelessly to ensure that you receive the books you love promptly and in perfect condition.</p>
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