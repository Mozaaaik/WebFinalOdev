package controller;

import dao.UserDAO;
import model.User;
import util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * LoginServlet (Giriş Yapma Denetleyicisi)
 * Kullanıcının e-posta ve şifresiyle sisteme giriş yapmasını sağlayan
 * controller.
 * /login adresine gelen HTTP isteklerini karşılar.
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO;

    /**
     * Servlet ilk çalıştığında bir kez çağrılır. Veritabanı işlemleri için DAO'yu
     * başlatır.
     */
    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    /**
     * Kullanıcı tarayıcıda doğrudan "/login" adresine girdiğinde çalışır (GET
     * isteği).
     * Sadece login.jsp sayfasını ekranda gösterir.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    /**
     * Kullanıcı login formunu doldurup "Giriş Yap" butonuna bastığında çalışır
     * (POST isteği).
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Formdan gelen email ve şifre verilerini al
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Gelen düz şifreyi, veritabanındaki gibi karmaşık formata (SHA-256) dönüştür
        String hashedPassword = PasswordUtil.hashPassword(password);

        // Bu e-posta ve şifreli koda sahip bir kullanıcı var mı diye veritabanına sor
        User user = userDAO.getUserByEmailAndPassword(email, hashedPassword);

        if (user != null) {
            // Kullanıcı doğru bilgiler girdiyse:
            // Tarayıcı ile sunucu arasında bir Oturum (Session) başlat
            HttpSession session = request.getSession();
            session.setAttribute("user", user); // Giriş yapan kullanıcı bilgilerini oturuma kaydet

            // Eğer giriş yapan kişinin rolü "admin" ise
            if ("admin".equals(user.getRole())) {
                session.setAttribute("admin", user); // Yetki doğrulaması için ekstra admin etiketi koy
                // Admin paneline yönlendir
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
            } else {
                // Normal kullanıcıysa anasayfaya yönlendir
                response.sendRedirect(request.getContextPath() + "/");
            }
        } else {
            // Şifre veya email yanlışsa: Hata mesajı oluştur ve tekrar login sayfasına
            // gönder
            request.setAttribute("errorMessage", "Geçersiz email veya şifre!");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}
