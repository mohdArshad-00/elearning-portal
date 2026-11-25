package com.elearning.controller;

import com.elearning.dao.CategoryDAO;
import com.elearning.dao.CourseDAO;
import com.elearning.model.Course;
import com.elearning.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(urlPatterns = {
        "/instructor/courses",
        "/instructor/course/new",
        "/instructor/course/edit",
        "/instructor/course/save",
        "/instructor/course/delete",
        "/instructor/course/toggle-status"
})
public class InstructorCourseServlet extends HttpServlet {
    private final CourseDAO courseDAO = new CourseDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User instructor = (User) req.getSession().getAttribute("currentUser");
        String path = req.getServletPath();

        if ("/instructor/course/new".equals(path)) {
            req.setAttribute("categories", categoryDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/instructor/course-form.jsp").forward(req, resp);
            return;
        }
        if ("/instructor/course/edit".equals(path)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                Course course = courseDAO.findById(id);
                if (course == null || course.getInstructorId() != instructor.getId()) {
                    resp.sendRedirect(req.getContextPath() + "/instructor/courses");
                    return;
                }
                req.setAttribute("course", course);
                req.setAttribute("categories", categoryDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/instructor/course-form.jsp").forward(req, resp);
                return;
            } catch (NumberFormatException e) {
                resp.sendRedirect(req.getContextPath() + "/instructor/courses");
                return;
            }
        }

        req.setAttribute("courses", courseDAO.findByInstructor(instructor.getId()));
        req.getRequestDispatcher("/WEB-INF/views/instructor/courses.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User instructor = (User) req.getSession().getAttribute("currentUser");
        String path = req.getServletPath();

        if ("/instructor/course/delete".equals(path)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                Course c = courseDAO.findById(id);
                if (c != null && c.getInstructorId() == instructor.getId()) {
                    courseDAO.delete(id);
                }
            } catch (NumberFormatException ignored) {}
            resp.sendRedirect(req.getContextPath() + "/instructor/courses");
            return;
        }

        if ("/instructor/course/toggle-status".equals(path)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                Course c = courseDAO.findById(id);
                if (c != null && c.getInstructorId() == instructor.getId()) {
                    courseDAO.togglePublished(id);
                }
            } catch (NumberFormatException ignored) {}
            resp.sendRedirect(req.getContextPath() + "/instructor/courses");
            return;
        }

        // Save (Create or Update)
        String idParam = req.getParameter("id");
        Course course = new Course();
        course.setTitle(req.getParameter("title").trim());
        course.setDescription(req.getParameter("description").trim());
        course.setCategoryId(Integer.parseInt(req.getParameter("categoryId")));
        course.setInstructorId(instructor.getId());
        course.setLevel(req.getParameter("level"));
        course.setDurationHours(Integer.parseInt(req.getParameter("durationHours")));
        String thumb = req.getParameter("thumbnailUrl");
        course.setThumbnailUrl((thumb == null || thumb.trim().isEmpty())
                ? "https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=600" : thumb.trim());
        course.setPublished("on".equals(req.getParameter("published")) || "true".equals(req.getParameter("published")));

        if (idParam != null && !idParam.isEmpty()) {
            course.setId(Integer.parseInt(idParam));
            courseDAO.update(course);
        } else {
            courseDAO.create(course);
        }
        resp.sendRedirect(req.getContextPath() + "/instructor/courses");
    }
}
