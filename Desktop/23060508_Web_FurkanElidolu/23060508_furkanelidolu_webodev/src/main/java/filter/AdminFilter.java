package filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * AdminFilter (Yönetici Filtresi)
 * Admin paneline yetkisiz (normal müşteri) girişleri engellemek için kullanılan güvenlik filtresidir.
 * "/admin/" ile başlayan tüm linkleri koruma altına alır.
 */
@WebFilter("/admin/*")
public class AdminFilter implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    /**
     * Kullanıcı "/admin/..." uzantılı herhangi bir sayfaya girmek istediğinde ilk bu metot çalışır.
     */
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        // Giriş yapan kişinin Admin olup olmadığını kontrol ediyoruz.
        // LoginServlet'te eğer kişi adminse oturuma "admin" etiketini kaydetmiştik. Onu arıyoruz.
        boolean isAdmin = (session != null && session.getAttribute("admin") != null);

        if (isAdmin) {
            // Eğer kişide "admin" yetkisi varsa, gitmek istediği sayfaya ulaşmasına izin ver
            chain.doFilter(request, response);
        } else {
            // Eğer normal bir müşteri veya üye olmayan biriyse, yetkisiz hata koduyla Login sayfasına postala
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login?error=unauthorized");
        }
    }

    @Override
    public void destroy() {}
}
