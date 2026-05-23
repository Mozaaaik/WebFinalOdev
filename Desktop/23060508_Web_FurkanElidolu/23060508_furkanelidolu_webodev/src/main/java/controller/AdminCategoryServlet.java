package controller;

import dao.CategoryDAO;
import model.Category;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet({"/admin/categories", "/admin/categories/add", "/admin/categories/edit"})
public class AdminCategoryServlet extends HttpServlet {
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();

        if ("/admin/categories/add".equals(path)) {
            request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
        } else if ("/admin/categories/edit".equals(path)) {
            int id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("category", categoryDAO.findById(id));
            request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
        } else {
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher("/admin/categories.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        boolean isActive = request.getParameter("isActive") != null;

        if (name == null || name.trim().isEmpty()) {
            request.setAttribute("error", "Kategori adı boş olamaz.");
            request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
            return;
        }

        Category c = new Category();
        c.setName(name);
        c.setDescription(description);
        c.setActive(isActive);

        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            c.setId(Integer.parseInt(idStr));
            categoryDAO.update(c);
            request.getSession().setAttribute("successMessage", "Kategori başarıyla güncellendi.");
        } else {
            categoryDAO.insert(c);
            request.getSession().setAttribute("successMessage", "Kategori başarıyla eklendi.");
        }

        response.sendRedirect(request.getContextPath() + "/admin/categories");
    }
}
