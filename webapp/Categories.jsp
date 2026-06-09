<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
    <title>Categories | Bookstore</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .categories-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            padding: 2.5rem;
            margin: 2rem auto;
            max-width: 1000px;
            animation: fadeInUp 0.6s ease-out;
        }
        
        .categories-title {
            font-size: 2rem;
            color: var(--dark);
            margin-bottom: 2rem;
            text-align: center;
        }
        
        .categories-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 1.5rem;
        }
        
        .category-card {
            background: linear-gradient(135deg, #f6f9fe, #ffffff);
            border-radius: 12px;
            padding: 1.5rem;
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            cursor: pointer;
        }
        
        .category-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 20px rgba(0, 0, 0, 0.1);
        }
        
        .category-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            color: var(--primary);
        }
        
        .category-name {
            font-weight: 600;
            color: var(--dark);
            margin-bottom: 0.5rem;
        }
        
        .category-count {
            font-size: 0.875rem;
            color: var(--gray-400);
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
                <a href="Categories.jsp" class="nav-link active">Categories</a>
                <a href="BestsellersServlet" class="nav-link">Bestsellers</a>
                <a href="ShoppingCart.jsp" class="nav-link">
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
        <!-- Categories Content -->
        <div class="categories-container">
            <h1 class="categories-title">Book Categories</h1>
            
            <div class="categories-grid">
                <div class="category-card">
                    <div class="category-icon">📚</div>
                    <h3 class="category-name">Fiction</h3>
                    <p class="category-count">45 books</p>
                </div>
                
                <div class="category-card">
                    <div class="category-icon">🔍</div>
                    <h3 class="category-name">Mystery & Thriller</h3>
                    <p class="category-count">38 books</p>
                </div>
                
                <div class="category-card">
                    <div class="category-icon">💻</div>
                    <h3 class="category-name">Computer Science</h3>
                    <p class="category-count">24 books</p>
                </div>
                
                <div class="category-card">
                    <div class="category-icon">🧪</div>
                    <h3 class="category-name">Science</h3>
                    <p class="category-count">19 books</p>
                </div>
                
                <div class="category-card">
                    <div class="category-icon">🏛️</div>
                    <h3 class="category-name">History</h3>
                    <p class="category-count">32 books</p>
                </div>
                
                <div class="category-card">
                    <div class="category-icon">🌍</div>
                    <h3 class="category-name">Travel</h3>
                    <p class="category-count">27 books</p>
                </div>
                
                <div class="category-card">
                    <div class="category-icon">🧘</div>
                    <h3 class="category-name">Self-Help</h3>
                    <p class="category-count">29 books</p>
                </div>
                
                <div class="category-card">
                    <div class="category-icon">👨‍👩‍👧‍👦</div>
                    <h3 class="category-name">Children's Books</h3>
                    <p class="category-count">42 books</p>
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