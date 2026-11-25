package com.elearning.controller;

import com.elearning.dao.UserDAO;
import com.elearning.model.User;
import com.elearning.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User current = (User) req.getSession().getAttribute("currentUser");
        User fresh = userDAO.findById(current.getId());
        req.getSession().setAttribute("currentUser", fresh);
        req.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User current = (User) req.getSession().getAttribute("currentUser");
        String action = req.getParameter("action");

        if ("password".equals(action)) {
            String currentPw = req.getParameter("currentPassword");
            String newPw = req.getParameter("newPassword");
            String confirmPw = req.getParameter("confirmPassword");

            User dbUser = userDAO.findById(current.getId());
            if (!PasswordUtil.verifyPassword(currentPw, dbUser.getPasswordHash())) {
                req.setAttribute("error", "Current password is incorrect.");
            } else if (newPw == null || newPw.length() < 6) {
                req.setAttribute("error", "New password must be at least 6 characters.");
            } else if (!newPw.equals(confirmPw)) {
                req.setAttribute("error", "New passwords do not match.");
            } else {
                userDAO.updatePassword(current.getId(), PasswordUtil.hashPassword(newPw));
                req.setAttribute("success", "Password updated successfully.");
            }
        } else {
            String fullName = req.getParameter("fullName");
            String bio = req.getParameter("bio");
            if (fullName != null && !fullName.trim().isEmpty()) {
                userDAO.updateProfile(current.getId(), fullName.trim(), bio != null ? bio.trim() : "");
                req.getSession().setAttribute("currentUser", userDAO.findById(current.getId()));
                req.setAttribute("success", "Profile updated successfully.");
            } else {
                req.setAttribute("error", "Full name cannot be empty.");
            }
        }
        req.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(req, resp);
    }
}
