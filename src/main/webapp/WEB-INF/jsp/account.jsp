<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.example.portal.model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Portal | Account</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
<jsp:include page="fragments/header.jsp" />
<div class="layout">
    <jsp:include page="fragments/sidebar.jsp" />
    <main class="content">
        <%
            User user = (User) request.getAttribute("user");
        %>
        <div class="card">
            <div class="section-title">Account</div>
            <h2><%= user.getDisplayName() %></h2>
            <ul class="detail-list">
                <li><strong>Username:</strong> <%= user.getUsername() %></li>
                <li><strong>Role:</strong> <%= user.getRole() %></li>
                <li><strong>Access:</strong> Session-based authentication</li>
                <li><strong>Storage:</strong> In-memory repository</li>
            </ul>
        </div>
    </main>
</div>
</body>
</html>
