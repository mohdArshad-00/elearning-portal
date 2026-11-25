package com.elearning.controller;

import com.elearning.dao.CertificateDAO;
import com.elearning.dao.EnrollmentDAO;
import com.elearning.model.Certificate;
import com.elearning.model.Enrollment;
import com.elearning.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet(urlPatterns = {"/student/dashboard", "/student/my-courses"})
public class StudentDashboardServlet extends HttpServlet {
    private final EnrollmentDAO enrollmentDAO = new EnrollmentDAO();
    private final CertificateDAO certificateDAO = new CertificateDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User student = (User) req.getSession().getAttribute("currentUser");
        List<Enrollment> enrollments = enrollmentDAO.findByStudent(student.getId());
        List<Certificate> certificates = certificateDAO.findByStudent(student.getId());

        if ("/student/my-courses".equals(req.getServletPath())) {
            String filter = req.getParameter("filter");
            List<Enrollment> filtered = enrollments;
            if ("completed".equals(filter)) {
                filtered = enrollments.stream().filter(Enrollment::isCompleted).collect(Collectors.toList());
            } else if ("in-progress".equals(filter)) {
                filtered = enrollments.stream().filter(e -> !e.isCompleted()).collect(Collectors.toList());
            }
            req.setAttribute("enrollments", filtered);
            req.setAttribute("activeFilter", filter);
            req.getRequestDispatcher("/WEB-INF/views/student/my-courses.jsp").forward(req, resp);
            return;
        }

        long completedCount = enrollments.stream().filter(Enrollment::isCompleted).count();
        req.setAttribute("enrollments", enrollments);
        req.setAttribute("enrolledCount", enrollments.size());
        req.setAttribute("completedCount", completedCount);
        req.setAttribute("certificateCount", certificates.size());
        req.getRequestDispatcher("/WEB-INF/views/student/dashboard.jsp").forward(req, resp);
    }
}
