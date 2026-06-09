<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.bookstore.Book, com.bookstore.Order, java.util.ArrayList, java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.ResultSet" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Test Order Confirmation Process</title>
    <link rel="icon" type="image/png" href="images/logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        .test-container {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            padding: 2rem;
            margin: 2rem auto;
            max-width: 800px;
        }
        
        .book-item {
            display: flex;
            padding: 1rem;
            margin-bottom: 1rem;
            border: 1px solid #eee;
            border-radius: 8px;
        }
        
        .book-image {
            width: 100px;
            height: 140px;
            object-fit: cover;
            margin-right: 1rem;
        }
        
        .book-details {
            flex: 1;
        }
        
        .test-button {
            background: purple;
            color: white;
            border: none;
            padding: 1rem 2rem;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            margin-top: 1rem;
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
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="test-container">
            <h1>Test Order Confirmation Process</h1>
            
            <%
                // Create a test order
                Order order = new Order();
                ArrayList<Book> testBooks = new ArrayList<>();
                StringBuilder isbnList = new StringBuilder();
                
                try {
                    // Connect to database to get some books
                    Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
                    Connection con = DriverManager.getConnection("jdbc:derby:C:/Users/HP/BookStoreProject/db/CCIT2;create=true");
                    
                    // Get 2 sample books from the database
                    PreparedStatement pst = con.prepareStatement("SELECT * FROM Book WHERE StockQuantity > 0 FETCH FIRST 2 ROWS ONLY");
                    ResultSet rs = pst.executeQuery();
                    
                    while (rs.next()) {
                        int isbn = rs.getInt("ISBN");
                        String title = rs.getString("Title");
                        String author = rs.getString("Author");
                        String description = rs.getString("Description");
                        int price = rs.getInt("Price");
                        int stockQuantity = rs.getInt("StockQuantity");
                        String category = rs.getString("Category");
                        String url = rs.getString("URL");
                        
                        Book book = new Book(isbn, title, author, description, price, stockQuantity, category, url);
                        testBooks.add(book);
                        order.addBookToOrder(book);
                        
                        // Add ISBN to list for verification page
                        if (isbnList.length() > 0) {
                            isbnList.append(",");
                        }
                        isbnList.append(isbn);
                    }
                    
                    rs.close();
                    pst.close();
                    con.close();
                } catch (Exception e) {
                    out.println("<p>Error: " + e.getMessage() + "</p>");
                }
                
                // Set shipping address and store in session
                order.setShippingAddress("123 Test Street, Test City");
                session.setAttribute("username", "testuser");
                session.setAttribute("order", order);
                
                // Store the ISBN list in session for the verification page
                session.setAttribute("test_isbns", isbnList.toString());
            %>
            
            <h2>Test Order Created</h2>
            <p>Books in test order: <%= testBooks.size() %></p>
            <p>Total price: $<%= order.calculateTotalPrice() %></p>
            <p>ISBNs for verification: <%= isbnList.toString() %></p>
            
            <div class="books-container">
                <h3>Books in Test Order:</h3>
                <% for (Book book : testBooks) { %>
                    <div class="book-item">
                        <img src="<%= book.getURL() %>" alt="<%= book.getTitle() %>" class="book-image">
                        <div class="book-details">
                            <h4><%= book.getTitle() %></h4>
                            <p>Author: <%= book.getAuthor() %></p>
                            <p>ISBN: <%= book.getISBN() %></p>
                            <p>Current Stock: <%= book.getStockQuantity() %></p>
                            <p>Price: $<%= book.getPrice() %></p>
                        </div>
                    </div>
                <% } %>
            </div>
            
            <h3>Testing Process:</h3>
            <ol>
                <li>Click "Process Order Now" to execute the order confirmation process</li>
                <li>After confirmation page appears, click "Verify Results" to check if:
                    <ul>
                        <li>Stock quantities were updated</li>
                        <li>Cart was cleared</li>
                        <li>Order was recorded</li>
                    </ul>
                </li>
            </ol>
            
            <div style="display: flex; gap: 10px;">
                <form action="ProcessOrder.jsp" method="post">
                    <button type="submit" class="test-button">Process Order Now</button>
                </form>
                
                <a href="VerifyOrderResult.jsp?isbns=<%= isbnList.toString() %>" class="btn btn-secondary" style="margin-top: 1rem;">
                    Verify Results
                </a>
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