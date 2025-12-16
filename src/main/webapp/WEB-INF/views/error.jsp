<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error</title>
</head>
<body>

<h2>Oops! Something went wrong.</h2>

<p>${errorMessage}</p>

<a href="${pageContext.request.contextPath}/index.jsp">Go Home</a>
<a href="${pageContext.request.contextPath}/">Home</a>

</body>
</html>
