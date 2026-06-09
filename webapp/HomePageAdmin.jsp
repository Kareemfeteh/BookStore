<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Prevent caching of the page
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setHeader("Expires", "0"); // Proxies
    
    // Check if admin is logged in, redirect to login page if not
    HttpSession adminSession = request.getSession(false);
    if (adminSession == null || adminSession.getAttribute("admin") == null) {
        response.sendRedirect("AdminOrCustomer.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookstore | Admin Dashboard</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .admin-dashboard {
            max-width: 1100px;
            margin: 2rem auto 4rem;
            padding: 0 1rem;
        }
        
        .admin-header {
            text-align: center;
            margin-bottom: 2.5rem;
            animation: fadeInUp 0.6s ease-out;
        }
        
        .admin-title {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            color: var(--dark);
            background: linear-gradient(90deg, var(--primary), var(--primary-light));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .admin-subtitle {
            color: var(--gray-400);
            font-size: 1.1rem;
            margin-bottom: 1rem;
        }
        
        .admin-panels {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }
        
        .admin-panel {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            padding: 2rem;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            animation: fadeInUp 0.6s ease-out;
        }
        
        .admin-panel:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        }
        
        .panel-header {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 1.5rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid var(--gray-200);
        }
        
        .panel-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
        }
        
        .panel-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--dark);
            margin: 0;
        }
        
        .form-group {
            margin-bottom: 1.25rem;
        }
        
        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--gray-500);
        }
        
        .form-input {
            width: 100%;
            padding: 0.875rem;
            border: 1px solid var(--gray-200);
            border-radius: 8px;
            font-size: 0.95rem;
            transition: border-color 0.3s, box-shadow 0.3s;
        }
        
        .form-input:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
            outline: none;
        }
        
        .btn-admin {
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: white;
            border: none;
            padding: 0.875rem;
            border-radius: 8px;
            font-size: 0.95rem;
            font-weight: 600;
            width: 100%;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .btn-admin:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.2);
        }
        
        .logout-section {
            text-align: center;
            margin-top: 2.5rem;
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
                <a href="HomePageAdmin.jsp" class="nav-link active">Dashboard</a>
                <a href="AdminOrders.jsp" class="nav-link">Orders</a>
                <a href="admin/email-admin.jsp" class="nav-link">Email</a>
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

    <div class="admin-dashboard">
        <div class="admin-header">
            <h2 class="admin-title">Admin Dashboard</h2>
            <p class="admin-subtitle">Manage your bookstore inventory and orders</p>
        </div>
        
        <div class="admin-panels">
            <!-- Add Book Panel -->
            <div class="admin-panel">
                <div class="panel-header">
                    <div class="panel-icon">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M12 5v14M5 12h14"/>
                        </svg>
                    </div>
                    <h3 class="panel-title">Add New Book</h3>
                </div>
                
                <form action="AddBook" method="post">
                    <div class="form-group">
                        <label class="form-label" for="title">Title</label>
                        <input type="text" id="title" name="Title" class="form-input" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="author">Author</label>
                        <input type="text" id="author" name="Author" class="form-input" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="genre">Genre</label>
                        <input type="text" id="genre" name="Genre" class="form-input" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="description">Description</label>
                        <input type="text" id="description" name="Description" class="form-input" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="isbn">ISBN</label>
                        <input type="text" id="isbn" name="ISBN_input" class="form-input" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="stock">Stock Quantity</label>
                        <input type="text" id="stock" name="stockQuantity_input" class="form-input" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="price">Price</label>
                        <input type="text" id="price" name="price_input" class="form-input" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="rating">Rating</label>
                        <input type="text" id="rating" name="rating_input" class="form-input" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="url">Image URL</label>
                        <input type="text" id="url" name="URL" class="form-input" required>
                    </div>
                    
                    <button type="submit" class="btn-admin">Add Book</button>
                </form>
            </div>
            
            <!-- Update and Delete Panel -->
            <div class="admin-panel">
                <div class="panel-header">
                    <div class="panel-icon">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/>
                            <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/>
                        </svg>
                    </div>
                    <h3 class="panel-title">Manage Books</h3>
                </div>
                
                <form action="UpdateBook" method="post" style="margin-bottom: 2rem;">
                    <h4 style="margin-top: 0; color: var(--gray-500);">Update Book Price</h4>
                    <div class="form-group">
                        <label class="form-label" for="update-isbn">ISBN</label>
                        <input type="text" id="update-isbn" name="ISBN_input" class="form-input" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="update-price">New Price</label>
                        <input type="text" id="update-price" name="price_input" class="form-input" required>
                    </div>
                    
                    <button type="submit" class="btn-admin">Update Price</button>
                </form>
                
                <form action="DeleteBook" method="post">
                    <h4 style="margin-top: 0; color: var(--gray-500);">Remove Book</h4>
                    <div class="form-group">
                        <label class="form-label" for="delete-isbn">ISBN</label>
                        <input type="text" id="delete-isbn" name="ISBN_input" class="form-input" required>
                    </div>
                    
                    <button type="submit" class="btn-admin" style="background: linear-gradient(135deg, #ef4444, #f87171);">Delete Book</button>
                </form>
            </div>
            
            <!-- Orders Panel -->
            <div class="admin-panel">
                <div class="panel-header">
                    <div class="panel-icon">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"/>
                        </svg>
                    </div>
                    <h3 class="panel-title">Order Management</h3>
                </div>
                
                <form action="AdminDisplayOrder" method="post">
                    <div class="form-group">
                        <label class="form-label" for="order-id">Order ID</label>
                        <input type="text" id="order-id" name="OrderID" class="form-input" required>
                    </div>
                    
                    <button type="submit" class="btn-admin">View Order Details</button>
                </form>
            </div>
            
            <!-- Email Management Panel -->
            <div class="admin-panel">
                <div class="panel-header">
                    <div class="panel-icon">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
                            <polyline points="22,6 12,13 2,6"></polyline>
                        </svg>
                    </div>
                    <h3 class="panel-title">Email Management</h3>
                </div>
                
                <div style="text-align: center; margin-bottom: 1.5rem;">
                    <p style="color: var(--gray-500); margin-bottom: 1rem;">Manage order confirmation emails and view their status.</p>
                    <a href="admin/email-admin.jsp" class="btn-admin" style="display: inline-block; text-decoration: none;">View All Emails</a>
                </div>
                
                <div style="text-align: center;">
                    <a href="EmailProcessor" class="btn-admin" style="display: inline-block; text-decoration: none; background: linear-gradient(135deg, #059669, #10b981);">Process Pending Emails</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer Section -->
    <footer class="footer">
        <div class="container footer-content">
            <p>&copy; 2025 Bookstore</p>
            <div class="footer-links">
                <a href="#" class="footer-link">About Us</a>
                <a href="#" class="footer-link">Privacy Policy</a>
                <a href="#" class="footer-link">Contact Us</a>
            </div>
        </div>
    </footer>
</body>
</html>


