<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="bank.Model.SavingAccount" %>
<%@ page import="java.time.LocalDate" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>State Bank of Pune - Savings Account Form</title>
  
  <style>
    /* General Page Styling */
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(to right, #007bff, #00c6ff);
        margin: 0;
        padding: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        height: 100vh;
    }

    /* Outer Container */
    .form-container {
        background: white;
        width: 500px; /* Increased Width */
        height: 550px; /* Fixed Height */
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);
        text-align: center;
        overflow: hidden;
        display: flex;
        flex-direction: column;
    }

    /* Scrollable Form */
    .scrollable-form {
        flex-grow: 1;
        overflow-y: auto; /* Vertical Scroll Only */
        overflow-x: hidden; /* No Horizontal Scroll */
        padding-right: 10px;
    }

    /* Header Styling */
    .header h3 {
        margin: 0;
        color: #007bff;
        font-size: 22px;
    }

    .header p {
        font-size: 14px;
        color: #555;
    }

    /* Form Styling */
    .savings-form {
        margin-top: 10px;
    }

    .savings-form h4 {
        color: #333;
        margin-bottom: 15px;
    }

    /* Form Fields */
    .form-group {
        text-align: left;
        margin-bottom: 12px;
    }

    label {
        font-weight: bold;
        font-size: 14px;
        color: #444;
    }

    input, textarea {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 14px;
        transition: 0.3s;
    }

    input:focus, textarea:focus {
        border-color: #007bff;
        outline: none;
    }

    /* Button Styling */
    .btn {
        width: 100%;
        padding: 10px;
        background: #007bff;
        color: white;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
        margin-top: 10px;
    }

    .btn:hover {
        background: #0056b3;
    }

    /* Scrollbar Styling */
    .scrollable-form::-webkit-scrollbar {
        width: 6px;
    }

    .scrollable-form::-webkit-scrollbar-track {
        background: #f1f1f1;
        border-radius: 10px;
    }

    .scrollable-form::-webkit-scrollbar-thumb {
        background: #007bff;
        border-radius: 10px;
    }
  </style>
</head>
<body>
  <div class="form-container">
    <div class="header">
      <h3>State Bank of Pune</h3>
      <p>Secure Your Future with a Savings Account!!!</p>
    </div>

    
    <div class="scrollable-form">
      <form class="savings-form" action="register" method="post">
        <h4>Apply for Savings Account</h4>
        
        <div class="form-group">
          <label for="name">Full Name (Starting with Last Name)</label>
          <input type="text" id="name" name="name" placeholder="Enter your full name" required>
        </div>
        
        <div class="form-group">
          <label for="dob">Date of Birth</label>
          <input type="date" id="dob" name="dob" required>
        </div>
        
        <div class="form-group">
          <label for="email">Email Address</label>
          <input type="email" id="email" name="email" placeholder="Enter your email" required>
        </div>
        
        <div class="form-group">
          <label for="phone">Phone Number</label>
          <input type="text" id="phone" name="phone" placeholder="Enter your phone number" required>
        </div>
        
        <div class="form-group">
          <label for="address">Address</label>
          <textarea id="address" name="address" placeholder="Enter your address" rows="3" required></textarea>
        </div>
        
        <div class="form-group">
          <label for="pan">PAN Number</label>
          <input type="text" id="pan" name="pan" placeholder="Enter your PAN number" required>
        </div>
        
        <div class="form-group">
          <label for="aadhar">Aadhar Number</label>
          <input type="text" id="aadhar" name="aadhar" placeholder="Enter your Aadhar number" required>
        </div>
        
        <div class="form-group">
          <label for="username">Username</label>
          <input type="text" id="username" name="username" placeholder="Enter Username" required>
        </div>
        
        <div class="form-group">
          <label for="password">Password</label>
          <input type="password" id="password" name="password" placeholder="Enter your password" required>
        </div>
        
        <button type="submit" class="btn">Submit</button>
      </form>
    </div>
  </div>
</body>
</html>
