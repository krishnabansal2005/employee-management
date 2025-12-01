<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="navbar.jsp" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Employee Added Successfully</title>
  <style>
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(135deg, #74ebd5, #ACB6E5);
      min-height: 100vh;
      margin: 0;
      display: flex;
      justify-content: center;
      align-items: center;
      padding-top: 80px; /* space for navbar */
    }

    .container {
      background-color: #ffffff;
      padding: 50px 60px;
      border-radius: 12px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
      text-align: center;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
      animation: fadeIn 1.2s ease;
    }

    .container:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
    }

    .emoji {
      font-size: 70px;
      color: #2ecc71;
      animation: bounce 1.5s infinite;
    }

    h2 {
      color: #2ecc71;
      margin-top: 15px;
      margin-bottom: 10px;
    }

    p {
      font-size: 18px;
      color: #555;
      margin-bottom: 30px;
    }

    .btn-container {
      display: flex;
      justify-content: center;
      gap: 15px;
      flex-wrap: wrap;
    }

    button {
      background-color: #0096c7;
      color: white;
      border: none;
      padding: 12px 20px;
      border-radius: 8px;
      cursor: pointer;
      font-size: 16px;
      transition: background-color 0.3s, transform 0.2s;
      font-weight: 500;
    }

    button:hover {
      background-color: #0077b6;
      transform: scale(1.05);
    }

    .add-btn {
      background-color: #1abc9c;
    }

    .add-btn:hover {
      background-color: #16a085;
    }

    @keyframes bounce {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-10px); }
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: scale(0.95); }
      to { opacity: 1; transform: scale(1); }
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="emoji">😊</div>
    <h2>Employee Added Successfully!</h2>
    <p>The new employee record has been saved successfully.</p>

    <div class="btn-container">
      <a href="/EmployeeManagement/addEmployee">
        <button class="add-btn">➕ Add Another Employee</button>
      </a>
      <a href="/EmployeeManagement/employeeList">
        <button>📋 View All Employees</button>
      </a>
    </div>
  </div>
</body>
</html>
