package com.elearning.controller;

import com.elearning.dao.CertificateDAO;
import com.elearning.model.Certificate;
import com.elearning.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(urlPatterns = {"/student/certificates", "/student/certificate/view"})
public class CertificateServlet extends HttpServlet {
    private final CertificateDAO certificateDAO = new CertificateDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User student = (User) req.getSession().getAttribute("currentUser");
        if ("/student/certificate/view".equals(req.getServletPath())) {
            try {
                int certId = Integer.parseInt(req.getParameter("id"));
                Certificate cert = certificateDAO.findById(certId);
                if (cert == null || cert.getStudentId() != student.getId()) {
                    req.setAttribute("errorCode", 403);
                    req.setAttribute("errorMessage", "Certificate not found or unauthorized.");
                    req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
                    return;
                }
                req.setAttribute("certificate", cert);
                req.getRequestDispatcher("/WEB-INF/views/student/certificate-view.jsp").forward(req, resp);
                return;
            } catch (NumberFormatException e) {
                resp.sendRedirect(req.getContextPath() + "/student/certificates");
                return;
            }
        }
        req.setAttribute("certificates", certificateDAO.findByStudent(student.getId()));
        req.getRequestDispatcher("/WEB-INF/views/student/certificates.jsp").forward(req, resp);
    }
}
