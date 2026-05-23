<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="referrer" content="no-referrer">
    <title>TuruncuSepet - Ürün Detayı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body class="d-flex flex-column min-vh-100">
<jsp:include page="/includes/header.jsp" />

<div class="container my-5 flex-grow-1">
    <div class="card border-0 shadow-sm p-4 bg-white">
        <div class="row">
            <div class="col-md-5 text-center">
                <img src="${product.imageUrl != null ? product.imageUrl : 'https://via.placeholder.com/400'}" class="img-fluid rounded" alt="${product.name}" style="max-height: 400px; object-fit: contain;">
            </div>
            <div class="col-md-7">
                <h2 class="fw-bold">${product.name}</h2>
                <hr>
                <h3 class="product-price mb-4"><fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₺"/></h3>
                
                <p class="text-muted mb-4">${product.description}</p>
                
                <c:choose>
                    <c:when test="${product.stock > 0}">
                        <p class="text-success fw-bold"><i class="bi bi-check-circle"></i> Stokta var (${product.stock} adet)</p>
                        <form action="${pageContext.request.contextPath}/cart/add" method="POST" class="d-flex align-items-center mt-4">
                            <input type="hidden" name="productId" value="${product.id}">
                            <div class="me-3" style="width: 100px;">
                                <input type="number" name="quantity" class="form-control" value="1" min="1" max="${product.stock}">
                            </div>
                            <button type="submit" class="btn btn-primary-custom btn-lg w-50">
                                <i class="bi bi-cart-plus"></i> Sepete Ekle
                            </button>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <p class="text-danger fw-bold fs-5"><i class="bi bi-x-circle"></i> Stokta Yok</p>
                        <button class="btn btn-secondary btn-lg w-50" disabled>Sepete Ekle</button>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
