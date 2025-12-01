<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <style>
    body {
      margin: 0;
      font-family: "Poppins", sans-serif;
      background-color: #f4f6f8;
    }

    .navbar {
      background-color: #2c3e50;
      display: flex;
      justify-content: center;
      padding: 14px 0;
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
      position: fixed;
      width: 100%;
      top: 0;
      z-index: 1000;
    }

    .navbar a {
      color: white;
      text-decoration: none;
      padding: 14px 20px;
      font-size: 16px;
      transition: background 0.3s, transform 0.2s;
    }

    .navbar a:hover {
      background-color: #1abc9c;
      border-radius: 5px;
      transform: scale(1.05);
    }

    .container {
      width: 80%;
      margin: 90px auto 30px auto; /* extra top margin for fixed navbar */
      background: white;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    h2 {
      text-align: center;
      color: #333;
    }

    input[type="text"], input[type="number"] {
      width: 100%;
      padding: 8px;
      border: 1px solid #ccc;
      border-radius: 5px;
      margin-top: 5px;
      margin-bottom: 15px;
    }

    button {
      background-color: #1abc9c;
      color: white;
      border: none;
      padding: 10px 20px;
      border-radius: 6px;
      cursor: pointer;
      transition: 0.3s;
    }

    button:hover {
      background-color: #16a085;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 15px;
    }

    th, td {
      border: 1px solid #ddd;
      padding: 10px;
      text-align: center;
    }

    th {
      background-color: #1abc9c;
      color: white;
    }
  </style>
</head>
<body>
  <div class="navbar">
    <a href="/EmployeeManagement">Home</a>
    <a href="addEmployee">Add Employee</a>
    <a href="employeeList">Employee List</a>
    <a href="editEmployee">Edit Employee</a>
    <a href="deleteEmployee">Delete Employee</a>
    <a href="searchEmployee">Search Employee</a>
  </div>
</body>
</html>
