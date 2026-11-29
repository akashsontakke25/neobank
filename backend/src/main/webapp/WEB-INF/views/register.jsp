<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - NeoBank</title>
    <link rel="stylesheet" href="/css/app.css">
</head>
<body>
    <h1>Create your account</h1>

    <form:form method="post" action="/register" modelAttribute="form">
        <label for="fullName">Full name</label>
        <form:input path="fullName" id="fullName"/>
        <form:errors path="fullName" cssClass="error"/>

        <label for="email">Email</label>
        <form:input path="email" id="email"/>
        <form:errors path="email" cssClass="error"/>

        <label for="phone">Mobile number</label>
        <form:input path="phone" id="phone"/>
        <form:errors path="phone" cssClass="error"/>

        <label for="password">Password</label>
        <form:password path="password" id="password"/>
        <form:errors path="password" cssClass="error"/>

        <label for="confirmPassword">Confirm password</label>
        <form:password path="confirmPassword" id="confirmPassword"/>
        <form:errors path="confirmPassword" cssClass="error"/>

        <button type="submit">Register</button>
    </form:form>

    <p><a href="/">Back to home</a></p>
</body>
</html>