<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employee Dashboard - NeoBank</title>
    <link rel="stylesheet" href="/css/app.css">
</head>
<body>
    <h1>Employee Dashboard</h1>
    <p>Welcome, <c:out value="${user.fullName}"/></p>
    <p>Email: <c:out value="${user.email}"/> | Role: <c:out value="${user.role}"/></p>

    <form method="post" action="/logout">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
        <button type="submit">Logout</button>
    </form>
</body>
</html>
