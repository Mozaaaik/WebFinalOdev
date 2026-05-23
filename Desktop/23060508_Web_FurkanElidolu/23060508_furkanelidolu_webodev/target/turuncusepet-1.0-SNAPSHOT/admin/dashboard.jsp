<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>
<body>
    <div id="wrapper">
        <jsp:include page="/admin/includes/sidebar.jsp" />
        
        <div id="content">
            <h2 class="mb-4">Dashboard</h2>
            
            <div class="row g-4 mb-4">
                <div class="col-md-4">
                    <div class="card card-dashboard h-100 bg-white">
                        <div class="card-body d-flex align-items-center">
                            <div class="rounded-circle bg-orange d-flex align-items-center justify-content-center p-3 me-3" style="width: 60px; height: 60px;">
                                <i class="bi bi-box-seam fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Toplam Ürün</h6>
                                <h3 class="mb-0 fw-bold">${totalProducts}</h3>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card card-dashboard h-100 bg-white">
                        <div class="card-body d-flex align-items-center">
                            <div class="rounded-circle bg-success text-white d-flex align-items-center justify-content-center p-3 me-3" style="width: 60px; height: 60px;">
                                <i class="bi bi-cash-stack fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Toplam Ciro</h6>
                                <h3 class="mb-0 fw-bold"><fmt:formatNumber value="${totalRevenue}" type="currency" currencySymbol="₺"/></h3>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card card-dashboard h-100 bg-white">
                        <div class="card-body d-flex align-items-center">
                            <div class="rounded-circle bg-danger text-white d-flex align-items-center justify-content-center p-3 me-3" style="width: 60px; height: 60px;">
                                <i class="bi bi-hourglass-split fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Bekleyen Sipariş</h6>
                                <h3 class="mb-0 fw-bold">${pendingOrders}</h3>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card card-dashboard h-100 bg-white">
                        <div class="card-body d-flex align-items-center">
                            <div class="rounded-circle bg-info text-white d-flex align-items-center justify-content-center p-3 me-3" style="width: 60px; height: 60px;">
                                <i class="bi bi-cart-check fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Toplam Sipariş</h6>
                                <h3 class="mb-0 fw-bold">${totalOrders}</h3>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card card-dashboard h-100 bg-white">
                        <div class="card-body d-flex align-items-center">
                            <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center p-3 me-3" style="width: 60px; height: 60px;">
                                <i class="bi bi-people fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Toplam Kullanıcı</h6>
                                <h3 class="mb-0 fw-bold">${totalUsers}</h3>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card card-dashboard h-100 bg-white">
                        <div class="card-body d-flex align-items-center">
                            <div class="rounded-circle bg-secondary text-white d-flex align-items-center justify-content-center p-3 me-3" style="width: 60px; height: 60px;">
                                <i class="bi bi-tags fs-3"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-1">Kategori Sayısı</h6>
                                <h3 class="mb-0 fw-bold">${totalCategories}</h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
