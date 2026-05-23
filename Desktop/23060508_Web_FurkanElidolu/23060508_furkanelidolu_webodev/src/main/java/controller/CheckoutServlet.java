package controller;

import dao.OrderDAO;
import model.CartItem;
import model.Order;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private OrderDAO orderDAO;

    @Override
    public void init() {
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/cart.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login?message=Sipariş vermek için giriş yapmalısınız.");
            return;
        }
        
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart?error=Sepetiniz boş.");
            return;
        }
        
        double totalAmount = 0;
        for (CartItem item : cart) {
            totalAmount += item.getTotalPrice();
        }
        
        Order newOrder = new Order();
        newOrder.setUserId(user.getId());
        newOrder.setTotalAmount(totalAmount);
        
        boolean success = orderDAO.createOrder(newOrder, cart);
        
        if (success) {
            session.removeAttribute("cart"); // Sepeti temizle
            session.setAttribute("successMessage", "Siparişiniz başarıyla oluşturuldu!");
            response.sendRedirect(request.getContextPath() + "/my-orders");
        } else {
            request.setAttribute("errorMessage", "Sipariş oluşturulurken bir hata oluştu veya yetersiz stok.");
            request.getRequestDispatcher("/cart.jsp").forward(request, response);
        }
    }
}
