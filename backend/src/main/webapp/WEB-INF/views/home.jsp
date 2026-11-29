<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title><c:out value="${appName}"/></title>
    <link rel="stylesheet" href="/css/app.css">
</head>
<body>
    <h1>Welcome to <c:out value="${appName}"/></h1>

    <c:if test="${not empty message}">
        <p class="success"><c:out value="${message}"/></p>
    </c:if>

        <p><a href="/login">Login</a> | <a href="/register">Create an account</a></p>
</body>
</html>