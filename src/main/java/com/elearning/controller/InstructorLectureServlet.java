package com.elearning.controller;

import com.elearning.dao.CourseDAO;
import com.elearning.dao.LectureDAO;
import com.elearning.model.Course;
import com.elearning.model.Lecture;
import com.elearning.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(urlPatterns = {
        "/instructor/lectures",
        "/instructor/lecture/new",
        "/instructor/lecture/edit",
        "/instructor/lecture/save",
        "/instructor/lecture/delete"
})
public class InstructorLectureServlet extends HttpServlet {
    private final CourseDAO courseDAO = new CourseDAO();
    private final LectureDAO lectureDAO = new LectureDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User instructor = (User) req.getSession().getAttribute("currentUser");
        String path = req.getServletPath();

        int courseId;
        try {
            courseId = Integer.parseInt(req.getParameter("courseId"));
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/instructor/courses");
            return;
        }

        Course course = courseDAO.findById(courseId);
        if (course == null || course.getInstructorId() != instructor.getId()) {
            resp.sendRedirect(req.getContextPath() + "/instructor/courses");
            return;
        }
        req.setAttribute("course", course);

        if ("/instructor/lecture/new".equals(path)) {
            int nextOrder = lectureDAO.findByCourseId(courseId).size() + 1;
            req.setAttribute("nextOrder", nextOrder);
            req.getRequestDispatcher("/WEB-INF/views/instructor/lecture-form.jsp").forward(req, resp);
            return;
        }

        if ("/instructor/lecture/edit".equals(path)) {
            try {
                int lectureId = Integer.parseInt(req.getParameter("id"));
                Lecture lecture = lectureDAO.findById(lectureId);
                if (lecture != null && lecture.getCourseId() == courseId) {
                    req.setAttribute("lecture", lecture);
                    req.getRequestDispatcher("/WEB-INF/views/instructor/lecture-form.jsp").forward(req, resp);
                    return;
                }
            } catch (NumberFormatException ignored) {}
            resp.sendRedirect(req.getContextPath() + "/instructor/lectures?courseId=" + courseId);
            return;
        }

        req.setAttribute("lectures", lectureDAO.findByCourseId(courseId));
        req.getRequestDispatcher("/WEB-INF/views/instructor/lectures.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User instructor = (User) req.getSession().getAttribute("currentUser");
        String path = req.getServletPath();
        int courseId = Integer.parseInt(req.getParameter("courseId"));
        Course course = courseDAO.findById(courseId);
        if (course == null || course.getInstructorId() != instructor.getId()) {
            resp.sendRedirect(req.getContextPath() + "/instructor/courses");
            return;
        }

        if ("/instructor/lecture/delete".equals(path)) {
            int lectureId = Integer.parseInt(req.getParameter("id"));
            lectureDAO.delete(lectureId);
            resp.sendRedirect(req.getContextPath() + "/instructor/lectures?courseId=" + courseId);
            return;
        }

        Lecture lecture = new Lecture();
        lecture.setCourseId(courseId);
        lecture.setTitle(req.getParameter("title").trim());
        lecture.setContent(req.getParameter("content").trim());
        lecture.setVideoUrl(req.getParameter("videoUrl") != null ? req.getParameter("videoUrl").trim() : "");
        lecture.setDurationMinutes(Integer.parseInt(req.getParameter("durationMinutes")));
        lecture.setOrderIndex(Integer.parseInt(req.getParameter("orderIndex")));

        String idParam = req.getParameter("id");
        if (idParam != null && !idParam.isEmpty()) {
            lecture.setId(Integer.parseInt(idParam));
            lectureDAO.update(lecture);
        } else {
            lectureDAO.create(lecture);
        }
        resp.sendRedirect(req.getContextPath() + "/instructor/lectures?courseId=" + courseId);
    }
}
