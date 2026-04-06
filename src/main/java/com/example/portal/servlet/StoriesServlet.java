package com.example.portal.servlet;

import com.example.portal.repository.DataStore;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "StoriesServlet", urlPatterns = {"/app/stories"})
public class StoriesServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("stories", DataStore.getStories());
        req.setAttribute("employees", DataStore.getEmployees());
        req.getRequestDispatcher("/WEB-INF/jsp/stories.jsp").forward(req, resp);
    }
}
