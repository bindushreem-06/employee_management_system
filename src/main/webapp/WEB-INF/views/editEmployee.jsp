<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Employee</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #e8f0ff, #f7eefe);
            min-height: 100vh;
        }

        .container {
            width: 90%;
            max-width: 700px;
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

        h3 {
            color: #495057;
            margin-top: 25px;
            margin-bottom: 10px;
            border-bottom: 1px solid #eee;
            padding-bottom: 5px;
        }

        label {
            display: block;
            margin-top: 12px;
            font-size: 14px;
            color: #555;
        }

        input[type="text"],
        input[type="number"],
        select {
            width: 100%;
            padding: 8px 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }

        .checkbox-group {
            margin-top: 10px;
        }

        .checkbox-group label {
            display: block;
            font-weight: normal;
            margin: 6px 0;
        }

        .actions {
            margin-top: 30px;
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

        .btn-update {
            background-color: #d1e7dd;
            color: #0f5132;
        }

        .btn-update:hover {
            background-color: #badbcc;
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

    <h2>Edit Employee</h2>

    <form action="${pageContext.request.contextPath}/employee/update" method="post">

        <!-- Hidden ID -->
        <input type="hidden" name="id" value="${employee.id}" />

        <!-- ================= EMPLOYEE ================= -->
        <h3>Employee Details</h3>

        <label>Name</label>
        <input type="text" name="name" value="${employee.name}" required />

        <label>Email</label>
        <input type="text" name="email" value="${employee.email}" required />

        <label>Salary</label>
        <input type="number" name="salary" value="${employee.salary}" required />

        <!-- ================= AADHAR ================= -->
        <h3>Aadhar Details</h3>

        <label>Aadhar Number</label>
        <input type="text"
               name="aadharNumber"
               value="${employee.aadhar.aadharNumber}"
               required />

        <!-- ================= ADDRESS ================= -->
        <h3>Address Details</h3>

        <label>City</label>
        <input type="text"
               name="city"
               value="${employee.addresses[0].city}"
               required />

        <label>State</label>
        <input type="text"
               name="state"
               value="${employee.addresses[0].state}"
               required />

        <!-- ================= DEPARTMENT ================= -->
        <h3>Department</h3>

        <select name="departmentId" required>
            <c:forEach var="dept" items="${departments}">
                <option value="${dept.id}"
                    <c:if test="${employee.department != null && dept.id == employee.department.id}">
                        selected
                    </c:if>
                >
                    ${dept.name}
                </option>
            </c:forEach>
        </select>

        <!-- ================= PROJECTS ================= -->
        <h3>Projects</h3>

        <div class="checkbox-group">
            <c:forEach var="proj" items="${projects}">
                <label>
                    <input type="checkbox"
                           name="projectIds"
                           value="${proj.id}"
                           <c:forEach var="ep" items="${employee.projects}">
                               <c:if test="${ep.id == proj.id}">
                                   checked
                               </c:if>
                           </c:forEach>
                    />
                    ${proj.projectName}
                </label>
            </c:forEach>
        </div>

        <!-- ================= ACTIONS ================= -->
        <div class="actions">
            <button type="submit" class="btn btn-update">
                Update Employee
            </button>

            <a href="${pageContext.request.contextPath}/employee/list"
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
