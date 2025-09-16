<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
<head>
  <title>Admin - State Bank of Pune</title>
  <style>
    body {
      font-family: 'Arial', sans-serif;
      margin: 0;
      padding: 0;
      background-color: #f9f9f9;
      color: #333;
    }

    h1, p {
      margin: 0;
      padding: 0;
    }

    .admin-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      background-color: #003366;
      color: white;
      padding: 10px 20px;
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    }

    .logo {
      font-size: 24px;
      font-weight: bold;
      text-transform: uppercase;
    }

    .admin-nav {
      display: flex;
      align-items: center;
      gap: 20px;
    }

    .admin-nav ul {
      list-style: none;
      display: flex;
      gap: 15px;
      margin: 0;
      padding: 0;
    }

    .admin-nav ul li a {
      text-decoration: none;
      color: white;
      font-size: 16px;
      transition: color 0.3s;
    }

    .admin-nav ul li a:hover {
      color: #ffcc00;
    }

    .greeting {
      font-size: 16px;
      font-weight: bold;
      color: #ffcc00;
    }

    .logout-button, .profile-button {
      background-color: #ff4d4d;
      color: white;
      border: none;
      padding: 8px 16px;
      font-size: 14px;
      font-weight: bold;
      border-radius: 5px;
      cursor: pointer;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      transition: background-color 0.3s, transform 0.2s;
    }

    .profile-button {
      background-color: #4CAF50;
    }

    .logout-button:hover {
      background-color: #cc0000;
    }

    .profile-button:hover {
      background-color: #388E3C;
    }

    .logout-button:active, .profile-button:active {
      transform: scale(0.95);
    }

    .admin-main {
      text-align: center;
      margin-top: 50px;
    }

    .admin-main h1 {
      font-size: 36px;
      color: #003366;
    }

    .admin-main p {
      font-size: 18px;
      color: #666;
    }

    .container {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      padding: 2em;
    }

    .card {
      background-color: white;
      border-radius: 8px;
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
      margin: 1em;
      padding: 1.5em;
      width: 300px;
      text-align: center;
      transition: transform 0.3s;
    }

    .card:hover {
      transform: translateY(-5px);
    }

    .card h3 {
      color: #1d3557;
      margin-bottom: 1em;
    }

    .card button {
      background-color: #457b9d;
      color: white;
      border: none;
      padding: 0.7em 1.5em;
      border-radius: 5px;
      cursor: pointer;
      font-size: 1em;
      transition: background-color 0.3s;
    }

    .card button:hover {
      background-color: #1d3557;
    }

    .admin-footer {
      text-align: center;
      background-color: #003366;
      color: white;
      padding: 10px;
      position: fixed;
      bottom: 0;
      width: 100%;
      font-size: 14px;
    }

    /* === MODAL STYLES === */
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
      margin: 15% auto;
      padding: 20px;
      border: 1px solid #888;
      width: 30%;
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
      border-radius: 8px;
    }

    .close {
      color: #aaa;
      float: right;
      font-size: 22px;
      font-weight: bold;
      cursor: pointer;
    }

    .close:hover {
      color: black;
    }

    .modal form {
      display: flex;
      flex-direction: column;
    }

    .modal label {
      font-size: 16px;
      margin: 8px 0;
    }

    .modal input {
      padding: 10px;
      font-size: 16px;
      border: 1px solid #ccc;
      border-radius: 5px;
    }

    .modal button {
      margin-top: 15px;
      padding: 10px;
      background-color: #003366;
      color: white;
      font-size: 16px;
      border: none;
      border-radius: 5px;
      cursor: pointer;
    }

    .modal button:hover {
      background-color: #ffcc00;
    }

  </style>

  <script>
    function openModal(modalId) {
      document.getElementById(modalId).style.display = "block";
    }

    function closeModal(modalId) {
      document.getElementById(modalId).style.display = "none";
    }

    // Show success or error message as a popup
    function showPopupMessage(message, type) {
      let popup = document.createElement('div');
      popup.classList.add('modal');
      let modalContent = document.createElement('div');
      modalContent.classList.add('modal-content');
      let closeButton = document.createElement('span');
      closeButton.classList.add('close');
      closeButton.innerHTML = "&times;";
      closeButton.onclick = function () {
        document.body.removeChild(popup);
      };
      
      let messageElement = document.createElement('p');
      messageElement.innerText = message;
      modalContent.appendChild(closeButton);
      modalContent.appendChild(messageElement);
      popup.appendChild(modalContent);
      document.body.appendChild(popup);
      
      popup.style.display = 'block';
    }
  </script>

</head>
<body>
  <% HttpSession sessionVar = request.getSession(); %>
  <% String username = (String) sessionVar.getAttribute("adminName"); %>
  <header class="admin-header">
    <div class="logo">State Bank of Pune</div>
    <nav class="admin-nav">
      <span class="greeting">Welcome, <%= username %></span>
      <button class="profile-button" onclick="location.href='Adminprofile'">Profile</button>
      <button class="logout-button" onclick="location.href='logout'">Logout</button>
    </nav>
  </header>

  <main class="admin-main">
    <h1>State Bank Of Pune - Admin</h1>
    <p>Select an option from the menu to get started.</p>
  </main>

  <div class="container">
    <div class="card">
        <h3>Show All Accounts</h3>
        <a href="Showusers"><button>Show Accounts</button></a>
    </div>

    <div class="card">
        <h3>Deposit</h3>
        <button onclick="openModal('depositModal')">Deposit Now</button>
    </div>

    <div class="card">
        <h3>Withdrawal</h3>
        <button onclick="openModal('withdrawModal')">Withdraw Now</button>
    </div>

    <div class="card">
        <h3>Add new Admin</h3>
        <a href="registerAdmin"><button>Add new Admin</button></a>
    </div>
  </div>

  <!-- Deposit Modal -->
  <div id="depositModal" class="modal">
    <div class="modal-content">
      <span class="close" onclick="closeModal('depositModal')">&times;</span>
      <h2>Deposit</h2>
      <form action="deposit" method="post">
        <label>Account Number:</label>
        <input type="text" name="accountNumber" required>
        <label>Amount:</label>
        <input type="text" name="amount" required>
        <button type="submit" onclick="showPopupMessage('Deposit Successful!', 'success')">Deposit</button>
      </form>
    </div>
  </div>

  <!-- Withdraw Modal -->
  <div id="withdrawModal" class="modal">
    <div class="modal-content">
      <span class="close" onclick="closeModal('withdrawModal')">&times;</span>
      <h2>Withdraw</h2>
      <form action="withdraw" method="post">
        <label>Account Number:</label>
        <input type="text" name="accountNumber" required>
        <label>Amount:</label>
        <input type="text" name="amount" required>
        <button type="submit" onclick="showPopupMessage('Withdrawal Successful!', 'success')">Withdraw</button>
      </form>
    </div>
  </div>

</body>
</html>
