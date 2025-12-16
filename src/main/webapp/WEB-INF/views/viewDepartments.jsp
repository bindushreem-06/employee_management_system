<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Departments</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #e8f0ff, #f7eefe);
            min-height: 100vh;
        }

        .container {
            width: 90%;
            max-width: 800px;
            margin: 40px auto;
            background-color: #ffffff;
            padding: 25px 30px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        .top-actions {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
        }

        .btn {
            text-decoration: none;
            padding: 8px 14px;
            border-radius: 6px;
            font-size: 14px;
            transition: background-color 0.3s ease;
        }

        .btn-add {
            background-color: #cfe2ff;
            color: #084298;
        }

        .btn-add:hover {
            background-color: #b6d4fe;
        }

        .btn-home {
            background-color: #e2e3e5;
            color: #41464b;
        }

        .btn-home:hover {
            background-color: #d3d6d8;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }

        thead {
            background-color: #f1f5ff;
        }

        th, td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #e0e0e0;
        }

        th {
            color: #333;
            font-weight: 600;
        }

        tr:hover {
            background-color: #fafafa;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Department List</h2>

    <div class="top-actions">
        <a href="${pageContext.request.contextPath}/department/add"
           class="btn btn-add">
            + Add Department
        </a>

        <a href="${pageContext.request.contextPath}/"
           class="btn btn-home">
            Home
        </a>
    </div>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Department Name</th>
        </tr>
        </thead>

        <tbody>
        <c:forEach var="dept" items="${departments}">
            <tr>
                <td>${dept.id}</td>
                <td>${dept.name}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

</div>

</body>
</html>
