package com.elearning.controller;

import com.elearning.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(urlPatterns = {"/admin/users", "/admin/user/toggle-status", "/admin/user/delete"})
public class AdminUserServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String role = req.getParameter("role");
        req.setAttribute("users", userDAO.findAll(role));
        req.setAttribute("selectedRole", role);
        req.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            if ("/admin/user/toggle-status".equals(path)) {
                userDAO.toggleActive(id);
            } else if ("/admin/user/delete".equals(path)) {
                userDAO.delete(id);
            }
        } catch (NumberFormatException ignored) {}
        resp.sendRedirect(req.getContextPath() + "/admin/users");
    }
}
