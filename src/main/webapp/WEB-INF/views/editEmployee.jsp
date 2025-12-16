<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Employee</title>
</head>
<body>

<h2>Edit Employee</h2>

<form action="${pageContext.request.contextPath}/employee/update" method="post">

    <!-- Hidden ID -->
    <input type="hidden" name="id" value="${employee.id}"/>

    <h3>Employee Details</h3>

    Name:
    <input type="text" name="name" value="${employee.name}"/><br><br>

    Email:
    <input type="text" name="email" value="${employee.email}"/><br><br>

    Salary:
    <input type="number" name="salary" value="${employee.salary}"/><br><br>

    <h3>Aadhar Details</h3>

    Aadhar Number:
    <input type="text"
           name="aadharNumber"
           value="${employee.aadhar.aadharNumber}"/><br><br>

    <h3>Address Details</h3>

    City:
    <input type="text"
           name="city"
           value="${employee.addresses[0].city}"/><br><br>

    State:
    <input type="text"
           name="state"
           value="${employee.addresses[0].state}"/><br><br>

    <input type="submit" value="Update Employee"/>

</form>

<br>
<a href="${pageContext.request.contextPath}/employee/list">Back to List</a>
&nbsp;&nbsp;
<a href="${pageContext.request.contextPath}/">Home</a>

</body>
</html>
