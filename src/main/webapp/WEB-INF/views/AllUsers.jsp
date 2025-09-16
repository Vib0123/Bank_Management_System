<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page isELIgnored='false' %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Saving Accounts</title>
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
            font-size: 18px;
            text-align: left;
        }
        th, td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        .delete-btn {
            background-color: red;
            color: white;
            border: none;
            padding: 5px 10px;
            cursor: pointer;
        }
        .delete-btn:hover {
            background-color: darkred;
        }
    </style>
</head>
<body>

    <h2>All Saving Accounts</h2>

    <table>
        <tr>
            <th>Account No</th>
            <th>Name</th>
            <th>Email</th>
            <th>Phone No</th>
            <th>Action</th>
        </tr>

        <c:forEach var="account" items="${accounts}">
            <tr>
                <td>${account.accountNo}</td>
                <td>${account.name}</td>
                <td>${account.email}</td>
                <td>${account.phoneNo}</td>
                <td>
                    <form action="deleteSavingAccount" method="post">
                        <input type="hidden" name="accountNo" value="${account.accountNo}">
                        <button type="submit" class="delete-btn">Delete</button>
                    </form>
                </td>
            </tr>
        </c:forEach>

    </table>

</body>
</html>
