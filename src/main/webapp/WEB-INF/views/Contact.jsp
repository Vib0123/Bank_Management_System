<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <%-- <%@ page import="java.util.List" %>
     <%@page isELIgnored="false" %>
   <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> --%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>State Bank of Pune - Contact Us</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        header {
            background-color: #003366;
            color: white;
            text-align: center;
            padding: 20px 0;
        }
        header h1 {
            font-size:30px;
        }
        .advertisement {
         background-color: #ffcc00;
         text-align: center;
          padding: 15px 0;
         font-size: 18px;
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
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .contact-section h2 {
            color: #003366;
            font-size: 2em;
            margin-bottom: 20px;
        }
        .contact-form {
            display: flex;
            flex-direction: column;
            max-width: 800px;
            margin: 0 auto;
        }
        .contact-form input,
        .contact-form textarea {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 2px solid #ddd;
            border-radius: 4px;
            font-size: 1em;
        }
        .contact-form button {
            padding: 12px 20px;
            background-color: #00509e;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1.2em;
        }
        .contact-form button:hover {
            background-color: #003366;
        }
        footer {
            background-color: #003366;
            color: white;
            text-align: center;
            padding: 10px;
            margin-top: 20px;
        }
    </style>
</head>
<body>

<header>
    <h1>State Bank of Pune</h1>
    <p>Your Trusted Banking Partner</p>
    <div class="advertisement">
        <p>Limited Time Offer: 0% Interest on Home Loans for the First 6 Months! Apply Now!</p>
    </div>
</header>

    <nav>
    <a href="firstpage.html">Home</a>
    <a href="login.html">Login</a>
    <a href="createAccount.html">Create Account</a>
    <a href="service.html">services</a>
    <a href="contact.html">Contact</a>
</nav>


<div class="container">

    <section id="contact" class="contact-section">
        <h2>Contact Us</h2>
        <p>If you have any inquiries, feel free to get in touch with us using the form below. We would love to hear from you!</p>
        
        <form action="#" method="POST" class="contact-form">
            <label for="name">Your Name:</label>
            <input type="text" id="name" name="name" placeholder="Your Full Name" required>

            <label for="email">Your Email:</label>
            <input type="email" id="email" name="email" placeholder="Your Email Address" required>

            <label for="message">Your Message:</label>
            <textarea id="message" name="message" rows="6" placeholder="Enter your message here" required></textarea>

            <button type="submit">Submit</button>
        </form>
    </section>

</div>

<footer>
    <p>&copy; 2025 State Bank of Pune. All rights reserved.</p>
</footer>

</body>
</html>
