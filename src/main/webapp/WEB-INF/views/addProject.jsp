<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Project</title>
</head>
<body>

<h2>Add Project</h2>

<form action="${pageContext.request.contextPath}/project/save" method="post">

    Project Name:
    <input type="text" name="projectName"/><br><br>

    <input type="submit" value="Save Project"/>

</form>

<br>
<a href="${pageContext.request.contextPath}/project/list">Back</a>
<a href="${pageContext.request.contextPath}/">Home</a>

</body>
</html>
