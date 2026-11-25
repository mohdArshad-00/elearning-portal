package com.elearning.controller;

import com.elearning.dao.EnrollmentDAO;
import com.elearning.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/student/enroll")
public class EnrollmentServlet extends HttpServlet {
    private final EnrollmentDAO enrollmentDAO = new EnrollmentDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User student = (User) req.getSession().getAttribute("currentUser");
        String courseIdStr = req.getParameter("courseId");
        try {
            int courseId = Integer.parseInt(courseIdStr);
            enrollmentDAO.enroll(student.getId(), courseId);
            resp.sendRedirect(req.getContextPath() + "/student/learn?courseId=" + courseId);
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/courses");
        }
    }
}
