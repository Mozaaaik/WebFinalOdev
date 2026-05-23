package filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * AuthFilter (Yetkilendirme Filtresi)
 * Sadece giriş yapmış olan kullanıcıların (üyelerin) erişebileceği sayfaları korur.
 * urlPatterns kısmında yazan sayfalara girilmeye çalışıldığında otomatik araya girer.
 */
@WebFilter(urlPatterns = {"/cart.jsp", "/my-orders.jsp", "/checkout"})
public class AuthFilter implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    /**
     * İstek belirlenen sayfalara gitmeden hemen ÖNCE bu metot çalışır.
     */
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        // Request ve Response objelerini HTTP türüne çeviriyoruz (Session okuyabilmek için)
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        // Mevcut oturumu al (yoksa null döner)
        HttpSession session = httpRequest.getSession(false);

        // Kullanıcı giriş yapmış mı kontrolü: Session var mı ve içinde "user" verisi var mı?
        boolean isLoggedIn = (session != null && session.getAttribute("user") != null);

        if (isLoggedIn) {
            // Eğer giriş yapmışsa zincirin (chain) devam etmesine izin ver (istediği sayfayı görsün)
            chain.doFilter(request, response);
        } else {
            // Eğer üye girişi yoksa, gizli sayfalara giremez! Direkt Login sayfasına yolla
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
        }
    }

    @Override
    public void destroy() {}
}
