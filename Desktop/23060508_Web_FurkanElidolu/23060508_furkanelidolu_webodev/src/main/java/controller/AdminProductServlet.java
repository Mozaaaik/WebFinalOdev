package controller;

import dao.CategoryDAO;
import dao.ProductDAO;
import model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet({"/admin/products", "/admin/products/add", "/admin/products/edit", "/admin/products/delete"})
public class AdminProductServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();

        if ("/admin/products/add".equals(path)) {
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
        } else if ("/admin/products/edit".equals(path)) {
            int id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("product", productDAO.findById(id));
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
        } else if ("/admin/products/delete".equals(path)) {
            int id = Integer.parseInt(request.getParameter("id"));
            productDAO.deleteOrPassive(id);
            response.sendRedirect(request.getContextPath() + "/admin/products");
        } else {
            request.setAttribute("products", productDAO.getAllProducts());
            request.getRequestDispatcher("/admin/products.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        int categoryId = Integer.parseInt(request.getParameter("categoryId"));
        String imageUrl = request.getParameter("imageUrl");
        boolean isActive = request.getParameter("isActive") != null;

        if (name == null || name.trim().isEmpty() || price <= 0 || stock < 0 || categoryId <= 0) {
            request.setAttribute("error", "Lütfen formu kurallara uygun doldurun (Fiyat > 0, Stok >= 0).");
            request.setAttribute("categories", categoryDAO.getAllCategories());
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
            return;
        }

        Product p = new Product();
        p.setName(name);
        p.setDescription(description);
        p.setPrice(price);
        p.setStock(stock);
        p.setCategoryId(categoryId);
        p.setImageUrl(imageUrl);
        p.setActive(isActive);

        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            p.setId(Integer.parseInt(idStr));
            productDAO.update(p);
            request.getSession().setAttribute("successMessage", "Ürün başarıyla güncellendi.");
        } else {
            productDAO.insert(p);
            request.getSession().setAttribute("successMessage", "Ürün başarıyla eklendi.");
        }

        response.sendRedirect(request.getContextPath() + "/admin/products");
    }
}
