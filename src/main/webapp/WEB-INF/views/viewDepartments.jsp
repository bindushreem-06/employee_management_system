<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Departments</title>
</head>
<body>

<h2>Department List</h2>

<a href="${pageContext.request.contextPath}/department/add">Add Department</a>
<br><br>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Name</th>
    </tr>

    <c:forEach var="dept" items="${departments}">
        <tr>
            <td>${dept.id}</td>
            <td>${dept.name}</td>
        </tr>
    </c:forEach>

</table>

<br>
<a href="${pageContext.request.contextPath}/">Home</a>

</body>
</html>
