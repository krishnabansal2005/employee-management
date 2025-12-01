<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Delete Employee</title>
  <style>
    /* ===== General Layout ===== */
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(135deg, #74ebd5, #ACB6E5);
      min-height: 100vh;
      margin: 0;
      display: flex;
      justify-content: center;
      align-items: flex-start;
      padding-top: 100px;
    }

    .container {
      width: 500px;
      background: #fff;
      border-radius: 12px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
      padding: 40px;
      text-align: center;
      transition: transform 0.3s ease;
    }

    .container:hover {
      transform: translateY(-5px);
    }

    /* ===== Header (Trash Icon + Title) ===== */
    .delete-header {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 10px;
      font-size: 28px;
      margin-bottom: 20px;
    }

    .delete-icon {
      font-size: 35px;
      background: linear-gradient(145deg, #ff3b3b, #b31217);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      filter: drop-shadow(0 0 4px rgba(255, 0, 0, 0.6));
      transition: all 0.3s ease;
    }

    .delete-header:hover .delete-icon {
      transform: rotate(-10deg) scale(1.25);
      filter: drop-shadow(0 0 8px rgba(255, 0, 0, 0.8));
    }

    .delete-text {
      color: #2c3e50;
      font-weight: 600;
    }

    /* ===== Input & Buttons ===== */
    label {
      font-weight: 500;
      color: #333;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 6px;
      margin-bottom: 6px;
      font-size: 16px;
    }

    input[type="number"] {
      padding: 10px;
      width: 80%;
      border: 1px solid #ccc;
      border-radius: 6px;
      margin-bottom: 15px;
      font-size: 16px;
    }

    button {
      background-color: #e74c3c;
      color: white;
      border: none;
      padding: 10px 20px;
      border-radius: 6px;
      cursor: pointer;
      transition: 0.3s;
      font-size: 16px;
    }

    button:hover {
      background-color: #c0392b;
      transform: scale(1.05);
    }

    /* ===== Employee Details Card ===== */
    .employee-details {
      margin-top: 30px;
      background: linear-gradient(145deg, #f8f9fa, #e9ecef);
      border: 1px solid #ddd;
      padding: 25px;
      border-radius: 10px;
      text-align: left;
      box-shadow: inset 0 0 10px rgba(0,0,0,0.05);
      animation: fadeIn 0.6s ease;
    }

    /* Heading with animated underline */
    .employee-details h3 {
      text-align: center;
      margin-bottom: 25px;
      font-size: 22px;
      color: #2c3e50;
      font-weight: 700;
      position: relative;
      display: inline-block;
      left: 50%;
      transform: translateX(-50%);
      padding-bottom: 5px;
    }

    .employee-details h3::after {
      content: '';
      position: absolute;
      bottom: 0;
      left: 0;
      width: 0;
      height: 3px;
      background: linear-gradient(90deg, #ff6b6b, #feca57);
      border-radius: 2px;
      animation: underlineGrow 1s forwards;
    }

    @keyframes underlineGrow {
      from { width: 0; }
      to { width: 100%; }
    }

    .employee-details p {
      font-size: 17px;
      margin: 15px 0;
      color: #2c3e50;
      display: flex;
      align-items: center;
      gap: 8px;
      transition: transform 0.3s ease, color 0.3s ease;
    }

    .employee-details p:hover {
      transform: translateX(5px);
      color: #e74c3c;
    }

    /* ===== Modal Popup ===== */
    .modal {
      display: none;
      position: fixed;
      z-index: 999;
      left: 0;
      top: 0;
      width: 100%;
      height: 100%;
      background-color: rgba(0,0,0,0.6);
      justify-content: center;
      align-items: center;
      animation: fadeIn 0.3s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; }
      to { opacity: 1; }
    }

    .modal-content {
      background: #fff;
      padding: 30px 40px;
      border-radius: 12px;
      text-align: center;
      box-shadow: 0 5px 15px rgba(0,0,0,0.3);
      animation: pop 0.3s ease;
    }

    @keyframes pop {
      from { transform: scale(0.8); opacity: 0; }
      to { transform: scale(1); opacity: 1; }
    }

    .modal-content h3 {
      color: #e74c3c;
      margin-bottom: 15px;
    }

    .modal-buttons {
      display: flex;
      justify-content: center;
      gap: 20px;
    }

    .cancel-btn {
      background-color: #7f8c8d;
    }

    .cancel-btn:hover {
      background-color: #636e72;
    }
  </style>
</head>

<body>
  <div class="container">
    <!-- Interactive Header -->
    <h2 class="delete-header">
      <span class="delete-icon">🗑️</span>
      <span class="delete-text">Delete Employee</span>
    </h2>

    <!-- Step 1: Search employee by ID -->
    <form action="findEmployee" method="get">
      <label><span>🆔</span> Enter Employee ID:</label>
      <input type="number" name="eid" required placeholder="Enter employee ID to delete">
      <br>
      <button type="submit" style="background-color:#3498db;">Find Employee</button>
    </form>

    <!-- Step 2: Show employee details if found -->
    <c:if test="${not empty employee}">
      <div class="employee-details">
        <h3>Employee Details</h3>
        <p><strong>🆔 ID:</strong> ${employee.eid}</p>
        <p><strong>👤 Name:</strong> ${employee.name}</p>
        <p><strong>🏢 Department:</strong> ${employee.department}</p>
        <p><strong>💰 Salary:</strong> ₹${employee.salary}</p>
      </div>

      <div class="confirm-section" style="margin-top: 25px;">
        <button type="button" onclick="openModal()">🗑️ Confirm Delete</button>
      </div>
    </c:if>

    <!-- Step 3: Show message if employee not found -->
    <c:if test="${not empty errorMessage}">
      <div style="color:red; text-align:center; margin-top:15px;">
        ${errorMessage}
      </div>
    </c:if>
  </div>

  <!-- Modal Popup -->
  <div class="modal" id="confirmModal">
    <div class="modal-content">
      <h3>Confirm Deletion</h3>
      <p>Are you sure you want to delete this employee?</p>
      <div class="modal-buttons">
        <form action="deleteEmployee.do" method="get">
          <input type="hidden" name="eid" value="${employee.eid}">
          <button type="submit">Yes, Delete</button>
        </form>
        <button class="cancel-btn" onclick="closeModal()">Cancel</button>
      </div>
    </div>
  </div>

  <!-- JavaScript -->
  <script>
    function openModal() {
      document.getElementById("confirmModal").style.display = "flex";
    }
    function closeModal() {
      document.getElementById("confirmModal").style.display = "none";
    }
  </script>
</body>
</html>
