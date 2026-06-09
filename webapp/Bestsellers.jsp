<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bookstore.Book" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bestsellers | Bookstore</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .bestsellers-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            padding: 2.5rem;
            margin: 2rem auto;
            max-width: 1000px;
            animation: fadeInUp 0.6s ease-out;
        }
        
        .bestsellers-title {
            font-size: 2rem;
            color: var(--dark);
            margin-bottom: 2rem;
            text-align: center;
        }
        
        .bestseller-item {
            display: flex;
            margin-bottom: 2rem;
            background: linear-gradient(135deg, #f6f9fe, #ffffff);
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .bestseller-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 20px rgba(0, 0, 0, 0.1);
        }
        
        .bestseller-rank {
            display: flex;
            align-items: center;
            justify-content: center;
            min-width: 60px;
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: white;
            font-size: 1.5rem;
            font-weight: 700;
            padding: 1rem;
        }
        
        .bestseller-image {
            width: 120px;
            height: 180px;
            object-fit: cover;
        }
        
        .bestseller-info {
            padding: 1.5rem;
            flex: 1;
        }
        
        .bestseller-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--dark);
            margin-bottom: 0.5rem;
        }
        
        .bestseller-author {
            font-size: 0.875rem;
            color: var(--gray-400);
            margin-bottom: 1rem;
        }
        
        .bestseller-description {
            color: var(--dark);
            margin-bottom: 1rem;
            line-height: 1.6;
        }
        
        .bestseller-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .bestseller-price {
            font-weight: 700;
            color: var(--primary);
            font-size: 1.1rem;
        }
        
        .alert {
            padding: 2rem;
            text-align: center;
            font-size: 1.1rem;
            color: var(--gray-400);
        }
        
        @media (max-width: 768px) {
            .bestseller-item {
                flex-direction: column;
            }
            
            .bestseller-rank {
                min-width: 100%;
                padding: 0.5rem;
            }
            
            .bestseller-image {
                width: 100%;
                height: 200px;
            }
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
        <!-- Bestsellers Content -->
        <div class="bestsellers-container">
            <h1 class="bestsellers-title">Top 5 Bestsellers</h1>
            
            <div class="bestseller-list">
                <% 
                List<Book> bestsellers = (List<Book>) request.getAttribute("bestsellers");
                
                if (bestsellers != null && !bestsellers.isEmpty()) {
                    int rank = 1;
                    for (Book book : bestsellers) {
                %>
                <div class="bestseller-item">
                    <div class="bestseller-rank"><%= rank++ %></div>
                    <img src="<%= book.getURL() %>" alt="<%= book.getTitle() %>" class="bestseller-image">
                    <div class="bestseller-info">
                        <h3 class="bestseller-title"><%= book.getTitle() %></h3>
                        <p class="bestseller-author"><%= book.getAuthor() %></p>
                        <div class="bestseller-meta">
                            <p class="bestseller-price">$<%= String.format("%.2f", book.getPrice()) %></p>
                            <a href="CartServlet?action=add&isbn=<%= book.getISBN() %>" class="btn btn-primary">Add to Cart</a>
                        </div>
                    </div>
                </div>
                <% 
                    }
                } else {
                %>
                <div class="alert">
                    <p>No bestseller data available. Please check back later.</p>
                    <p>
                        <a href="CustomerHomePageServlet" class="btn btn-primary" style="margin-top: 1rem;">Return to Home</a>
                    </p>
                </div>
                <% 
                }
                %>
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