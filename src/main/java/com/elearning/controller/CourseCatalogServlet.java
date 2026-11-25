package com.elearning.controller;

import com.elearning.dao.CategoryDAO;
import com.elearning.dao.CourseDAO;
import com.elearning.dao.EnrollmentDAO;
import com.elearning.dao.LectureDAO;
import com.elearning.model.Course;
import com.elearning.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(urlPatterns = {"/courses", "/course-details"})
public class CourseCatalogServlet extends HttpServlet {
    private final CourseDAO courseDAO = new CourseDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final LectureDAO lectureDAO = new LectureDAO();
    private final EnrollmentDAO enrollmentDAO = new EnrollmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/course-details".equals(path)) {
            showCourseDetails(req, resp);
            return;
        }

        String keyword = req.getParameter("q");
        String catParam = req.getParameter("category");
        String level = req.getParameter("level");
        Integer categoryId = null;
        if (catParam != null && !catParam.isEmpty()) {
            try { categoryId = Integer.parseInt(catParam); } catch (NumberFormatException ignored) {}
        }

        req.setAttribute("courses", courseDAO.findPublished(keyword, categoryId, level));
        req.setAttribute("categories", categoryDAO.findAll());
        req.setAttribute("selectedCategory", categoryId);
        req.setAttribute("selectedLevel", level);
        req.setAttribute("searchQuery", keyword);
        req.getRequestDispatcher("/WEB-INF/views/courses.jsp").forward(req, resp);
    }

    private void showCourseDetails(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null) {
            resp.sendRedirect(req.getContextPath() + "/courses");
            return;
        }
        int courseId;
        try {
            courseId = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/courses");
            return;
        }

        Course course = courseDAO.findById(courseId);
        if (course == null) {
            req.setAttribute("errorCode", 404);
            req.setAttribute("errorMessage", "Course not found.");
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
            return;
        }

        boolean enrolled = false;
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("currentUser") != null) {
            User user = (User) session.getAttribute("currentUser");
            if ("STUDENT".equals(user.getRole())) {
                enrolled = enrollmentDAO.isEnrolled(user.getId(), courseId);
            }
        }

        req.setAttribute("course", course);
        req.setAttribute("lectures", lectureDAO.findByCourseId(courseId));
        req.setAttribute("isEnrolled", enrolled);
        req.getRequestDispatcher("/WEB-INF/views/course-details.jsp").forward(req, resp);
    }
}
