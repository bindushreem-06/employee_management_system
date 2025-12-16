<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Error</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #fde2e4, #e8f0ff);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .error-container {
            background-color: #ffffff;
            padding: 35px;
            max-width: 500px;
            text-align: center;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
        }

        h2 {
            color: #842029;
            margin-bottom: 15px;
        }

        p {
            color: #555;
            font-size: 14px;
            margin-bottom: 25px;
        }

        .btn {
            text-decoration: none;
            padding: 10px 18px;
            border-radius: 6px;
            font-size: 14px;
            margin: 0 5px;
            display: inline-block;
        }

        .btn-home {
            background-color: #cfe2ff;
            color: #084298;
        }

        .btn-home:hover {
            background-color: #b6d4fe;
        }
    </style>
</head>

<body>

<div class="error-container">

    <h2>Oops! Something went wrong</h2>

    <p>
        <c:out value="${errorMessage}" default="An unexpected error occurred. Please try again later." />
    </p>

    <a href="${pageContext.request.contextPath}/" class="btn btn-home">
        Go to Home
    </a>

</div>

</body>
</html>
