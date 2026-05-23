<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Admin - Ürün Formu</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>
<body>
    <div id="wrapper">
        <jsp:include page="/admin/includes/sidebar.jsp" />
        
        <div id="content">
            <h2 class="mb-4">${product != null ? 'Ürün Düzenle' : 'Yeni Ürün Ekle'}</h2>
            
            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>

            <div class="card border-0 shadow-sm bg-white p-4" style="max-width: 800px;">
                <form action="${pageContext.request.contextPath}/admin/products" method="POST">
                    <input type="hidden" name="id" value="${product.id}">
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold">Ürün Adı</label>
                        <input type="text" name="name" class="form-control" value="${product.name}" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold">Kategori</label>
                        <select name="categoryId" class="form-select" required>
                            <option value="">Seçiniz...</option>
                            <c:forEach var="c" items="${categories}">
                                <option value="${c.id}" ${product.categoryId == c.id ? 'selected' : ''}>${c.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-bold">Fiyat (₺)</label>
                            <input type="number" step="0.01" name="price" class="form-control" value="${product.price}" min="0.01" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-bold">Stok Adedi</label>
                            <input type="number" name="stock" class="form-control" value="${product.stock}" min="0" required>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold">Açıklama</label>
                        <textarea name="description" class="form-control" rows="3">${product.description}</textarea>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold">Görsel URL</label>
                        <input type="url" name="imageUrl" class="form-control" value="${product.imageUrl}">
                    </div>
                    
                    <div class="form-check mb-4">
                        <input class="form-check-input" type="checkbox" name="isActive" id="isActive" ${product == null || product.active ? 'checked' : ''}>
                        <label class="form-check-label" for="isActive">
                            Mağazada Aktif Olarak Görünsün
                        </label>
                    </div>
                    
                    <button type="submit" class="btn btn-primary-custom w-100"><i class="bi bi-save"></i> Kaydet</button>
                </form>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
