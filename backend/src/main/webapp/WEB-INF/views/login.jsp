<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - NeoBank</title>
    <link rel="stylesheet" href="/css/app.css">
</head>
<body>
    <h1>Login to NeoBank</h1>

    <c:if test="${param.error != null}">
        <p class="error">Invalid email or password.</p>
    </c:if>
    <c:if test="${param.logout != null}">
        <p class="success">You have been logged out.</p>
    </c:if>
    <c:if test="${param.registered != null}">
        <p class="success">Registration successful. Please log in.</p>
    </c:if>

    <form method="post" action="/login">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

        <label for="email">Email</label>
        <input type="email" id="email" name="email" required autofocus>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" required>

        <button type="submit">Login</button>
    </form>

    <p>New here? <a href="/register">Create an account</a></p>
</body>
</html>