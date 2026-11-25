package com.elearning.controller;

import com.elearning.dao.*;
import com.elearning.model.Course;
import com.elearning.model.Enrollment;
import com.elearning.model.Lecture;
import com.elearning.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/student/learn", "/student/progress"})
public class LearningServlet extends HttpServlet {
    private final CourseDAO courseDAO = new CourseDAO();
    private final LectureDAO lectureDAO = new LectureDAO();
    private final EnrollmentDAO enrollmentDAO = new EnrollmentDAO();
    private final ProgressDAO progressDAO = new ProgressDAO();
    private final CertificateDAO certificateDAO = new CertificateDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User student = (User) req.getSession().getAttribute("currentUser");
        int courseId;
        try {
            courseId = Integer.parseInt(req.getParameter("courseId"));
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/student/my-courses");
            return;
        }

        if (!enrollmentDAO.isEnrolled(student.getId(), courseId)) {
            resp.sendRedirect(req.getContextPath() + "/course-details?id=" + courseId);
            return;
        }

        Course course = courseDAO.findById(courseId);
        List<Lecture> lectures = lectureDAO.findByCourseWithProgress(courseId, student.getId());
        Enrollment enrollment = enrollmentDAO.findOne(student.getId(), courseId);

        Lecture activeLecture = null;
        String lectureIdParam = req.getParameter("lectureId");
        if (lectureIdParam != null && !lectures.isEmpty()) {
            try {
                int lid = Integer.parseInt(lectureIdParam);
                for (Lecture l : lectures) {
                    if (l.getId() == lid) { activeLecture = l; break; }
                }
            } catch (NumberFormatException ignored) {}
        }
        if (activeLecture == null && !lectures.isEmpty()) {
            activeLecture = lectures.get(0);
        }

        req.setAttribute("course", course);
        req.setAttribute("lectures", lectures);
        req.setAttribute("activeLecture", activeLecture);
        req.setAttribute("enrollment", enrollment);
        req.getRequestDispatcher("/WEB-INF/views/student/learn.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User student = (User) req.getSession().getAttribute("currentUser");
        try {
            int courseId = Integer.parseInt(req.getParameter("courseId"));
            int lectureId = Integer.parseInt(req.getParameter("lectureId"));
            boolean completed = Boolean.parseBoolean(req.getParameter("completed"));

            if (enrollmentDAO.isEnrolled(student.getId(), courseId)) {
                progressDAO.markLectureStatus(student.getId(), lectureId, completed);
                int percent = progressDAO.calculateCourseProgressPercent(student.getId(), courseId);
                boolean isCourseDone = (percent == 100);
                enrollmentDAO.updateProgress(student.getId(), courseId, percent, isCourseDone);
                if (isCourseDone) {
                    certificateDAO.issueIfNotExists(student.getId(), courseId);
                }
            }
            resp.sendRedirect(req.getContextPath() + "/student/learn?courseId=" + courseId + "&lectureId=" + lectureId);
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/student/my-courses");
        }
    }
}
