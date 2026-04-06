<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.portal.model.Story" %>
<%@ page import="com.example.portal.model.EmployeeProfile" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Portal | Stories</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
<jsp:include page="fragments/header.jsp" />
<div class="layout">
    <jsp:include page="fragments/sidebar.jsp" />
    <main class="content">
        <div class="card">
            <div class="section-title">Company stories</div>
            <%
                List<EmployeeProfile> employees = (List<EmployeeProfile>) request.getAttribute("employees");
                List<Story> stories = (List<Story>) request.getAttribute("stories");
                for (Story story : stories) {
                    EmployeeProfile emp = null;
                    for (EmployeeProfile e : employees) {
                        if (e.getId().equals(story.getEmployeeId())) { emp = e; break; }
                    }
            %>
            <div class="story-item card-inner">
                <h3><%= story.getTitle() %></h3>
                <div class="muted small"><%= story.getDate() %> · <%= emp != null ? emp.getFullName() : "Unknown" %></div>
                <p><%= story.getSummary() %></p>
            </div>
            <% } %>
        </div>
    </main>
</div>
</body>
</html>
