<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Admin - Kategori Formu</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>
<body>
    <div id="wrapper">
        <jsp:include page="/admin/includes/sidebar.jsp" />
        
        <div id="content">
            <h2 class="mb-4">${category != null ? 'Kategori Düzenle' : 'Yeni Kategori Ekle'}</h2>
            
            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>

            <div class="card border-0 shadow-sm bg-white p-4" style="max-width: 600px;">
                <form action="${pageContext.request.contextPath}/admin/categories" method="POST">
                    <input type="hidden" name="id" value="${category.id}">
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold">Kategori Adı</label>
                        <input type="text" name="name" class="form-control" value="${category.name}" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold">Açıklama</label>
                        <textarea name="description" class="form-control" rows="3">${category.description}</textarea>
                    </div>
                    
                    <div class="form-check mb-4">
                        <input class="form-check-input" type="checkbox" name="isActive" id="isActive" ${category == null || category.active ? 'checked' : ''}>
                        <label class="form-check-label" for="isActive">
                            Kategori Aktif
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
