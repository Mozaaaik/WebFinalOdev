package controller;

import dao.ProductDAO;
import model.CartItem;
import model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/cart", "/cart/add", "/cart/update", "/cart/remove"})
public class CartServlet extends HttpServlet {
    private ProductDAO productDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pathInfo = request.getServletPath();
        
        if ("/cart".equals(pathInfo)) {
            request.getRequestDispatcher("/cart.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String pathInfo = request.getServletPath();
        HttpSession session = request.getSession();
        
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }
        
        String productIdStr = request.getParameter("productId");
        if (productIdStr == null || productIdStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/products");
            return;
        }
        
        int productId = Integer.parseInt(productIdStr);
        
        if ("/cart/add".equals(pathInfo)) {
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            Product product = productDAO.findById(productId);
            
            if (product != null && product.isActive()) {
                boolean found = false;
                for (CartItem item : cart) {
                    if (item.getProduct().getId() == productId) {
                        int newQuantity = item.getQuantity() + quantity;
                        if (newQuantity <= product.getStock()) {
                            item.setQuantity(newQuantity);
                        } else {
                            item.setQuantity(product.getStock());
                            session.setAttribute("cartMessage", "Stok miktarından fazla eklenemez!");
                        }
                        found = true;
                        break;
                    }
                }
                
                if (!found) {
                    if (quantity <= product.getStock()) {
                        cart.add(new CartItem(product, quantity));
                    } else {
                        cart.add(new CartItem(product, product.getStock()));
                        session.setAttribute("cartMessage", "Stok miktarından fazla eklenemez!");
                    }
                }
            }
        } else if ("/cart/update".equals(pathInfo)) {
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            for (CartItem item : cart) {
                if (item.getProduct().getId() == productId) {
                    if (quantity > 0 && quantity <= item.getProduct().getStock()) {
                        item.setQuantity(quantity);
                    } else if (quantity > item.getProduct().getStock()) {
                        item.setQuantity(item.getProduct().getStock());
                        session.setAttribute("cartMessage", "Stok miktarından fazla güncellenemez!");
                    } else if (quantity <= 0) {
                        cart.remove(item);
                    }
                    break;
                }
            }
        } else if ("/cart/remove".equals(pathInfo)) {
            cart.removeIf(item -> item.getProduct().getId() == productId);
        }
        
        response.sendRedirect(request.getContextPath() + "/cart");
    }
}
