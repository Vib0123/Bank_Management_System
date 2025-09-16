<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transfer - State Bank of Pune</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #1e90ff, #00bfff);
            color: #fff;
        }
        .container {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            text-align: center;
            padding: 20px;
        }
        .header h1 {
            font-size: 2.5rem;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.6);
        }
        .form-container {
            background: #ffffff;
            color: #000;
            border-radius: 15px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
            width: 400px;
            max-width: 90%;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 15px;
            text-align: left;
        }
        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
        }
        .form-group input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1rem;
        }
        .form-group button {
            width: 100%;
            padding: 10px;
            background: #1e90ff;
            border: none;
            border-radius: 5px;
            color: white;
            font-size: 1rem;
            font-weight: bold;
            cursor: pointer;
        }
        .form-group button:hover {
            background: #4682b4;
        }
        .back-link {
            margin-top: 15px;
            display: inline-block;
            color: white;
            text-decoration: none;
            font-size: 0.9rem;
        }
        .back-link:hover {
            text-decoration: underline;
        }
        .message {
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 10px;
            font-weight: bold;
        }
        
        .success { background-color: #28a745; color: white; }
        .error { background-color: #dc3545; color: white; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>State Bank of Pune</h1>
            <p>Secure Money Transfer</p>
        </div>

        <div class="form-container">
            <h2>Transfer Funds</h2>
            <% 
                HttpSession sessionObj = request.getSession(false);
                String userAccountNo = (sessionObj != null) ? (String) sessionObj.getAttribute("accountNo") : "";
                String successMessage = (String) request.getAttribute("success");
                String errorMessage = (String) request.getAttribute("error");
            %>

            <% if (successMessage != null) { %>
                <div class="message success"><%= successMessage %></div>
            <% } %>

            <% if (errorMessage != null) { %>
                <div class="message error"><%= errorMessage %></div>
            <% } %>

            <form action="<%= request.getContextPath() %>/transfer" method="POST">
                <div class="form-group">
                    <label for="sender-account">Your Account Number:</label>
                    <input type="text" id="sender-account" name="sender-account" value="<%= userAccountNo %>" readonly>
                </div>
                
                <div class="form-group">
                    <label for="recipient-account">Recipient Account Number:</label>
                    <input type="text" id="recipient-account" name="recipient-account" placeholder="Enter recipient account number" required>
                </div>

                <div class="form-group">
                    <label for="amount">Amount:</label>
                    <input type="number" id="amount" name="amount" placeholder="Enter amount" required>
                </div>

                <div class="form-group">
                    <button type="submit">Transfer Now</button>
                </div>
            </form>

            <a href="index.html" class="back-link">Back to Dashboard</a>
        </div>
    </div>
</body>
</html>
