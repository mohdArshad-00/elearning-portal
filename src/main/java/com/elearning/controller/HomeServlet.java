package com.elearning.controller;

import com.elearning.dao.CategoryDAO;
import com.elearning.dao.CourseDAO;
import com.elearning.dao.EnrollmentDAO;
import com.elearning.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(urlPatterns = {"", "/home", "/about"})
public class HomeServlet extends HttpServlet {
    private final CourseDAO courseDAO = new CourseDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final UserDAO userDAO = new UserDAO();
    private final EnrollmentDAO enrollmentDAO = new EnrollmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/about".equals(path)) {
            req.getRequestDispatcher("/WEB-INF/views/about.jsp").forward(req, resp);
            return;
        }
        req.setAttribute("featuredCourses", courseDAO.findFeatured(6));
        req.setAttribute("categories", categoryDAO.findAll());
        req.setAttribute("totalCourses", courseDAO.countAll());
        req.setAttribute("totalStudents", userDAO.countByRole("STUDENT"));
        req.setAttribute("totalInstructors", userDAO.countByRole("INSTRUCTOR"));
        req.setAttribute("totalEnrollments", enrollmentDAO.countAll());
        req.getRequestDispatcher("/WEB-INF/views/index.jsp").forward(req, resp);
    }
}
