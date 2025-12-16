<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Projects</title>
</head>
<body>

<h2>Project List</h2>

<a href="${pageContext.request.contextPath}/project/add">Add Project</a>
<br><br>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Project Name</th>
    </tr>

    <c:forEach var="proj" items="${projects}">
        <tr>
            <td>${proj.id}</td>
            <td>${proj.projectName}</td>
        </tr>
    </c:forEach>

</table>

<br>

<a href="${pageContext.request.contextPath}/">Home</a>

</body>
</html>
