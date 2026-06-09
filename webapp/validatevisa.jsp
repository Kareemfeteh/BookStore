<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Validate Payment Information</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="images/logo.png">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/styles.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 0;
            color: #333;
        }

        header {
            background-color: #343a40;
            color: white;
            padding: 10px 20px;
            text-align: center;
        }

        h1 {
            text-align: center;
            margin-top: 30px;
            color: #333;
        }

        .form-container {
            max-width: 600px;
            margin: 30px auto;
            padding: 20px;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .form-container label {
            font-size: 16px;
            color: #555;
            display: block;
            margin-bottom: 10px;
        }

        .form-container input[type="text"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
        }

        .form-container input[type="submit"] {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .form-container input[type="submit"]:hover {
            background-color: #0056b3;
        }

        .form-container p {
            text-align: center;
            color: #888;
        }
        
        .error-message {
            color: red;
            text-align: center;
        }
    </style>
</head>
<body>

    <header>
        <h1>Bookstore Payment</h1>
    </header>

    <div class="form-container">
        <h2>Enter Payment Information</h2>

        <!-- Form is only displayed when there's no error -->
        <form action="validatevisa.jsp" method="post">
            <label for="cardNo">Card Number:</label>
            <input type="text" id="cardNo" name="cardNo" required>

            <label for="cvv">CVV:</label>
            <input type="text" id="cvv" name="cvv" required>

            <input type="submit" name="submit" value="Submit Payment">
        </form>

        <%
            // Retrieve parameters from the form submission
            String cardnumber = request.getParameter("cardNo");
            String cvvRaw = request.getParameter("cvv");

            // If form is submitted, validate the input
            if (cardnumber != null && cvvRaw != null) {
                // Validate if card number and CVV are numeric
                if (!cardnumber.matches("\\d+") || !cvvRaw.matches("\\d+")) {
                    out.print("<p class='error-message'>Invalid input format. Please enter numeric values for card number and CVV.</p>");
                } else {
                    try {
                        // Parse the card number and CVV as long and integer
                        long cardNumber = Long.parseLong(cardnumber);
                        int cvv = Integer.parseInt(cvvRaw);

                        // Validate the card number length (16 digits)
                        if (cardnumber.length() != 16) {
                            out.print("<p class='error-message'>Invalid Card Number. Please enter a 16-digit card number.</p>");
                        }
                        // Validate the CVV length (3 digits)
                        else if (cvvRaw.length() != 3) {
                            out.print("<p class='error-message'>Invalid CVV. Please enter a 3-digit CVV.</p>");
                        } else {
                            // If everything is valid, forward to the next page
                            %>
                            <jsp:forward page="OrderDetails.jsp"></jsp:forward>
                            <%
                        }
                    } catch (NumberFormatException e) {
                        // Handle invalid number format error
                        out.print("<p class='error-message'>Invalid input format. Please enter valid numeric values for card number and CVV.</p>");
                    }
                }
            }
        %>

    </div>

</body>
</html>



