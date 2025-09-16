<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>State Bank of Pune - Services</title>
<!--     <link rel="stylesheet" href="service.css">
 -->
 <style>
 
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin: 0;
    padding: 0;
    background: linear-gradient(to bottom, #0072ff, #00c6ff);
    color: #fff;
}
.container {
    max-width: 900px;
    margin: 30px auto;
    background: #ffffff;
    padding: 20px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
    color: #333;
}
.header {
    text-align: center;
    margin-bottom: 20px;
}
.header h1 {
    margin: 0;
    color: #0072ff;
    font-size: 36px;
}
.header p {
    font-size: 16px;
    color: #555;
}
.marquee {
    margin: 20px 0;
    background: #0072ff;
    color: #fff;
    padding: 10px;
    border-radius: 5px;
    font-size: 16px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
}
.services {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 20px;
}
.service {
    background: #f7f7f7;
    padding: 20px;
    border-radius: 10px;
    text-align: center;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s, box-shadow 0.3s;
}
.service:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
}
.service i {
    font-size: 40px;
    color: #0072ff;
    margin-bottom: 10px;
}
.service h3 {
    font-size: 20px;
    margin: 10px 0;
    color: #0072ff;
}
.service p {
    font-size: 14px;
    color: #555;
}
.footer {
    text-align: center;
    margin-top: 30px;
    font-size: 16px;
     color:grey;
}
 
 </style>
 
 </head>
<body>
    <div class="container">
        <div class="header">
            <h1>State Bank of Pune</h1>
            <p>Your Trusted Banking Partner</p>
        </div>
        <marquee class="marquee">Welcome to State Bank of Pune! Explore our wide range of banking services to make your financial journey smooth and secure.</marquee>
        <div class="services">
            <div class="service">
                <i class="fas fa-piggy-bank"></i>
                <h3>Savings Account</h3>
                <p>Secure your future with our high-interest savings accounts.</p>
            </div>
            <div class="service">
                <i class="fas fa-briefcase"></i>
                <h3>Current Account</h3>
                <p>Effortless banking for businesses with our current accounts.</p>
            </div>
            <div class="service">
                <i class="fas fa-mobile-alt"></i>
                <h3>Mobile Banking</h3>
                <p>Bank on the go with our user-friendly mobile app.</p>
            </div>
            <div class="service">
                <i class="fas fa-credit-card"></i>
                <h3>Credit Cards</h3>
                <p>Enjoy exclusive benefits with our range of credit cards.</p>
            </div>
            <div class="service">
                <i class="fas fa-coins"></i>
                <h3>Loans</h3>
                <p>Flexible loan options to fulfill all your needs.</p>
            </div>
            <div class="service">
                <i class="fas fa-university"></i>
                <h3>Fixed Deposits</h3>
                <p>Grow your savings with assured returns on fixed deposits.</p>
            </div>
        <div class="service">
            <h3>Personal Banking</h3>
            <p>From savings accounts to loans, State Bank of Pune provides you with reliable personal banking solutions tailored to your needs.</p>

        </div>
        <div class="service">
            <h3>Investment Services</h3>
            <p>Make your money work for you with our tailored investment options, including mutual funds, stocks, and retirement plans.</p>
            
        </div>
        </div>
        <div class="footer">
            <p>2025 State Bank of Pune. All rights reserved.</p>
        </div>
    </div>
</body>
</html>
