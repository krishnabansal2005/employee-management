<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Edit Employee</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(135deg, #74ebd5, #ACB6E5);
      margin: 0;
      padding: 0;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      padding-top: 70px; /* space for navbar */
    }

    .container {
      width: 500px;
      background: #fff;
      border-radius: 15px;
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
      padding: 40px;
      animation: fadeIn 0.8s ease-in-out;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    h2 {
      text-align: center;
      color: #2c3e50;
      margin-bottom: 25px;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      font-size: 24px;
    }

    .edit-icon {
      color: #e67e22;
      font-size: 28px;
      transition: transform 0.3s ease, color 0.3s ease;
    }

    .edit-icon:hover {
      color: #d35400;
      transform: rotate(-15deg) scale(1.2);
    }

    form {
      width: 100%;
      margin: 0 auto;
    }

    .form-group {
      display: flex;
      flex-direction: column;
      margin-bottom: 18px;
    }

    label {
      font-weight: 600;
      color: #34495e;
      margin-bottom: 6px;
      display: flex;
      align-items: center;
      gap: 8px;
      font-size: 15px;
    }

    input[type="number"],
    input[type="text"] {
      padding: 10px 12px;
      border: 1px solid #ccc;
      border-radius: 6px;
      font-size: 15px;
      transition: 0.3s;
    }

    input:focus {
      border-color: #3498db;
      box-shadow: 0 0 5px #3498db;
      outline: none;
    }

    input[readonly] {
      background-color: #f0f0f0;
    }

    .btn-container {
      text-align: center;
      margin-top: 25px;
    }

    button {
      background-color: #3498db;
      color: white;
      border: none;
      padding: 12px 25px;
      border-radius: 6px;
      cursor: pointer;
      transition: 0.3s;
      font-size: 15px;
      font-weight: 500;
    }

    button:hover {
      background-color: #2980b9;
      transform: scale(1.05);
    }

    .alert {
      width: 100%;
      margin-top: 20px;
      padding: 15px;
      border-radius: 6px;
      font-weight: 500;
      text-align: center;
      animation: fadeIn 0.8s ease-in;
    }

    .alert-success {
      background-color: #2ecc71;
      color: white;
    }

    .alert-error {
      background-color: #e74c3c;
      color: white;
    }

    hr {
      border: 0;
      border-top: 1px solid #ddd;
      margin: 25px 0;
    }
  </style>
</head>

<body>
  <div class="container">
    <h2><span class="edit-icon">✏️</span> Edit Employee Details</h2>

    <!-- Step 1: Search Employee -->
    <form action="findEmployeeForEdit" method="get">
      <div class="form-group">
        <label>🆔 Enter Employee ID</label>
        <input type="number" name="eid" required placeholder="Enter employee ID to edit">
      </div>
      <div class="btn-container">
        <button type="submit">Find Employee</button>
      </div>
    </form>

    <!-- Step 2: Display employee if found -->
    <c:if test="${not empty employee}">
      <hr>
      <form action="updateEmployee.do" method="post">
        <div class="form-group">
          <label>🆔 Employee ID</label>
          <input type="number" name="eid" value="${employee.eid}" readonly>
        </div>

        <div class="form-group">
          <label>👤 Employee Name</label>
          <input type="text" name="name" value="${employee.name}" required>
        </div>

        <div class="form-group">
          <label>🏢 Department</label>
          <input type="text" name="department" value="${employee.department}" required>
        </div>

        <div class="form-group">
          <label>💰 Salary</label>
          <input type="number" name="salary" value="${employee.salary}" required>
        </div>

        <div class="btn-container">
          <button type="submit" style="background-color:#16a085;">Update Employee</button>
        </div>
      </form>
    </c:if>

    <!-- Step 3: Messages -->
    <c:if test="${not empty errorMessage}">
      <div class="alert alert-error">${errorMessage}</div>
    </c:if>

    <c:if test="${not empty successMessage}">
      <div class="alert alert-success">${successMessage}</div>
    </c:if>
  </div>
</body>
</html>
