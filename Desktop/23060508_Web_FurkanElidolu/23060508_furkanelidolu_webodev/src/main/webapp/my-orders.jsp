<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="referrer" content="no-referrer">
    <title>TuruncuSepet - Siparişlerim</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body class="d-flex flex-column min-vh-100">
<jsp:include page="/includes/header.jsp" />

<div class="container my-5">
    <h2 class="mb-4">Siparişlerim</h2>
    
    <c:if test="${not empty sessionScope.successMessage}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle-fill"></i> ${sessionScope.successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="successMessage" scope="session"/>
    </c:if>
    
    <div class="card border-0 shadow-sm bg-white p-4">
        <c:choose>
            <c:when test="${empty orders}">
                <div class="text-center py-5">
                    <i class="bi bi-box-seam text-muted" style="font-size: 4rem;"></i>
                    <h4 class="mt-3 text-muted">Henüz hiç sipariş vermediniz.</h4>
                    <a href="${pageContext.request.contextPath}/products" class="btn btn-primary-custom mt-3">Alışverişe Başla</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="table table-hover align-middle">
                        <thead class="table-light">
                            <tr>
                                <th>Sipariş No</th>
                                <th>Tarih</th>
                                <th>Durum</th>
                                <th>Toplam Tutar</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="order" items="${orders}">
                                <tr>
                                    <td><strong>#${order.id}</strong></td>
                                    <td><fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${order.status eq 'Beklemede'}"><span class="badge bg-warning text-dark rounded-pill">Beklemede</span></c:when>
                                            <c:when test="${order.status eq 'Hazırlanıyor'}"><span class="badge bg-info text-dark rounded-pill">Hazırlanıyor</span></c:when>
                                            <c:when test="${order.status eq 'Kargoya Verildi'}"><span class="badge bg-primary rounded-pill">Kargoya Verildi</span></c:when>
                                            <c:when test="${order.status eq 'Tamamlandı'}"><span class="badge bg-success rounded-pill">Tamamlandı</span></c:when>
                                            <c:when test="${order.status eq 'İptal Edildi'}"><span class="badge bg-danger rounded-pill">İptal Edildi</span></c:when>
                                            <c:otherwise><span class="badge bg-secondary rounded-pill">${order.status}</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="fw-bold product-price fs-6"><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="₺"/></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
