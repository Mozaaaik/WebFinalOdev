<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="referrer" content="no-referrer">
    <title>TuruncuSepet - Sepetim</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body class="d-flex flex-column min-vh-100">
<jsp:include page="/includes/header.jsp" />

<div class="container my-5 flex-grow-1">
    <h2 class="mb-4">Sepetim</h2>
    
    <c:if test="${not empty sessionScope.cartMessage}">
        <div class="alert alert-warning alert-dismissible fade show" role="alert">
            ${sessionScope.cartMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="cartMessage" scope="session"/>
    </c:if>
    <c:if test="${not empty param.error}">
        <div class="alert alert-danger">${param.error}</div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger">${errorMessage}</div>
    </c:if>

    <div class="row">
        <div class="col-md-8">
            <div class="card border-0 shadow-sm bg-white p-3">
                <c:choose>
                    <c:when test="${empty sessionScope.cart}">
                        <div class="text-center py-5">
                            <i class="bi bi-cart-x text-muted" style="font-size: 4rem;"></i>
                            <h4 class="mt-3 text-muted">Sepetinizde ürün bulunmamaktadır.</h4>
                            <a href="${pageContext.request.contextPath}/products" class="btn btn-primary-custom mt-3">Alışverişe Başla</a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:set var="totalSum" value="0"/>
                        <c:forEach var="item" items="${sessionScope.cart}">
                            <div class="row align-items-center mb-3 border-bottom pb-3">
                                <div class="col-2 text-center">
                                    <img src="${item.product.imageUrl != null ? item.product.imageUrl : 'https://via.placeholder.com/100'}" class="img-fluid rounded" alt="${item.product.name}" style="max-height:80px; object-fit:contain;">
                                </div>
                                <div class="col-4">
                                    <h6 class="fw-bold mb-1"><a href="${pageContext.request.contextPath}/product-detail?id=${item.product.id}" class="text-dark text-decoration-none">${item.product.name}</a></h6>
                                    <p class="text-muted small mb-0">Stok: ${item.product.stock}</p>
                                </div>
                                <div class="col-3">
                                    <form action="${pageContext.request.contextPath}/cart/update" method="POST" class="d-flex align-items-center">
                                        <input type="hidden" name="productId" value="${item.product.id}">
                                        <input type="number" name="quantity" class="form-control form-control-sm me-2" value="${item.quantity}" min="1" max="${item.product.stock}" style="width: 70px;">
                                        <button type="submit" class="btn btn-sm btn-outline-secondary"><i class="bi bi-arrow-clockwise"></i></button>
                                    </form>
                                </div>
                                <div class="col-2 text-end">
                                    <span class="fw-bold text-orange"><fmt:formatNumber value="${item.totalPrice}" type="currency" currencySymbol="₺"/></span>
                                </div>
                                <div class="col-1 text-end">
                                    <form action="${pageContext.request.contextPath}/cart/remove" method="POST">
                                        <input type="hidden" name="productId" value="${item.product.id}">
                                        <button type="submit" class="btn btn-sm btn-danger"><i class="bi bi-trash"></i></button>
                                    </form>
                                </div>
                            </div>
                            <c:set var="totalSum" value="${totalSum + item.totalPrice}"/>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
        
        <c:if test="${not empty sessionScope.cart}">
            <div class="col-md-4">
                <div class="card border-0 shadow-sm bg-white p-4">
                    <h4 class="mb-4">Sipariş Özeti</h4>
                    <div class="d-flex justify-content-between mb-3">
                        <span>Ürünlerin Toplamı:</span>
                        <span class="fw-bold"><fmt:formatNumber value="${totalSum}" type="currency" currencySymbol="₺"/></span>
                    </div>
                    <div class="d-flex justify-content-between mb-3">
                        <span>Kargo:</span>
                        <span class="text-success fw-bold">Ücretsiz</span>
                    </div>
                    <hr>
                    <div class="d-flex justify-content-between mb-4">
                        <span class="fs-5 fw-bold">Toplam:</span>
                        <span class="fs-4 fw-bold product-price"><fmt:formatNumber value="${totalSum}" type="currency" currencySymbol="₺"/></span>
                    </div>
                    <form action="${pageContext.request.contextPath}/checkout" method="POST">
                        <button type="submit" class="btn btn-primary-custom w-100 btn-lg">Siparişi Tamamla</button>
                    </form>
                </div>
            </div>
        </c:if>
    </div>
</div>

<style>
    .text-orange { color: #10b981; }
</style>

<jsp:include page="/includes/footer.jsp" />
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
