<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><sitemesh:write property='title'/> - Spring Boot Admin</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        body { min-height: 100vh; display: flex; flex-direction: column; background-color: #f4f6f9; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .admin-sidebar { min-height: calc(100vh - 56px); background: #212529; color: #ced4da; }
        .admin-sidebar .nav-link { color: #adb5bd; padding: 12px 18px; border-radius: 6px; margin-bottom: 4px; font-weight: 500; transition: all 0.2s; }
        .admin-sidebar .nav-link:hover, .admin-sidebar .nav-link.active { background: #0d6efd; color: #ffffff !important; }
        .admin-sidebar .nav-header { font-size: 0.75rem; text-transform: uppercase; color: #6c757d; font-weight: 700; padding: 10px 18px 5px; }
        .main-wrapper { flex: 1; padding: 25px; }
        .card-custom { border: none; border-radius: 10px; box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075); background: #ffffff; }
        .table-custom th { background-color: #f8f9fa; color: #495057; font-weight: 600; text-transform: uppercase; font-size: 0.8rem; border-top: none; }
        .footer-admin { background: #ffffff; border-top: 1px solid #dee2e6; color: #6c757d; padding: 15px 0; font-size: 0.875rem; }
    </style>
    <sitemesh:write property='head'/>
</head>
<body>
    <!-- TOPBAR -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top shadow-sm px-3">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="<c:url value='/admin'/>">
                <i class="bi bi-shield-lock-fill me-2"></i>SPRING BOOT 3 ADMIN
            </a>
            <div class="d-flex align-items-center">
                <span class="text-light me-3 small">
                    <i class="bi bi-person-check-fill me-1 text-success"></i>Xin chào,
                    <b><c:out value="${sessionScope.account.fullName}" default="Administrator"/></b>
                </span>
                <a href="<c:url value='/home'/>" class="btn btn-outline-info btn-sm me-2"><i class="bi bi-house-door me-1"></i>Trang chủ</a>
                <a href="<c:url value='/admin/categories'/>" class="btn btn-outline-light btn-sm me-2"><i class="bi bi-grid me-1"></i>Category</a>
                <a href="<c:url value='/admin/users'/>" class="btn btn-outline-light btn-sm me-2"><i class="bi bi-people me-1"></i>User</a>
                <a href="<c:url value='/logout'/>" class="btn btn-danger btn-sm"><i class="bi bi-box-arrow-right me-1"></i>Đăng xuất</a>
            </div>
        </div>
    </nav>

    <!-- CONTENT WITH SIDEBAR -->
    <div class="container-fluid flex-grow-1 p-0">
        <div class="row g-0">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 admin-sidebar p-3 d-none d-md-block">
                <div class="nav-header">Bảng Điều Khiển</div>
                <nav class="nav flex-column">
                    <a class="nav-link" href="<c:url value='/admin'/>">
                        <i class="bi bi-speedometer2 me-2"></i>Tổng Quan
                    </a>
                </nav>

                <div class="nav-header mt-3">Quản Lý Dữ Liệu</div>
                <nav class="nav flex-column">
                    <a class="nav-link" href="<c:url value='/admin/categories'/>">
                        <i class="bi bi-folder2-open me-2"></i>Quản Lý Categories
                    </a>
                    <a class="nav-link" href="<c:url value='/admin/users'/>">
                        <i class="bi bi-people-fill me-2"></i>Quản Lý Users
                    </a>
                </nav>

                <div class="nav-header mt-3">Thao Tác Nhanh</div>
                <nav class="nav flex-column">
                    <a class="nav-link text-success" href="<c:url value='/admin/categories/add'/>">
                        <i class="bi bi-plus-circle-fill me-2"></i>+ Thêm Category
                    </a>
                    <a class="nav-link text-info" href="<c:url value='/admin/users/add'/>">
                        <i class="bi bi-person-plus-fill me-2"></i>+ Thêm User
                    </a>
                </nav>
            </div>

            <!-- Main Content Area -->
            <div class="col-md-9 col-lg-10 main-wrapper">
                <!-- Flash Messages -->
                <c:if test="${not empty messageSuccess}">
                    <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
                        <i class="bi bi-check-circle-fill me-2"></i>${messageSuccess}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                <c:if test="${not empty messageError}">
                    <div class="alert alert-danger alert-dismissible fade show shadow-sm" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>${messageError}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <!-- Injected Body -->
                <sitemesh:write property='body'/>
            </div>
        </div>
    </div>

    <!-- FOOTER -->
    <footer class="footer-admin text-center">
        <div class="container-fluid">
            <span>© 2026 HCMUTE - Lập Trình Web: Spring Boot 3 & Sitemesh 3 Bootstrap Template | SV: Nguyễn Hoài Hảo</span>
        </div>
    </footer>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
