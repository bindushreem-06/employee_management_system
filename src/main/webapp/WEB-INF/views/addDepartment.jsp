<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<html>
<head>
    <title>Add Department</title>
</head>
<body>

<h2>Add Department</h2>

<form action="${pageContext.request.contextPath}/department/save" method="post">

    Department Name:
    <input type="text" name="name"/><br><br>

    <input type="submit" value="Save Department"/>

</form>

<br>
<a href="${pageContext.request.contextPath}/department/list">Back to Department List</a>
&nbsp;&nbsp;
<a href="${pageContext.request.contextPath}/">Home</a>

</body>
</html>
