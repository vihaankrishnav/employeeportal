<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.portal.model.EmployeeProfile" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Portal | Employees</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
<jsp:include page="fragments/header.jsp" />
<div class="layout">
    <jsp:include page="fragments/sidebar.jsp" />
    <main class="content">
        <div class="card">
            <div class="section-title">Employee directory</div>
            <p class="muted">Each profile below is a separate employee record with its own details.</p>
            <div class="employee-grid">
                <%
                    List<EmployeeProfile> employees = (List<EmployeeProfile>) request.getAttribute("employees");
                    for (EmployeeProfile emp : employees) {
                %>
                <a class="employee-card" href="<%= request.getContextPath() %>/app/employee?id=<%= emp.getId() %>">
                    <div class="avatar"><%= emp.getProfileName().substring(0, 1) %></div>
                    <div>
                        <h3><%= emp.getFullName() %></h3>
                        <p class="muted"><%= emp.getTitle() %></p>
                        <p class="small"><%= emp.getDepartment() %> · <%= emp.getLocation() %></p>
                    </div>
                </a>
                <% } %>
            </div>
        </div>
    </main>
</div>
</body>
</html>
