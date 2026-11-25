package com.elearning.controller;

import com.elearning.dao.CourseDAO;
import com.elearning.dao.EnrollmentDAO;
import com.elearning.model.Course;
import com.elearning.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/instructor/dashboard")
public class InstructorDashboardServlet extends HttpServlet {
    private final CourseDAO courseDAO = new CourseDAO();
    private final EnrollmentDAO enrollmentDAO = new EnrollmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User instructor = (User) req.getSession().getAttribute("currentUser");
        List<Course> myCourses = courseDAO.findByInstructor(instructor.getId());
        long publishedCount = myCourses.stream().filter(Course::isPublished).count();
        int totalLectures = myCourses.stream().mapToInt(Course::getLectureCount).sum();

        req.setAttribute("courses", myCourses);
        req.setAttribute("totalCourses", myCourses.size());
        req.setAttribute("publishedCourses", publishedCount);
        req.setAttribute("totalLectures", totalLectures);
        req.setAttribute("totalStudents", enrollmentDAO.countByInstructor(instructor.getId()));
        req.getRequestDispatcher("/WEB-INF/views/instructor/dashboard.jsp").forward(req, resp);
    }
}
