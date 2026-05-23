<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<nav id="sidebar">
    <div class="sidebar-header text-center">
        <h4 class="mb-0 text-orange fw-bold">TS Admin</h4>
    </div>
    
    <ul class="list-unstyled components">
        <li class="${pageContext.request.servletPath eq '/admin/dashboard.jsp' ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/dashboard"><i class="bi bi-speedometer2"></i> Dashboard</a>
        </li>
        <li class="${pageContext.request.servletPath.contains('product') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/products"><i class="bi bi-box-seam"></i> Ürünler</a>
        </li>
        <li class="${pageContext.request.servletPath.contains('categor') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/categories"><i class="bi bi-tags"></i> Kategoriler</a>
        </li>
        <li class="${pageContext.request.servletPath.contains('order') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/orders"><i class="bi bi-cart-check"></i> Siparişler</a>
        </li>
        <li class="${pageContext.request.servletPath.contains('user') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/users"><i class="bi bi-people"></i> Kullanıcılar</a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/"><i class="bi bi-globe"></i> Siteye Dön</a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/logout" class="text-danger"><i class="bi bi-box-arrow-left"></i> Çıkış Yap</a>
        </li>
    </ul>
</nav>
