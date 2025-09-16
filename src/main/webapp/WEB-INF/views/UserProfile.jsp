<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: white;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 50%;
            margin: 50px auto;
            padding: 20px;
            background: #f4f4f4;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        h2 {
            text-align: center;
            color: #003366;
        }
        label {
            font-weight: bold;
        }
        input {
            width: 100%;
            padding: 8px;
            margin: 5px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .button-container {
            text-align: center;
            margin-top: 15px;
        }
        button {
            padding: 10px 20px;
            background-color: #003366;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1.2em;
            transition: background-color 0.3s ease;
        }
        button:hover {
            background-color: #ff6347;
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
    <div class="container">
        <h2>User Profile</h2>
        <form action="updateProfile" method="post">
            <label for="id">ID:</label>
            <input type="text" id="id" name="id" value="<%= session.getAttribute("id") %>" readonly>
            
            <label for="accountNo">Account No:</label>
            <input type="text" id="accountNo" name="accountNo" value="<%= session.getAttribute("accountNo") %>" readonly>
            
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<%= session.getAttribute("name") %>">
            
            <label for="dob">Date of Birth:</label>
            <input type="date" id="dob" name="dob" value="<%= session.getAttribute("dob") %>">
            
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<%= session.getAttribute("email") %>">
            
            <label for="address">Address:</label>
            <input type="text" id="address" name="address" value="<%= session.getAttribute("address") %>">
            
            <label for="aadhar">Aadhar No:</label>
            <input type="text" id="aadhar" name="aadhar" value="<%= session.getAttribute("aadhar") %>">
            
            <label for="pan">PAN No:</label>
            <input type="text" id="pan" name="pan" value="<%= session.getAttribute("pan") %>">
            
            <label for="username">Username:</label>
            <input type="text" id="username" name="username" value="<%= session.getAttribute("username") %>">
            
            <label for="password">Password:</label>
            <input type="password" id="password" name="password" value="<%= session.getAttribute("password") %>">
            
            <label for="phone">Phone No:</label>
            <input type="text" id="phone" name="phone" value="<%= session.getAttribute("phone") %>">
            
            <div class="button-container">
                <button type="submit">Update Profile</button>
        <a href="user" class="back-button">Back to Services</a>
            </div>
            
        </form>
    </div>
</body>
</html>
