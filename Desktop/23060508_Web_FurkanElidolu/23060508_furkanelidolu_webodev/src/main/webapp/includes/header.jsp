<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">TuruncuSepet</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link fw-medium" href="${pageContext.request.contextPath}/"><i class="bi bi-house fs-5 align-middle"></i> Anasayfa</a>
                </li>
                <li class="nav-item ms-2">
                    <a class="nav-link fw-medium" href="${pageContext.request.contextPath}/products"><i class="bi bi-grid fs-5 align-middle"></i> Tüm Ürünler</a>
                </li>
            </ul>
            
            <form class="d-flex mx-auto" action="${pageContext.request.contextPath}/products" method="GET">
                <input class="form-control search-bar px-4" type="search" name="search" placeholder="Aradığınız ürün, kategori veya markayı yazınız">
                <button class="btn btn-outline-secondary ms-2" style="border-radius:20px;" type="submit"><i class="bi bi-search"></i></button>
            </form>
            
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item me-3">
                    <a class="nav-link" href="${pageContext.request.contextPath}/cart">
                        <i class="bi bi-cart3 fs-5"></i> Sepetim
                        <c:if test="${not empty sessionScope.cart}">
                            <span class="badge badge-orange rounded-pill">${sessionScope.cart.size()}</span>
                        </c:if>
                    </a>
                </li>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                                <i class="bi bi-person fs-5"></i> ${sessionScope.user.fullName}
                            </a>
                            <ul class="dropdown-menu">
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/my-orders">Siparişlerim</a></li>
                                <c:if test="${sessionScope.user.role eq 'admin'}">
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/dashboard.jsp">Admin Paneli</a></li>
                                </c:if>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/logout">Çıkış Yap</a></li>
                            </ul>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/login.jsp"><i class="bi bi-person fs-5"></i> Giriş Yap</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>
