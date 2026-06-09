<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookstore | Book Details</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .book-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            padding: 2rem;
            margin: 2rem auto;
            max-width: 900px;
            animation: fadeInUp 0.6s ease-out;
        }

        .book-header {
            margin-bottom: 2rem;
            text-align: center;
        }

        .book-title {
            font-size: 1.75rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            color: var(--dark);
        }

        .book-details {
            display: flex;
            flex-wrap: wrap;
            gap: 2rem;
            margin-bottom: 2rem;
        }

        .book-image {
            flex: 0 0 300px;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            height: 400px;
            transition: transform 0.3s ease;
        }

        .book-image:hover {
            transform: scale(1.02);
        }

        .book-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .book-info {
            flex: 1;
            min-width: 300px;
        }

        .info-row {
            display: flex;
            margin-bottom: 1rem;
            border-bottom: 1px solid var(--gray-200);
            padding-bottom: 0.75rem;
        }

        .info-label {
            flex: 0 0 120px;
            font-weight: 600;
            color: var(--dark);
        }

        .info-value {
            flex: 1;
            color: var(--gray-400);
        }

        .price-value {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
        }

        .book-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 1rem;
            margin-top: 2rem;
            justify-content: center;
        }

        .btn-add-cart {
            background: #6366F1;
            color: white;
            border: none;
            padding: 0.875rem 1.5rem;
            border-radius: 8px;
            font-size: 0.9375rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            width: 200px;
            text-align: center;
        }

        .btn-add-cart:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.2);
        }

        .btn-view-cart {
            border: 2px solid #FFEE00;
            background: white;
            color: #333;
            padding: 0.875rem 1.5rem;
            border-radius: 8px;
            font-size: 0.9375rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            width: 200px;
            text-align: center;
        }

        .btn-view-cart:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(255, 238, 0, 0.2);
        }

        @media (max-width: 768px) {
            .book-details {
                flex-direction: column;
            }
            
            .book-image {
                margin: 0 auto;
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
        <div class="book-container">
            <div class="book-header">
                <h2 class="book-title">${title}</h2>
            </div>
            
            <div class="book-details">
                <div class="book-image">
                    <img src="${URL}" alt="${title}">
                </div>
                
                <div class="book-info">
                    <div class="info-row">
                        <div class="info-label">Author</div>
                        <div class="info-value">${author}</div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Description</div>
                        <div class="info-value">${description}</div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Genre</div>
                        <div class="info-value">${genre}</div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Price</div>
                        <div class="info-value price-value">$${price}</div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Stock</div>
                        <div class="info-value">${stockQuantity} available</div>
                    </div>
                    <div class="info-row">
                        <div class="info-label">Rating</div>
                        <div class="info-value">
                            <div class="stars">
                                ${rating} / 5
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="book-actions">
                <form action="AddToCartServlet" method="post">
                    <input type="hidden" name="title" value="${title}">
                    <button type="submit" class="btn-add-cart">Add To Cart</button>
                </form>
                
                <a href="CustomerHomePageServlet" class="btn-view-cart">Back to Home</a>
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


