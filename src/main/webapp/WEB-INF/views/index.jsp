<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Employee Management System</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #e8f0ff, #f7eefe);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .dashboard {
            background-color: #ffffff;
            width: 90%;
            max-width: 700px;
            padding: 40px;
            border-radius: 14px;
            box-shadow: 0 8px 22px rgba(0, 0, 0, 0.08);
            text-align: center;
        }

        h2 {
            color: #333;
            margin-bottom: 30px;
        }

        .menu {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }

        .menu a {
            text-decoration: none;
            padding: 18px;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 500;
            color: #084298;
            background-color: #cfe2ff;
            transition: transform 0.2s ease, background-color 0.3s ease;
        }

        .menu a:hover {
            background-color: #b6d4fe;
            transform: translateY(-3px);
        }

        .footer-text {
            margin-top: 30px;
            font-size: 13px;
            color: #777;
        }
    </style>
</head>

<body>

<div class="dashboard">

    <h2>Employee Management System</h2>

    <div class="menu">
        <a href="${pageContext.request.contextPath}/employee/list">
            👥 View Employees
        </a>

        <a href="${pageContext.request.contextPath}/employee/add">
            ➕ Add Employee
        </a>

        <a href="${pageContext.request.contextPath}/department/list">
            🏢 View Departments
        </a>

        <a href="${pageContext.request.contextPath}/project/list">
            📁 View Projects
        </a>
    </div>


</div>

</body>
</html>
