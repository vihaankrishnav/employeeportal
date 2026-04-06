<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.example.portal.model.EmployeeProfile" %>
<%@ page import="com.example.portal.model.Story" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Portal | Profile</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
<jsp:include page="fragments/header.jsp" />
<div class="layout">
    <jsp:include page="fragments/sidebar.jsp" />
    <main class="content">
        <%
            EmployeeProfile employee = (EmployeeProfile) request.getAttribute("employee");
            List<Story> stories = (List<Story>) request.getAttribute("stories");
        %>
        <section class="card profile-hero">
            <div class="avatar large"><%= employee.getProfileName().substring(0, 1) %></div>
            <div>
                <h1><%= employee.getFullName() %></h1>
                <p class="muted"><%= employee.getTitle() %> · <%= employee.getDepartment() %></p>
                <p><%= employee.getBio() %></p>
            </div>
        </section>

        <section class="grid-2">
            <div class="card">
                <div class="section-title">Details</div>
                <ul class="detail-list">
                    <li><strong>Profile name:</strong> <%= employee.getProfileName() %></li>
                    <li><strong>Email:</strong> <%= employee.getEmail() %></li>
                    <li><strong>Phone:</strong> <%= employee.getPhone() %></li>
                    <li><strong>Location:</strong> <%= employee.getLocation() %></li>
                    <li><strong>Skill focus:</strong> <%= employee.getSkill() %></li>
                </ul>
            </div>
            <div class="card">
                <div class="section-title">Stories for this profile</div>
                <div class="story-list">
                    <% for (Story story : stories) { %>
                    <div class="story-item">
                        <strong><%= story.getTitle() %></strong>
                        <div class="muted small"><%= story.getDate() %></div>
                        <p><%= story.getSummary() %></p>
                    </div>
                    <% } %>
                </div>
            </div>
        </section>
    </main>
</div>
</body>
</html>
