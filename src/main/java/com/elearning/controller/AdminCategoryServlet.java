package com.elearning.controller;

import com.elearning.dao.CategoryDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(urlPatterns = {"/admin/categories", "/admin/category/save", "/admin/category/delete"})
public class AdminCategoryServlet extends HttpServlet {
    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("categories", categoryDAO.findAll());
        req.getRequestDispatcher("/WEB-INF/views/admin/categories.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/admin/category/delete".equals(path)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                categoryDAO.delete(id);
            } catch (NumberFormatException ignored) {}
        } else if ("/admin/category/save".equals(path)) {
            String idParam = req.getParameter("id");
            String name = req.getParameter("name");
            String description = req.getParameter("description");
            if (name != null && !name.trim().isEmpty()) {
                if (idParam != null && !idParam.isEmpty()) {
                    categoryDAO.update(Integer.parseInt(idParam), name.trim(), description != null ? description.trim() : "");
                } else {
                    categoryDAO.create(name.trim(), description != null ? description.trim() : "");
                }
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/categories");
    }
}
