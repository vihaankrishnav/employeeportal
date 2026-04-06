<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Portal | Login</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body class="auth-bg">
<div class="auth-card">
    <div class="brand">Enterprise Employee Portal</div>
    <h1>Sign in</h1>
    <p class="muted">Demo login with in-memory users. No database required.</p>

    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
    <div class="alert"><%= error %></div>
    <% } %>

    <form method="post" action="<%= request.getContextPath() %>/login" class="form-grid">
        <label>Username
            <input type="text" name="username" placeholder="admin" required>
        </label>
        <label>Password
            <input type="password" name="password" placeholder="admin123" required>
        </label>
        <button type="submit" class="btn primary">Login</button>
    </form>

    <div class="sample-box">
        <strong>Sample users</strong><br>
        admin / admin123<br>
        vishnu / vishnu123<br>
        employee1 / welcome123
    </div>
</div>
</body>
</html>
