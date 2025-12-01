<%@ include file="navbar.jsp" %>

<!DOCTYPE html>
<html>
<head>
  <title>Employee Management System</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(135deg, #74ebd5, #ACB6E5);
      margin: 0;
      padding: 0;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .container {
      background: white;
      width: 50%;
      border-radius: 20px;
      box-shadow: 0 4px 15px rgba(0,0,0,0.2);
      padding: 40px;
      text-align: center;
      animation: fadeIn 1s ease-in-out;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    h2 {
      color: #2c3e50;
      margin-bottom: 10px;
    }

    p {
      font-size: 18px;
      color: #34495e;
      line-height: 1.6;
    }

    .highlight {
      color: #3498db;
      font-weight: bold;
    }
  </style>
</head>

<body>
  <div class="container">
    <h2>Welcome to <span class="highlight">Employee Management System</span></h2>
    <p>
      Manage all your employee records efficiently and effortlessly.<br>
      Use the navigation bar above to <b>add</b>, <b>edit</b>, <b>search</b>, or <b>delete</b> employees.
    </p>
  </div>
</body>
</html>
