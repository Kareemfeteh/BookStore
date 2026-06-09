<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Prevent caching of the page
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
    response.setHeader("Pragma", "no-cache"); // HTTP 1.0
    response.setHeader("Expires", "0"); // Proxies
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookstore | Select User Role</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="icon" type="image/png" href="images/logo.png">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        body {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: linear-gradient(135deg, #f9fafb 0%, #f3f4f6 100%);
        }

        .main-content {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .role-container {
            background: white;
            border-radius: 24px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.08);
            width: 100%;
            max-width: 480px;
            padding: 3.5rem 2.5rem;
            margin: 2rem auto;
            text-align: center;
            animation: fadeInUp 0.8s ease-out;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .role-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.12);
        }

        .role-header {
            margin-bottom: 3.5rem;
        }

        .logo-image {
            width: 120px;
            height: 120px;
            margin: 0 auto 1.5rem;
            filter: drop-shadow(0 10px 15px rgba(79, 70, 229, 0.2));
            animation: float 6s ease-in-out infinite;
            transition: transform 0.5s ease;
        }

        .logo-image:hover {
            transform: scale(1.05) rotate(5deg);
        }

        @keyframes float {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
            100% { transform: translateY(0px); }
        }

        .role-title {
            font-size: 2.25rem;
            font-weight: 800;
            margin-bottom: 1rem;
            color: var(--dark);
            background: linear-gradient(90deg, var(--primary), var(--primary-light));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            letter-spacing: -0.025em;
        }

        .role-subtitle {
            color: var(--gray-400);
            font-size: 1.125rem;
            margin-bottom: 1rem;
            max-width: 80%;
            margin-left: auto;
            margin-right: auto;
        }

        .role-options {
            display: flex;
            flex-direction: column;
            gap: 1.75rem;
        }

        .role-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1rem;
            padding: 1.375rem;
            border-radius: 14px;
            font-size: 1.125rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            border: none;
            text-align: center;
            width: 100%;
        }

        .customer-btn {
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: white;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.25);
        }

        .customer-btn:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(79, 70, 229, 0.3);
        }

        .admin-btn {
            background: linear-gradient(135deg, var(--dark), #374151);
            color: white;
            box-shadow: 0 4px 12px rgba(31, 41, 55, 0.2);
        }

        .admin-btn:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(31, 41, 55, 0.25);
        }

        .btn-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 26px;
            height: 26px;
            background-color: rgba(255, 255, 255, 0.2);
            border-radius: 8px;
            padding: 5px;
        }

        .footer {
            margin-top: auto;
            background-color: white;
            box-shadow: 0 -5px 15px rgba(0, 0, 0, 0.03);
        }
    </style>
</head>
<body>
    <div class="main-content">
        <div class="container">
            <div class="role-container">
                <div class="role-header">
                    <img src="images/logo.png" alt="Bookstore Logo" class="logo-image">
                    <h1 class="role-title">Welcome to Bookstore</h1>
                    <p class="role-subtitle">Choose how you would like to access our system</p>
                </div>
                
                <div class="role-options">
                    <form action="Login.jsp" method="post">
                        <button type="submit" class="role-btn customer-btn">
                            <div class="btn-icon">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                                    <circle cx="12" cy="7" r="4"></circle>
                                </svg>
                            </div>
                            Continue as Customer
                        </button>
                    </form>
                    
                    <form action="LoginAdmin.jsp" method="post">
                        <button type="submit" class="role-btn admin-btn">
                            <div class="btn-icon">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                                    <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                                </svg>
                            </div>
                            Login as Administrator
                        </button>
                    </form>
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


