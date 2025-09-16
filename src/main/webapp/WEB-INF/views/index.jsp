<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    
<!DOCTYPE html>
<html>
<head>
    <title>State Bank of Pune - Online Banking</title>
   <!--  <link rel="stylesheet" href="firstpage.css">
     -->
    <style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f0f2f5;
    color: #333;
}

header {
    background-color: #1a73e8;
    color: #fff;
    padding: 20px 0;
    text-align: center;
    position: relative;
   height: auto;
    
}
.Headder{
    display: flex;
    height: 70%;
   
}
.HeaderText{
    height: 100%;
    width: 60%;
    margin-right: 31%;
   
}

header .logo {
    font-size: 2.5rem;
    font-weight: bold;
    margin-left: 5%;
    
}
.loggo{
    height: 100%;
    width: 40%;
   
}
.loggo img{
    height:120%;
    width: 30%;
    margin-right: 65%;
}

header p {

    font-size: 1.1rem;
}
.advertisement {
    background-color: #ffcc00;
    text-align: center;
    padding: 15px 0;
    font-size: 1.2em;
    font-weight: bold;
}

nav {
    background-color: #1558a0;
    display: flex;
    justify-content: center;
    align-items: center;
    flex-wrap: wrap;
    padding: 10px 0;
}

nav a {
    color: #fff;
    text-decoration: none;
    margin: 0 20px;
    font-size: 1rem;
    display: flex;
    align-items: center;
    transition: color 0.3s ease;
}

nav a i {
    margin-right: 8px;
    font-size: 1.2rem;
}

nav a:hover {
    color: #ffdd57;
}
.marquee {
    background-color: #fff3cd;
    color: #856404;
    padding: 10px 0;
    text-align: center;
    font-size: 1rem;
    border-bottom: 1px solid #ffeeba;
}

main {
    padding: 40px 20px;
    text-align: center;
}

main h2 {
    font-size: 2rem;
    margin-bottom: 20px;
    color: white;
}

main p {
    font-size: 1.1rem;
    margin-bottom: 30px;
    color: white;
}
.services {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 30px;
    margin-bottom: 40px;
}

.service {
    background-color: #fff;
    padding: 20px;
    border-radius: 10px;
    width: 200px;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.service:hover {
    transform: translateY(-10px);
    box-shadow: 0 10px 15px rgba(0,0,0,0.2);
}

.service i {
    font-size: 2.5rem;
    color: #1a73e8;
    margin-bottom: 15px;
}

.service h3 {
    font-size: 1.2rem;
    margin-bottom: 10px;
}

.service p {
    font-size: 0.95rem;
    color: #555;
}

.button-container {
    margin-top: 20px;
}

.button {
    background-color:red;
    color: white;
    border: none;
    padding: 15px 30px;
    font-size: 1rem;
    cursor: pointer;
    border-radius: 5px;
    margin: 10px;
    transition: background-color 0.3s ease, transform 0.3s ease;
}

.button:hover {
    background-color: #1558a0;
    transform: scale(1.05);
}

footer {
    background-color: #1a73e8;
    color: #fff;
    padding: 20px 0;
    text-align: center;
}

.social-icons a {
    color: #fff;
    margin: 0 10px;
    font-size: 1.2rem;
    transition: color 0.3s ease;
}

.social-icons a:hover {
    color: #ffdd57;
}

@media (max-width: 768px) {
    nav a {
        margin: 10px;
    }

    .services {
        flex-direction: column;
        align-items: center;
    }

    .service {
        width: 80%;
    }
}
    
    </style>
</head>
<body >
   
    <header>
        <div class="Headder">
        <div class="loggo"><img src="logo.jpg"></div>
        <div class="HeaderText"><p class="logo">  State Bank of Pune</p>
            <p>Your Trusted Partner in Digital Banking</p></div>
          
    </div>
    </header>
    <div class="advertisement">
        <p>Limited Time Offer: 0% Interest on Home Loans for the First 6 Months! Apply Now!</p>
    </div>

    <nav>
        <a href="#"><i class='fas fa-user-circle' style='font-size:24px'></i>Home</a>
        <a href="adminlogin"><i class="fas fa-sign-in-alt login-icon"></i> Admin</a>
        <a href="createAccount"><i class="fas fa-user-plus"></i> Create Account</a>
        <a href="Services"><i class="fas fa-concierge-bell"></i> Services</a>
        <a href="Contact"><i class="fas fa-headset"></i> Contact</a>
    </nav>

    <div class="marquee">
        <marquee behavior="scroll" direction="left" scrollamount="5">
            Welcome to the official website of State Bank of Pune! Your trusted partner for all financial needs.
        </marquee>
    </div>
<main style="background-image: url('<c:url value='/resources/images/bankimages12.avif'/>'); background-repeat: no-repeat; background-size: cover;">
        <h2>Welcome to State Bank of Pune</h2>
        <p>Manage your accounts, pay bills, transfer money, and more, all from the comfort of your home.</p>
        <div class="services">
            <div class="service">
                <i class="fas fa-wallet"></i>
                <h3>Account Management</h3>
                <p>View your account balances, transaction history, and manage your financial activities with ease.</p>
            </div>
            <div class="service">
                <i class="fas fa-credit-card"></i>
                <h3>Bill Payments</h3>
                <p>Pay your utility bills, credit cards, and other services quickly and securely online.</p>
            </div>
            <div class="service">
                <i class="fas fa-exchange-alt"></i>
                <h3>Money Transfer</h3>
                <p>Transfer money between your accounts or to other banks instantly and safely.</p>
            </div>
            <div class="service">
                <i class="fas fa-lock"></i>
                <h3>Secure Transactions</h3>
                <p>Your security is our priority. We use advanced encryption to protect your data.</p>
            </div>
        </div>
        <div class="button-container">
            <button class="button" onclick="location.href='Login'"><i class="fas fa-sign-in-alt"></i> Login</button>
        </div>
    </main>
    <footer>
        <p> 2025 State Bank of Pune. Greateful your financial year</p>
        <div class="social-icons">
            <a href="#"><i class="fab fa-facebook-f"></i></a>
            <a href="#"><i class="fab fa-twitter"></i></a>
            <a href="#"><i class="fab fa-linkedin-in"></i></a>
            <a href="#"><i class="fab fa-instagram"></i></a>
        </div>
    </footer>
</body>
</html>
