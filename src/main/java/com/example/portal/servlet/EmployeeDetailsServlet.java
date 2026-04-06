package com.example.portal.servlet;

import com.example.portal.model.EmployeeProfile;
import com.example.portal.model.Story;
import com.example.portal.repository.DataStore;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "EmployeeDetailsServlet", urlPatterns = {"/app/employee"})
public class EmployeeDetailsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        if (id == null || id.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/app/employees");
            return;
        }

        EmployeeProfile selected = DataStore.getEmployeeById(id);
        if (selected == null) {
            response.sendRedirect(request.getContextPath() + "/app/employees");
            return;
        }

        HttpSession session = request.getSession(true);
        session.setAttribute("selectedEmployeeId", id);

        List<EmployeeProfile> employeeList = DataStore.getEmployees();
        request.setAttribute("employees", employeeList);
        request.setAttribute("currentId", id);
        request.setAttribute("employee", selected);
        request.setAttribute("stories", DataStore.getStoriesForEmployee(id));

        request.getRequestDispatcher("/WEB-INF/jsp/employee-details.jsp").forward(request, response);
    }
}
