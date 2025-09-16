<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>State Bank of Pune - Services</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: white;
            margin: 0;
            padding: 0;
        }
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #003366;
            color: white;
            font-size: 24px;
            padding: 10px 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        .button-container {
            display: flex;
            gap: 10px;
        }
        .button-container button {
            background-color: #ff4d4d;
            color: white;
            border: none;
            padding: 8px 16px;
            font-size: 18px;
            font-weight: bold;
            border-radius: 5px;
            cursor: pointer;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: background-color 0.3s, transform 0.2s;
        }
        .button-container button:hover {
            background-color: #cc0000;
        }
        .button-container button:active {
            transform: scale(0.95);
        }
        .profile-button {
            background-color: #4CAF50;
        }
        .profile-button:hover {
            background-color: #45a049;
        }
        .welcome-message {
            font-size: 18px;
            font-weight: bold;
            color: white;
        }
        .marquee {
            background: blue;
            padding: 10px;
            font-size: 18px;
            font-weight: bold;
            color: white;
        }
        .service-section {
            display: flex;
            justify-content: space-between;
            gap: 30px;
            margin-top: 20px;
            padding: 20px;
        }
        .service-box {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 30%;
            text-align: center;
            transition: transform 0.3s ease;
        }
        .service-box:hover {
            transform: translateY(-10px);
        }
        .service-box button {
            padding: 10px 20px;
            background-color: #0a4b61;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1.2em;
            transition: background-color 0.3s ease;
        }
        .service-box button:hover {
            background-color: #ff6347;
        }
        footer {
            background-color: blue;
            color: white;
            padding: 20px;
            text-align: center;
        }
    </style>
</head>
<body>
    <header>
        <div>State Bank of Pune - Online Services</div>
        <div class="welcome-message">
            Welcome, <%= session.getAttribute("name") != null ? session.getAttribute("name") : "Guest" %>!
        </div>
        <div class="button-container">
            <button type="button" class="profile-button" onclick="location.href='profile'">Profile</button>
            <button type="button" class="logout-button" onclick="location.href='Login'">Logout</button>
        </div>
    </header>

    <div class="marquee">
        <marquee behavior="scroll" direction="left">Welcome to your account! Use the options below to manage your finances easily.</marquee>
    </div>

    <div class="service-section">
        <div class="service-box">
            <h3>Transfer Funds</h3>
            <p>Transfer money securely to any account.</p>
            <a href="transfer"><button>Transfer Now</button></a>
        </div>
        <div class="service-box">
            <h3>Transaction History</h3>
            <p>See Your Transaction History</p>
            <a href="history"><button>Check Now</button></a>
        </div>
        <div class="service-box">
            <h3>Check Balance</h3>
            <p>Check your account balance instantly.</p>
            <a href="checkbalance"><button>Check Balance</button></a>
        </div>
    </div>

    <footer>
        <p>&copy; 2025 State Bank of Pune. Thank you for banking with us.</p>
    </footer>
</body>
</html>