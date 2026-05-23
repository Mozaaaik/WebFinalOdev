<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Admin - Sipariş Detayı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>
<body>
    <div id="wrapper">
        <jsp:include page="/admin/includes/sidebar.jsp" />
        
        <div id="content">
            <h2 class="mb-4">Sipariş Detayı (#${order.id})</h2>
            
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm bg-white p-3">
                        <h5 class="card-title fw-bold border-bottom pb-2">Sipariş Bilgileri</h5>
                        <p class="mb-1"><strong>Tarih:</strong> <fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm"/></p>
                        <p class="mb-1"><strong>Müşteri ID:</strong> ${order.userId}</p>
                        <p class="mb-3"><strong>Toplam Tutar:</strong> <span class="fs-5 text-orange fw-bold"><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="₺"/></span></p>
                        
                        <form action="${pageContext.request.contextPath}/admin/orders/update-status" method="POST">
                            <input type="hidden" name="id" value="${order.id}">
                            <div class="mb-2">
                                <label class="fw-bold">Durum Güncelle</label>
                                <select name="status" class="form-select mt-1">
                                    <option value="Beklemede" ${order.status == 'Beklemede' ? 'selected' : ''}>Beklemede</option>
                                    <option value="Hazırlanıyor" ${order.status == 'Hazırlanıyor' ? 'selected' : ''}>Hazırlanıyor</option>
                                    <option value="Kargoya Verildi" ${order.status == 'Kargoya Verildi' ? 'selected' : ''}>Kargoya Verildi</option>
                                    <option value="Tamamlandı" ${order.status == 'Tamamlandı' ? 'selected' : ''}>Tamamlandı</option>
                                    <option value="İptal Edildi" ${order.status == 'İptal Edildi' ? 'selected' : ''}>İptal Edildi</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary-custom w-100">Güncelle</button>
                        </form>
                    </div>
                </div>
                
                <div class="col-md-8">
                    <div class="card border-0 shadow-sm bg-white p-3">
                        <h5 class="card-title fw-bold border-bottom pb-2">Satın Alınan Ürünler</h5>
                        <table class="table align-middle">
                            <thead>
                                <tr>
                                    <th>Ürün ID</th>
                                    <th>Adet</th>
                                    <th>Birim Fiyat</th>
                                    <th>Ara Toplam</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="item" items="${orderItems}">
                                    <tr>
                                        <td>${item.productId}</td>
                                        <td>${item.quantity}</td>
                                        <td><fmt:formatNumber value="${item.unitPrice}" type="currency" currencySymbol="₺"/></td>
                                        <td class="fw-bold"><fmt:formatNumber value="${item.unitPrice * item.quantity}" type="currency" currencySymbol="₺"/></td>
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
