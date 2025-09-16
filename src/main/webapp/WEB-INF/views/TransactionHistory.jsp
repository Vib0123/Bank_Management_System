<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.Map" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored='false' %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transaction History</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        header {
            background-color: #003366;
            color: white;
            padding: 15px;
            text-align: center;
            font-size: 24px;
        }
        .container {
            width: 80%;
            margin: 20px auto;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        table, th, td {
            border: 1px solid #ddd;
        }
        th, td {
            padding: 12px;
            text-align: center;
        }
        th {
            background-color: #003366;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        .back-button {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #ff4d4d;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 18px;
        }
        .back-button:hover {
            background-color: #cc0000;
        }
    </style>
</head>
<body>

    <header>Transaction History</header>

    <div class="container">
        <h2>Your Transactions</h2>
        
        <%-- Retrieve accountNo from session --%>
        <c:set var="accountNo" value="${sessionScope.accountNo}" />
        
        <form action="transactionHistory" method="get">
            <label>Account Number:</label>
            <input type="text" name="accountNo" value="${accountNo}" readonly>
            <button type="submit">View Transactions</button>
        </form>
        
        <table>
            <tr>
                <th>Sender</th>
                <th>Receiver</th>
                <th>Amount</th>
                <th>Date</th>
            </tr>
            
            <c:forEach var="transaction" items="${transactionList}">
                <tr>
                    <td>${transaction.senderAccount}</td>
                    <td>${transaction.receiverAccount}</td>
                    <td>${transaction.amount}</td>
                    <td>${transaction.transactionDateTime}</td>
                </tr>
            </c:forEach>
        </table>
        
        <a href="user" class="back-button">Back to Services</a>
    </div>

</body>
</html>
