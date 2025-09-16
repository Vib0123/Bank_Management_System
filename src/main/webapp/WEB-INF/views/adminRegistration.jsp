<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>State Bank of Pune - Savings Account Form</title>
  <link rel="stylesheet" href="SavingAccount.css">
  <style>
  
  /* General Reset */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
  }
  
  body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(to right, #2193b0, #6dd5ed);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    color: #333;
    padding-top: 150px; 

  }
  
  .form-container {
    background: #fff;
    border-radius: 10px;
    box-shadow: 0 5px 20px rgba(0, 0, 0, 0.2);
    max-width: 500px;
    width: 90%;
    padding: 30px;
    text-align: center;
  }
  
  .header h1 {
    font-size: 2rem;
    color: #2193b0;
    margin-bottom: 10px;
  }
  
  .header p {
    font-size: 1rem;
    color: #666;
    margin-bottom: 20px;
  }
  
  .savings-form h2 {
    font-size: 1.8rem;
    color: #333;
    margin-bottom: 20px;
  }
  
  .form-group {
    margin-bottom: 15px;
    text-align: left;
  }
  
  .form-group label {
    display: block;
    font-size: 0.9rem;
    margin-bottom: 5px;
    color: #555;
  }
  
  .form-group input,
  .form-group select,
  .form-group textarea {
    width: 100%;
    padding: 10px;
    font-size: 1rem;
    border: 1px solid #ccc;
    border-radius: 5px;
    outline: none;
  }
  
  .form-group input:focus,
  .form-group select:focus,
  .form-group textarea:focus {
    border-color: #2193b0;
    box-shadow: 0 0 5px rgba(33, 147, 176, 0.5);
  }
  
  .form-group select {
    background: #f9f9f9;
    appearance: none;
  }
  
  textarea {
    resize: none;
  }
  
  .btn {
    background: #2193b0;
    color: #fff;
    border: none;
    padding: 10px 15px;
    font-size: 1rem;
    border-radius: 5px;
    cursor: pointer;
    width: 100%;
    transition: background-color 0.3s ease, box-shadow 0.3s ease;
  }
  
  .btn:hover {
    background: #1976a1;
    box-shadow: 0 4px 10px rgba(33, 147, 176, 0.5);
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
  @media (max-width: 480px) {
    .form-container {
      padding: 20px;
    }
  
    .header h1 {
      font-size: 1.5rem;
    }
  
    .savings-form h2 {
      font-size: 1.3rem;
    }
  }
  </style>
</head>
<body>
  <div class="form-container">
    <div class="header">
      <h3>State Bank of Pune</h3>
      <p>Secure Your Future with a Savings Account!!!</p>
    </div>
    <form class="savings-form" action="registerAdminn" method="post">
      <h4>Apply for Admin</h4>
      <div class="form-group">
        <label for="name"> Full Name(Starting with Sarname)</label>
        <input type="text" id="name" name="name" placeholder="Enter your full name" required>
      </div>
      <div class="form-group">
        <label for="username">Username</label>
        <input type="text" id="user" name="user" placeholder="Enter your Username" required>
      </div>
      <div class="form-group">
        <label for="email">Password</label>
        <input type="password" id="email" name="pass" placeholder="Enter your password" required>
      </div>
      
      
      <button type="submit" class="btn">Submit</button>
    </form>

            <a href="admindash" class="back-button">Back to Services</a>
    
  </div>
</body>
</html>
    