<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Employee List</title>
  <style>
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(135deg, #74ebd5, #ACB6E5);
      min-height: 100vh;
      margin: 0;
      display: flex;
      justify-content: center;
      align-items: flex-start;
      padding-top: 100px; /* space for navbar */
    }

    .container {
      background-color: #ffffff;
      width: 85%;
      max-width: 1000px;
      padding: 40px 50px;
      border-radius: 12px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
      animation: fadeIn 1s ease;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .container:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
    }

    h2 {
      text-align: center;
      color: #2c3e50;
      margin-bottom: 25px;
      font-size: 28px;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      text-align: center;
      font-size: 16px;
    }

    th, td {
      padding: 14px;
      border-bottom: 1px solid #ddd;
    }

    th {
      background-color: #3498db;
      color: white;
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }

    tr:hover {
      background-color: #f9fafc;
      transition: background-color 0.3s;
    }

    .empty-message {
      text-align: center;
      color: #e74c3c;
      font-size: 18px;
      padding: 20px;
      background-color: #fdeaea;
      border-radius: 8px;
      margin-top: 15px;
    }

    .btn-container {
      text-align: center;
      margin-top: 25px;
    }

    button {
      background-color: #0096c7;
      color: white;
      border: none;
      padding: 12px 25px;
      border-radius: 8px;
      font-size: 16px;
      cursor: pointer;
      transition: background-color 0.3s, transform 0.2s;
      font-weight: 500;
      margin: 8px;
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

    @keyframes fadeIn {
      from {
        opacity: 0;
        transform: translateY(20px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }
  </style>
</head>

<body>
  <div class="container">
    <h2>Employee List</h2>

    <!-- If list is empty -->
    <c:if test="${empty employeeList}">
      <div class="empty-message">
        No employees found in the system.
      </div>
    </c:if>

    <!-- If list is NOT empty -->
    <c:if test="${not empty employeeList}">
      <table>
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>Department</th>
          <th>Salary</th>
        </tr>

        <c:forEach var="employee" items="${employeeList}">
          <tr>
            <td>${employee.eid}</td>
            <td>${employee.name}</td>
            <td>${employee.department}</td>
            <td>${employee.salary}</td>
          </tr>
        </c:forEach>
      </table>
    </c:if>

    <div class="btn-container">
      <a href="/EmployeeManagement/addEmployee">
        <button class="add-btn">➕ Add New Employee</button>
      </a>
      <a href="/EmployeeManagement/">
        <button>🏠 Back to Dashboard</button>
      </a>
    </div>
  </div>
</body>
</html>
