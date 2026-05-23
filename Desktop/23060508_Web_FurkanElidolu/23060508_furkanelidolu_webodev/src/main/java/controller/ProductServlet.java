package controller;

import dao.CategoryDAO;
import dao.ProductDAO;
import model.Category;
import model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {
    private ProductDAO productDAO;
    private CategoryDAO categoryDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String categoryIdParam = request.getParameter("categoryId");
        String searchParam = request.getParameter("search");
        String pageParam = request.getParameter("page");
        
        int page = 1;
        int limit = 8; // Her sayfada 8 ürün gösterilecek
        if (pageParam != null && !pageParam.isEmpty()) {
            try {
                page = Integer.parseInt(pageParam);
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        int offset = (page - 1) * limit;

        List<Product> products;
        int totalProducts = 0;
        
        if (searchParam != null && !searchParam.trim().isEmpty()) {
            products = productDAO.searchProducts(searchParam, offset, limit);
            totalProducts = productDAO.countSearchProducts(searchParam);
            request.setAttribute("searchQuery", searchParam);
        } else if (categoryIdParam != null && !categoryIdParam.trim().isEmpty()) {
            int categoryId = Integer.parseInt(categoryIdParam);
            products = productDAO.findByCategoryId(categoryId, offset, limit);
            totalProducts = productDAO.countActiveProductsByCategoryId(categoryId);
            request.setAttribute("currentCategoryId", categoryId);
        } else {
            products = productDAO.findAllActive(offset, limit);
            totalProducts = productDAO.countActiveProducts();
        }
        
        int totalPages = (int) Math.ceil((double) totalProducts / limit);
        
        List<Category> categories = categoryDAO.getAllCategories();
        
        request.setAttribute("products", products);
        request.setAttribute("categories", categories);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        
        request.getRequestDispatcher("/products.jsp").forward(request, response);
    }
}
