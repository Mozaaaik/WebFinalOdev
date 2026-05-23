package controller;

import dao.ProductDAO;
import model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * HomeServlet (Anasayfa Denetleyicisi)
 * Kullanıcı websitenin kök dizinine (anasayfasına) girdiğinde tetiklenir.
 * URL adresi "" (boş) olduğu için siteadi.com/ yazıldığında direkt burası açılır.
 */
@WebServlet("")
public class HomeServlet extends HttpServlet {
    private ProductDAO productDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
    }

    /**
     * Anasayfaya girildiğinde çalışır.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Anasayfada kullanıcılara vitrin ürünlerini göstermek için veritabanından en son eklenen 8 ürünü çek
        List<Product> products = productDAO.findAllActive(0, 8);
        
        // Çektiğimiz listeyi JSP sayfasında kullanabilmek için request içine "products" adıyla paketle
        request.setAttribute("products", products);
        
        // Ürünlerle dolu olan paketi (request) index.jsp (anasayfa tasarımı) sayfasına fırlat
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}
