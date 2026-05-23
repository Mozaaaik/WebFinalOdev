<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Admin - Ürünler</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>
<body>
    <div id="wrapper">
        <jsp:include page="/admin/includes/sidebar.jsp" />
        
        <div id="content">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Ürün Yönetimi</h2>
                <a href="${pageContext.request.contextPath}/admin/products/add" class="btn btn-primary-custom"><i class="bi bi-plus-lg"></i> Yeni Ürün Ekle</a>
            </div>
            
            <c:if test="${not empty sessionScope.successMessage}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    ${sessionScope.successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
                <c:remove var="successMessage" scope="session"/>
            </c:if>
            
            <div class="card border-0 shadow-sm bg-white">
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>ID</th>
                                    <th>Görsel</th>
                                    <th>Ürün Adı</th>
                                    <th>Fiyat</th>
                                    <th>Stok</th>
                                    <th>Durum</th>
                                    <th>İşlemler</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="p" items="${products}">
                                    <tr>
                                        <td>${p.id}</td>
                                        <td><img src="${p.imageUrl}" alt="img" width="50" height="50" style="object-fit: contain;"></td>
                                        <td>${p.name}</td>
                                        <td class="fw-bold"><fmt:formatNumber value="${p.price}" type="currency" currencySymbol="₺"/></td>
                                        <td>${p.stock}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${p.active}"><span class="badge bg-success">Aktif</span></c:when>
                                                <c:otherwise><span class="badge bg-danger">Pasif</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/admin/products/edit?id=${p.id}" class="btn btn-sm btn-outline-primary"><i class="bi bi-pencil"></i></a>
                                            <a href="${pageContext.request.contextPath}/admin/products/delete?id=${p.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Bu ürünü silmek/pasife almak istediğinize emin misiniz?');"><i class="bi bi-trash"></i></a>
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
