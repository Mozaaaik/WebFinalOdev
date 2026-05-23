<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="referrer" content="no-referrer">
    <title>TuruncuSepet - Ürünler</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body class="d-flex flex-column min-vh-100">
<jsp:include page="/includes/header.jsp" />

<div class="container my-5 flex-grow-1">
    <div class="row">
        <!-- Sidebar for Categories -->
        <div class="col-md-3">
            <div class="card border-0 shadow-sm mb-4 bg-white">
                <div class="card-header bg-white fw-bold">
                    Kategoriler
                </div>
                <div class="list-group list-group-flush border-0">
                    <a href="${pageContext.request.contextPath}/products" class="list-group-item list-group-item-action ${empty currentCategoryId ? 'active badge-orange border-0 text-white' : 'border-0'}">Tüm Ürünler</a>
                    <c:forEach var="cat" items="${categories}">
                        <a href="${pageContext.request.contextPath}/products?categoryId=${cat.id}" 
                           class="list-group-item list-group-item-action ${currentCategoryId == cat.id ? 'active badge-orange border-0 text-white' : 'border-0'}">
                            ${cat.name}
                        </a>
                    </c:forEach>
                </div>
            </div>
        </div>
        
        <!-- Products Grid -->
        <div class="col-md-9">
            <c:if test="${not empty searchQuery}">
                <h4 class="mb-4">"${searchQuery}" için arama sonuçları</h4>
            </c:if>
            <c:if test="${empty products}">
                <div class="alert alert-warning">Aradığınız kriterlere uygun ürün bulunamadı.</div>
            </c:if>
            
            <div class="row row-cols-1 row-cols-md-3 g-4">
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
            
            <!-- Pagination -->
            <c:if test="${totalPages > 1}">
                <nav class="mt-5">
                    <ul class="pagination justify-content-center">
                        <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                            <a class="page-link text-orange" href="${pageContext.request.contextPath}/products?page=${currentPage - 1}${not empty currentCategoryId ? '&categoryId='.concat(currentCategoryId) : ''}${not empty searchQuery ? '&search='.concat(searchQuery) : ''}">Önceki</a>
                        </li>
                        <c:forEach begin="1" end="${totalPages}" var="i">
                            <li class="page-item ${currentPage == i ? 'active' : ''}">
                                <a class="page-link ${currentPage == i ? 'bg-orange border-orange text-white' : 'text-orange'}" href="${pageContext.request.contextPath}/products?page=${i}${not empty currentCategoryId ? '&categoryId='.concat(currentCategoryId) : ''}${not empty searchQuery ? '&search='.concat(searchQuery) : ''}">${i}</a>
                            </li>
                        </c:forEach>
                        <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                            <a class="page-link text-orange" href="${pageContext.request.contextPath}/products?page=${currentPage + 1}${not empty currentCategoryId ? '&categoryId='.concat(currentCategoryId) : ''}${not empty searchQuery ? '&search='.concat(searchQuery) : ''}">Sonraki</a>
                        </li>
                    </ul>
                </nav>
            </c:if>
        </div>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
