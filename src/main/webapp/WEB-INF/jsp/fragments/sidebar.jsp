<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.portal.model.EmployeeProfile" %>
<%@ page import="com.example.portal.model.User" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String currentId = (String) request.getAttribute("currentId");
    if (currentId == null) {
        currentId = (String) session.getAttribute("selectedEmployeeId");
    }
    List<EmployeeProfile> employeeList = (List<EmployeeProfile>) request.getAttribute("employees");
    if (employeeList == null) {
        employeeList = new ArrayList<>();
    }
%>
<aside class="sidebar">
    <div class="card compact">
        <div class="muted small">Signed in as</div>
        <h3><%= currentUser != null ? currentUser.getDisplayName() : "Guest" %></h3>
        <p class="muted"><%= currentUser != null ? currentUser.getRole() : "Unknown" %></p>
    </div>

    <div class="card compact">
        <div class="section-title">Profiles</div>
        <div class="profile-list">
            <% for (EmployeeProfile emp : employeeList) { %>
                <a class="profile-item <%= emp.getId().equals(currentId) ? "active" : "" %>"
                   href="<%= request.getContextPath() %>/app/employee?id=<%= emp.getId() %>">
                    <div class="profile-name"><%= emp.getProfileName() %></div>
                    <div class="muted small"><%= emp.getTitle() %></div>
                </a>
            <% } %>
        </div>
    </div>
</aside>
