package controller;

import dao.UserDAO;
import model.User;
import util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * RegisterServlet (Kayıt Olma Denetleyicisi)
 * Yeni bir kullanıcının sisteme üye olmasını sağlar.
 * /register URL'ine gelen istekleri yönetir.
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    /**
     * Kullanıcı "/register" linkine tıkladığında kayıt formunu (register.jsp) gösterir.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    /**
     * Kullanıcı kayıt formunu doldurup gönderdiğinde çalışır.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Formdan gelen Türkçe karakterlerin bozulmaması için karakter setini UTF-8 yapıyoruz
        request.setCharacterEncoding("UTF-8");
        
        // Form inputlarındaki (name="..." olan kısımlar) verileri değişkene alıyoruz
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // Girdiği email sistemde kayıtlı mı diye veritabanını kontrol et
        if (userDAO.isEmailExists(email)) {
            // Eğer kayıtlıysa hata mesajı ver ve formu tekrar göster
            request.setAttribute("errorMessage", "Bu email adresi zaten kullanılıyor!");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        // Yeni bir kullanıcı (User) nesnesi oluştur ve formdan gelen verilerle içini doldur
        User newUser = new User();
        newUser.setFullName(fullName);
        newUser.setEmail(email);
        
        // Veritabanına kaydetmeden önce şifreyi GÜVENLİK amacıyla şifreliyoruz (hash)
        newUser.setPassword(PasswordUtil.hashPassword(password));
        newUser.setPhone(phone);
        newUser.setAddress(address);
        
        // Uygulamaya web üzerinden kaydolan herkes varsayılan olarak normal "müşteri" olur
        newUser.setRole("customer");

        // Dolu User nesnesini veritabanına kaydetmesi için DAO'ya gönder
        if (userDAO.registerUser(newUser)) {
            // Kayıt başarılıysa, login ekranına "kayıt başarılı" mesajıyla yönlendir
            response.sendRedirect(request.getContextPath() + "/login?success=registered");
        } else {
            // Kayıt başarısızsa hata mesajı göster
            request.setAttribute("errorMessage", "Kayıt sırasında bir hata oluştu.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}
