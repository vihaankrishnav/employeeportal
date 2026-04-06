<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<header class="topbar">
    <div>
        <div class="brand">Enterprise Employee Portal</div>
        <div class="muted small">Jakarta Servlet + JSP | Tomcat 10.1 | Maven WAR</div>
    </div>
    <div class="topbar-actions">
        <a class="btn" href="<%= request.getContextPath() %>/app/home">Home</a>
        <a class="btn" href="<%= request.getContextPath() %>/app/employees">Employees</a>
        <a class="btn" href="<%= request.getContextPath() %>/app/stories">Stories</a>
        <a class="btn" href="<%= request.getContextPath() %>/app/account">Account</a>
        <a class="btn danger" href="<%= request.getContextPath() %>/logout">Logout</a>
    </div>
</header>
