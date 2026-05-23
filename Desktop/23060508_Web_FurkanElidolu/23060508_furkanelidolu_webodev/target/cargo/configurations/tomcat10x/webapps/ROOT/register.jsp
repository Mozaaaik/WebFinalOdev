<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="referrer" content="no-referrer">
    <title>TuruncuSepet - Kayıt Ol</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body class="d-flex flex-column min-vh-100 bg-light">
    <jsp:include page="/includes/header.jsp" />

    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-sm border-0">
                    <div class="card-body p-4">
                        <h3 class="card-title text-center text-orange fw-bold mb-4">Yeni Hesap Oluştur</h3>
                        
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger">${errorMessage}</div>
                        </c:if>
                        
                        <c:if test="${not empty successMessage}">
                            <div class="alert alert-success">${successMessage}</div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/register" method="POST">
                            <div class="mb-3">
                                <label class="form-label fw-bold">Ad Soyad</label>
                                <input type="text" name="fullName" class="form-control" required placeholder="Adınız Soyadınız">
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-bold">E-posta</label>
                                    <input type="email" name="email" class="form-control" required placeholder="ornek@mail.com">
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-bold">Telefon</label>
                                    <input type="text" name="phone" class="form-control" placeholder="05XX XXX XX XX">
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label fw-bold">Şifre</label>
                                <input type="password" name="password" class="form-control" required placeholder="En az 6 karakter">
                            </div>
                            <div class="mb-4">
                                <label class="form-label fw-bold">Adres</label>
                                <textarea name="address" class="form-control" rows="2" placeholder="Teslimat adresi"></textarea>
                            </div>
                            <button type="submit" class="btn btn-primary-custom w-100 py-2 fw-bold">Ücretsiz Kayıt Ol</button>
                        </form>

                        <div class="text-center mt-3">
                            <span class="text-muted">Zaten üye misin?</span> <a href="${pageContext.request.contextPath}/login" class="text-orange fw-bold text-decoration-none">Giriş Yap</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

<jsp:include page="/includes/footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
