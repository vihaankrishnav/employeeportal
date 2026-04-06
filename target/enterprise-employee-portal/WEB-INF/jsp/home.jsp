<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.example.portal.model.EmployeeProfile" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Portal | Home</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
<jsp:include page="fragments/header.jsp" />
<div class="layout">
    <jsp:include page="fragments/sidebar.jsp" />
    <main class="content">
        <%
            Map summary = (Map) request.getAttribute("summary");
            EmployeeProfile selected = (EmployeeProfile) request.getAttribute("selectedEmployee");
            List<EmployeeProfile> employees = (List<EmployeeProfile>) request.getAttribute("employees");
        %>
        <section class="hero card">
            <h1>Welcome to your enterprise workspace</h1>
            <p class="muted">Browse employee profiles, account details, and internal stories without a database.</p>
            <div class="stats">
                <div class="stat"><span><%= summary.get("employeeCount") %></span><small>Employees</small></div>
                <div class="stat"><span><%= summary.get("storyCount") %></span><small>Stories</small></div>
                <div class="stat"><span><%= summary.get("departmentCount") %></span><small>Departments</small></div>
            </div>
        </section>

        <section class="grid-2">
            <div class="card">
                <div class="section-title">Selected profile</div>
                <h2><%= selected.getFullName() %></h2>
                <p class="muted"><%= selected.getTitle() %> · <%= selected.getDepartment() %></p>
                <p><%= selected.getBio() %></p>
                <a class="btn primary" href="<%= request.getContextPath() %>/app/employee?id=<%= selected.getId() %>">Open profile</a>
            </div>
            <div class="card">
                <div class="section-title">Quick switch</div>
                <div class="mini-grid">
                    <% for (EmployeeProfile emp : employees) { %>
                        <a class="mini-card" href="<%= request.getContextPath() %>/app/employee?id=<%= emp.getId() %>">
                            <strong><%= emp.getProfileName() %></strong>
                            <span><%= emp.getLocation() %></span>
                        </a>
                    <% } %>
                </div>
            </div>
        </section>
    </main>
</div>
</body>
</html>
