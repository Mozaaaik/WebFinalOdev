package controller;

import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet({"/admin/orders", "/admin/orders/detail", "/admin/orders/update-status"})
public class AdminOrderServlet extends HttpServlet {
    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();

        if ("/admin/orders/detail".equals(path)) {
            int id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("order", orderDAO.findById(id));
            request.setAttribute("orderItems", orderDAO.findOrderItemsByOrderId(id));
            request.getRequestDispatcher("/admin/order-detail.jsp").forward(request, response);
        } else {
            request.setAttribute("orders", orderDAO.findAllOrders());
            request.getRequestDispatcher("/admin/orders.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if ("/admin/orders/update-status".equals(request.getServletPath())) {
            int id = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");
            orderDAO.updateStatus(id, status);
            response.sendRedirect(request.getContextPath() + "/admin/orders/detail?id=" + id);
        }
    }
}
