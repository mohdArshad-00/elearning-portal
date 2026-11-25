package com.elearning.controller;

import com.elearning.dao.CertificateDAO;
import com.elearning.dao.CourseDAO;
import com.elearning.dao.EnrollmentDAO;
import com.elearning.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();
    private final CourseDAO courseDAO = new CourseDAO();
    private final EnrollmentDAO enrollmentDAO = new EnrollmentDAO();
    private final CertificateDAO certificateDAO = new CertificateDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("totalUsers", userDAO.countAll());
        req.setAttribute("totalStudents", userDAO.countByRole("STUDENT"));
        req.setAttribute("totalInstructors", userDAO.countByRole("INSTRUCTOR"));
        req.setAttribute("totalCourses", courseDAO.countAll());
        req.setAttribute("totalEnrollments", enrollmentDAO.countAll());
        req.setAttribute("totalCertificates", certificateDAO.countAll());
        req.setAttribute("recentEnrollments", enrollmentDAO.findRecent(8));
        req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(req, resp);
    }
}
