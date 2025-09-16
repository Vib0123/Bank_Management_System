<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Check Balance - State Bank of Pune</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #8a2be2, #4b0082);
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
        .form-container {
            background: #ffffff;
            color: #000;
            border-radius: 15px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.2);
            width: 400px;
            max-width: 90%;
            padding: 20px;
        }
        .form-container h2 {
            margin: 0 0 15px;
            font-size: 1.5rem;
            color: #8a2be2;
            text-align: center;
        }
        .submit-btn {
            background-color: #8a2be2;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1rem;
        }
        .submit-btn:hover {
            background-color: #6a1bbd;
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
        /* Modal Styling */
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.4);
        }
        .modal-content {
            background-color: white;
            color: black;
            margin: 15% auto;
            padding: 20px;
            border-radius: 10px;
            width: 350px;
            text-align: center;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);
        }
        .close {
            color: red;
            font-size: 20px;
            float: right;
            cursor: pointer;
        }
        .close:hover {
            color: darkred;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="form-container">
            <h2>Check Account Balance</h2>

            <%-- Fetch Account Number from Session --%>
            <%
                String accountNo = (String) session.getAttribute("accountNo");
                Double balance = (Double) request.getAttribute("balance");
            %>

            <% if (accountNo != null) { %>
                <form id="balanceForm" action="showBalance" method="post">
                    <input type="hidden" name="accountNo" value="<%= accountNo %>">
                    <p><strong>Account Number:</strong> <%= accountNo %></p>
                    <button type="submit" class="submit-btn">Show Balance</button>
                </form>
            <% } else { %>
                <p style="color: red;">Session expired. Please log in again.</p>
                <a href="login.jsp" class="back-link">Go to Login</a>
            <% } %>

            <a href="index.html" class="back-link">Back to Dashboard</a>
        </div>
    </div>

    <%-- Modal for Balance --%>
    <% if (balance != null) { %>
        <div id="balanceModal" class="modal">
            <div class="modal-content">
                <span class="close" onclick="closeModal()">&times;</span>
                <h3>Account Balance</h3>
                <p>Your Current Balance: <strong>₹<%= balance %></strong></p>
            </div>
        </div>

        <script>
            // Show modal when balance is available
            window.onload = function() {
                document.getElementById("balanceModal").style.display = "block";
            }

            function closeModal() {
                document.getElementById("balanceModal").style.display = "none";
            }
        </script>
    <% } %>

</body>
</html>
