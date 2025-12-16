<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Employees</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #e8f0ff, #f7eefe);
            min-height: 100vh;
        }

        .container {
            width: 95%;
            max-width: 1200px;
            margin: 40px auto;
            background-color: #ffffff;
            padding: 25px 30px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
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
            padding: 10px 8px;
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

        .action-link {
            text-decoration: none;
            font-weight: 500;
            margin: 0 4px;
        }

        .edit-link {
            color: #0d6efd;
        }

        .edit-link:hover {
            text-decoration: underline;
        }

        .delete-link {
            color: #dc3545;
        }

        .delete-link:hover {
            text-decoration: underline;
        }

        .empty-text {
            color: #999;
            font-style: italic;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Employee List</h2>

    <div class="top-actions">
        <a href="${pageContext.request.contextPath}/employee/add" class="btn btn-add">
            + Add Employee
        </a>

        <a href="${pageContext.request.contextPath}/" class="btn btn-home">
            Home
        </a>
    </div>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Salary</th>
            <th>Aadhar Number</th>
            <th>City</th>
            <th>State</th>
            <th>Department</th>
            <th>Projects</th>
            <th>Edit</th>
            <th>Delete</th>
        </tr>
        </thead>

        <tbody>
        <c:forEach var="emp" items="${employees}">
            <tr>
                <td>${emp.id}</td>
                <td>${emp.name}</td>
                <td>${emp.email}</td>
                <td>${emp.salary}</td>

                <!-- Aadhar -->
                <td>
                    <c:if test="${emp.aadhar != null}">
                        ${emp.aadhar.aadharNumber}
                    </c:if>
                    <c:if test="${emp.aadhar == null}">
                        <span class="empty-text">-</span>
                    </c:if>
                </td>

                <!-- City -->
                <td>
                    <c:if test="${not empty emp.addresses}">
                        ${emp.addresses[0].city}
                    </c:if>
                    <c:if test="${empty emp.addresses}">
                        <span class="empty-text">-</span>
                    </c:if>
                </td>

                <!-- State -->
                <td>
                    <c:if test="${not empty emp.addresses}">
                        ${emp.addresses[0].state}
                    </c:if>
                    <c:if test="${empty emp.addresses}">
                        <span class="empty-text">-</span>
                    </c:if>
                </td>

                <!-- Department -->
                <td>
                    <c:if test="${emp.department != null}">
                        ${emp.department.name}
                    </c:if>
                    <c:if test="${emp.department == null}">
                        <span class="empty-text">-</span>
                    </c:if>
                </td>

                <!-- Projects -->
                <td>
                    <c:if test="${not empty emp.projects}">
                        <c:forEach var="proj" items="${emp.projects}" varStatus="st">
                            ${proj.projectName}
                            <c:if test="${!st.last}">, </c:if>
                        </c:forEach>
                    </c:if>
                    <c:if test="${empty emp.projects}">
                        <span class="empty-text">-</span>
                    </c:if>
                </td>

                <!-- Edit -->
                <td>
                    <a href="${pageContext.request.contextPath}/employee/edit/${emp.id}"
                       class="action-link edit-link">
                        Edit
                    </a>
                </td>

                <!-- Delete -->
                <td>
                    <a href="${pageContext.request.contextPath}/employee/delete/${emp.id}"
                       class="action-link delete-link"
                       onclick="return confirm('Are you sure you want to delete this employee?')">
                        Delete
                    </a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

</div>

</body>
</html>
