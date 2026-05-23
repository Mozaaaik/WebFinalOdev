<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Admin - Siparişler</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>
<body>
    <div id="wrapper">
        <jsp:include page="/admin/includes/sidebar.jsp" />
        
        <div id="content">
            <h2 class="mb-4">Tüm Siparişler</h2>
            
            <div class="card border-0 shadow-sm bg-white">
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>Sipariş No</th>
                                    <th>Müşteri (User ID)</th>
                                    <th>Tarih</th>
                                    <th>Tutar</th>
                                    <th>Durum</th>
                                    <th>İşlemler</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="o" items="${orders}">
                                    <tr>
                                        <td><span class="fw-bold">#${o.id}</span></td>
                                        <td>${o.userId}</td>
                                        <td><fmt:formatDate value="${o.orderDate}" pattern="dd.MM.yyyy HH:mm"/></td>
                                        <td class="fw-bold"><fmt:formatNumber value="${o.totalAmount}" type="currency" currencySymbol="₺"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${o.status eq 'Beklemede'}"><span class="badge bg-warning text-dark">Beklemede</span></c:when>
                                                <c:when test="${o.status eq 'Hazırlanıyor'}"><span class="badge bg-info text-dark">Hazırlanıyor</span></c:when>
                                                <c:when test="${o.status eq 'Kargoya Verildi'}"><span class="badge bg-primary">Kargoya Verildi</span></c:when>
                                                <c:when test="${o.status eq 'Tamamlandı'}"><span class="badge bg-success">Tamamlandı</span></c:when>
                                                <c:otherwise><span class="badge bg-danger">${o.status}</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/admin/orders/detail?id=${o.id}" class="btn btn-sm btn-outline-dark"><i class="bi bi-eye"></i> Detay</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
