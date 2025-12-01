<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="navbar.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Add Employee</title>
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

    .form-container {
      background-color: #ffffff;
      padding: 40px 50px;
      border-radius: 12px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
      width: 400px;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .form-container:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
    }

    h2 {
      text-align: center;
      color: #000;
      margin-bottom: 25px;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      font-size: 24px;
    }

    .add-icon {
      font-size: 26px;
      color: #0096c7;
      transition: transform 0.3s ease;
    }

    .add-icon:hover {
      transform: scale(1.2);
    }

    .form-group {
      margin-bottom: 20px;
      display: flex;
      flex-direction: column;
    }

    label {
      margin-bottom: 5px;
      font-weight: 500;
      color: #333;
      display: flex;
      align-items: center;
      gap: 8px;
      font-size: 15px;
    }

    input[type="text"], input[type="number"] {
      padding: 10px 12px;
      border: 1px solid #ccc;
      border-radius: 6px;
      font-size: 15px;
      transition: border-color 0.3s, box-shadow 0.3s;
    }

    input:focus {
      border-color: #0096c7;
      box-shadow: 0 0 8px rgba(0, 150, 199, 0.4);
      outline: none;
    }

    button {
      width: 100%;
      background-color: #0096c7;
      color: white;
      border: none;
      padding: 12px;
      border-radius: 6px;
      font-size: 16px;
      cursor: pointer;
      transition: background-color 0.3s, transform 0.2s;
      font-weight: 500;
    }

    button:hover {
      background-color: #0077b6;
      transform: scale(1.03);
    }
  </style>
</head>
<body>
  <div class="form-container">
    <h2><span class="add-icon">➕</span> Add New Employee</h2>

    <form action="addEmployee.do" method="post">
      <div class="form-group">
        <label for="eid">🆔 Employee ID</label>
        <input type="number" name="eid" id="eid" required placeholder="Enter employee ID">
      </div>

      <div class="form-group">
        <label for="name">👤 Employee Name</label>
        <input type="text" name="name" id="name" required placeholder="Enter employee name">
      </div>

      <div class="form-group">
        <label for="department">🏢 Department</label>
        <input type="text" name="department" id="department" required placeholder="Enter department name">
      </div>

      <div class="form-group">
        <label for="salary">💰 Salary</label>
        <input type="number" name="salary" id="salary" required placeholder="Enter salary amount">
      </div>

      <button type="submit">Add Employee</button>
    </form>
  </div>
</body>
</html>
