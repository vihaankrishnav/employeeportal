package com.example.portal.servlet;

import com.example.portal.model.EmployeeProfile;
import com.example.portal.model.User;
import com.example.portal.repository.DataStore;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "HomeServlet", urlPatterns = {"/app/home"})
public class HomeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        String selectedEmployeeId = (String) session.getAttribute("selectedEmployeeId");
        EmployeeProfile selectedEmployee = DataStore.getEmployeeById(selectedEmployeeId);
        if (selectedEmployee == null) {
            selectedEmployee = DataStore.getEmployees().stream().findFirst().orElse(null);
            if (selectedEmployee != null) {
                session.setAttribute("selectedEmployeeId", selectedEmployee.getId());
            }
        }

        req.setAttribute("user", user);
        req.setAttribute("selectedEmployee", selectedEmployee);
        req.setAttribute("employees", DataStore.getEmployees());
        req.setAttribute("summary", DataStore.dashboardSummary());
        req.getRequestDispatcher("/WEB-INF/jsp/home.jsp").forward(req, resp);
    }
}
