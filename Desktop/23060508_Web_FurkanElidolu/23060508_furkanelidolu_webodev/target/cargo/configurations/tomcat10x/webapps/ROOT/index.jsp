<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="referrer" content="no-referrer">
    <title>TuruncuSepet - Anasayfa</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body class="d-flex flex-column min-vh-100">

<jsp:include page="/includes/header.jsp" />

<div class="container my-5 flex-grow-1">
    <h2 class="mb-4">Öne Çıkan Ürünler</h2>
    <div class="row row-cols-1 row-cols-md-3 row-cols-lg-4 g-4">
        <c:forEach var="product" items="${products}">
            <div class="col">
                <div class="card product-card">
                    <a href="${pageContext.request.contextPath}/product-detail?id=${product.id}" class="text-decoration-none text-dark">
                        <img src="${product.imageUrl != null ? product.imageUrl : 'https://via.placeholder.com/200'}" class="card-img-top product-image" alt="${product.name}">
                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title text-truncate" title="${product.name}">${product.name}</h5>
                            <p class="product-price mt-auto mb-2"><fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₺"/></p>
                            <c:if test="${product.stock == 0}">
                                <span class="text-danger fw-bold"><i class="bi bi-x-circle"></i> Stokta Yok</span>
                            </c:if>
                        </div>
                    </a>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
