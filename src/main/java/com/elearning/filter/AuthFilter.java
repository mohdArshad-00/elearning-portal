package com.elearning.filter;

import com.elearning.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter(urlPatterns = {"/student/*", "/instructor/*", "/admin/*", "/profile"})
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login?msg=Please+sign+in+to+continue");
            return;
        }

        String path = req.getServletPath();
        if (path.startsWith("/admin") && !"ADMIN".equals(user.getRole())) {
            req.setAttribute("errorCode", 403);
            req.setAttribute("errorMessage", "Access Denied: Admin privileges required.");
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
            return;
        }
        if (path.startsWith("/instructor") && !"INSTRUCTOR".equals(user.getRole())) {
            req.setAttribute("errorCode", 403);
            req.setAttribute("errorMessage", "Access Denied: Instructor privileges required.");
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
            return;
        }
        if (path.startsWith("/student") && !"STUDENT".equals(user.getRole())) {
            req.setAttribute("errorCode", 403);
            req.setAttribute("errorMessage", "Access Denied: Student account required.");
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
            return;
        }

        chain.doFilter(request, response);
    }
}
