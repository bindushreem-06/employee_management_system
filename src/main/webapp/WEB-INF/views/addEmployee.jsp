<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add Employee</title>
</head>
<body>

<h2>Add Employee</h2>

<form action="${pageContext.request.contextPath}/employee/save" method="post">

    <h3>Employee Details</h3>

    Name:
    <input type="text" name="name"/><br><br>

    Email:
    <input type="text" name="email"/><br><br>

    Salary:
    <input type="number" name="salary"/><br><br>

    <h3>Aadhar Details</h3>

    Aadhar Number:
    <input type="text" name="aadharNumber"/><br><br>

    <h3>Address Details</h3>

    City:
    <input type="text" name="city"/><br><br>

    State:
    <input type="text" name="state"/><br><br>

    <input type="submit" value="Save Employee"/>

</form>

<br>
<a href="${pageContext.request.contextPath}/employee/list">Back to Employee List</a>
&nbsp;&nbsp;
<a href="${pageContext.request.contextPath}/">Home</a>

</body>
</html>
