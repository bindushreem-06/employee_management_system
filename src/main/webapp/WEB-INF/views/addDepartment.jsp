<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add Department</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #e8f0ff, #f7eefe);
            min-height: 100vh;
        }

        .container {
            width: 90%;
            max-width: 500px;
            margin: 40px auto;
            background-color: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-size: 14px;
            color: #555;
        }

        input[type="text"] {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }

        .actions {
            margin-top: 25px;
            text-align: center;
        }

        .btn {
            text-decoration: none;
            padding: 10px 18px;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            border: none;
            margin: 0 5px;
        }

        .btn-save {
            background-color: #cfe2ff;
            color: #084298;
        }

        .btn-save:hover {
            background-color: #b6d4fe;
        }

        .btn-secondary {
            background-color: #e2e3e5;
            color: #41464b;
        }

        .btn-secondary:hover {
            background-color: #d3d6d8;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Add Department</h2>

    <form action="${pageContext.request.contextPath}/department/save" method="post">

        <label>Department Name</label>
        <input type="text" name="name" required />

        <div class="actions">
            <button type="submit" class="btn btn-save">
                Save Department
            </button>

            <a href="${pageContext.request.contextPath}/department/list"
               class="btn btn-secondary">
                Back
            </a>

            <a href="${pageContext.request.contextPath}/"
               class="btn btn-secondary">
                Home
            </a>
        </div>

    </form>

</div>

</body>
</html>
