package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * LogoutServlet (Çıkış Yapma Denetleyicisi)
 * Sisteme giriş yapmış kullanıcının oturumunu güvenli bir şekilde kapatır.
 */
@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    
    /**
     * Kullanıcı çıkış butonuna veya linkine tıkladığında çalışır.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Mevcut olan oturumu (Session) bul. (false parametresi yeni oturum yaratmasını engeller)
        HttpSession session = request.getSession(false);
        
        // Eğer açık bir oturum varsa:
        if (session != null) {
            // invalidate() metodu oturumu tamamen yok eder (kullanıcı çıkış yapmış olur)
            session.invalidate();
        }
        
        // Çıkış yapıldıktan sonra kullanıcıyı tekrar login ekranına yönlendir
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
}
