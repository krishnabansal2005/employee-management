<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Search Employee</title>

  <style>
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(135deg, #74ebd5, #ACB6E5);
      height: 100vh;
      margin: 0;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .container {
      width: 500px;
      background-color: #fff;
      padding: 35px 45px;
      border-radius: 15px;
      box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
      animation: fadeIn 1s ease-in-out;
    }

    h2 {
      text-align: center;
      color: #2c3e50;
      margin-bottom: 25px;
      font-size: 26px;
    }

    form {
      text-align: center;
      margin-bottom: 25px;
    }

    label {
      display: block;
      font-weight: bold;
      color: #34495e;
      margin-bottom: 10px;
    }

    input[type="number"] {
      width: 80%;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 15px;
      transition: 0.3s;
    }

    input[type="number"]:focus {
      border-color: #3498db;
      box-shadow: 0 0 8px rgba(52, 152, 219, 0.4);
      outline: none;
    }

    button {
      background-color: #3498db;
      color: white;
      border: none;
      padding: 10px 25px;
      border-radius: 8px;
      cursor: pointer;
      font-size: 15px;
      margin-top: 10px;
      transition: 0.3s;
    }

    button:hover {
      background-color: #2980b9;
      transform: scale(1.05);
    }

    /* Employee Details Box */
    .details-box {
      background-color: #f8faff;
      border: 2px solid #3498db;
      border-radius: 12px;
      padding: 20px 25px;
      margin-top: 25px;
      animation: fadeIn 0.8s ease-in-out;
    }

    /* Interactive Title */
    .details-title {
      text-align: center;
      font-size: 22px;
      font-weight: 700;
      color: #2c3e50;
      text-decoration: underline;
      margin-bottom: 20px;
      position: relative;
      transition: 0.3s;
    }

    .details-title:hover {
      color: #3498db;
      transform: scale(1.05);
    }

    /* Four rows styling */
    .employee-info {
      display: flex;
      flex-direction: column;
      gap: 10px;
      font-size: 17px;
      color: #34495e;
      line-height: 1.6;
    }

    .employee-info p {
      margin: 0;
      padding: 8px 12px;
      border-radius: 8px;
      background: linear-gradient(90deg, #eef5ff, #dfe9f3);
      box-shadow: inset 0 0 5px rgba(0, 0, 0, 0.05);
      transition: 0.3s;
    }

    .employee-info p:hover {
      background: linear-gradient(90deg, #d0e7ff, #b3d3ff);
      transform: scale(1.02);
    }

    .error {
      color: #e74c3c;
      text-align: center;
      margin-top: 15px;
      font-size: 16px;
      font-weight: bold;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-20px); }
      to { opacity: 1; transform: translateY(0); }
    }
  </style>
</head>

<body>
  <div class="container">
    <!-- Heading -->
    <h2>🔍 Search Employee</h2>

    <!-- Search Form -->
    <form action="searchEmployee.do" method="get">
      <label for="eid">🆔 Enter Employee ID</label>
      <input type="number" id="eid" name="eid" required placeholder="Enter employee ID">
      <br>
      <button type="submit">Search</button>
    </form>

    <!-- Employee Details if Found -->
    <c:if test="${employee != null}">
      <div class="details-box">
        <div class="details-title">Employee Details</div>
        <div class="employee-info">
          <p>🆔 <strong>ID:</strong> ${employee.eid}</p>
          <p>👤 <strong>Name:</strong> ${employee.name}</p>
          <p>🏢 <strong>Department:</strong> ${employee.department}</p>
          <p>💰 <strong>Salary:</strong> ₹${employee.salary}</p>
        </div>
      </div>
    </c:if>

    <!-- Error Message -->
    <c:if test="${not empty errorMessage}">
      <div class="error">${errorMessage}</div>
    </c:if>
  </div>
</body>
</html>
