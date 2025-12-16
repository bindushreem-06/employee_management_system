<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<html>
<head>
    <title>View Employees</title>
</head>
<body>

<h2>Employee List</h2>

<a href="${pageContext.request.contextPath}/employee/add">Add Employee</a>
<br><br>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Salary</th>
        <th>Aadhar Number</th>
        <th>City</th>
        <th>State</th>
        <th>Edit</th>
        <th>Delete</th>
    </tr>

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
            </td>

            <!-- Address -->
            <td>
                <c:if test="${not empty emp.addresses}">
                    ${emp.addresses[0].city}
                </c:if>
            </td>

            <td>
                <c:if test="${not empty emp.addresses}">
                    ${emp.addresses[0].state}
                </c:if>
            </td>

            <!-- Edit -->
            <td>
                <a href="${pageContext.request.contextPath}/employee/edit/${emp.id}">
                    Edit
                </a>
            </td>

            <!-- Delete -->
            <td>
                <a href="${pageContext.request.contextPath}/employee/delete/${emp.id}"
                   onclick="return confirm('Are you sure you want to delete this employee?')">
                    Delete
                </a>
            </td>
        </tr>
    </c:forEach>
</table>

<br>
<a href="${pageContext.request.contextPath}/">Home</a>

</body>
</html>
