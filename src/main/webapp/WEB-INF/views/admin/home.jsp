<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <title>Bảng Điều Khiển Quản Trị</title>
</head>
<body>
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold text-dark mb-1"><i class="bi bi-speedometer2 me-2 text-primary"></i>Bảng Điều Khiển Quản Trị (Admin Dashboard)</h2>
            <p class="text-muted">Tổng quan hệ thống CRUD Spring Boot 3, JPA, Phân trang và Sitemesh 3</p>
        </div>
    </div>

    <!-- Stat Cards -->
    <div class="row g-4 mb-4">
        <div class="col-md-6 col-lg-6">
            <div class="card card-custom p-4 border-start border-primary border-4 shadow-sm">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <span class="text-muted text-uppercase fw-bold small">Tổng Danh Mục (Categories)</span>
                        <h2 class="fw-bold mt-2 mb-0 text-primary">${totalCategories}</h2>
                    </div>
                    <div class="bg-primary bg-opacity-10 p-3 rounded-circle">
                        <i class="bi bi-folder2-open fs-1 text-primary"></i>
                    </div>
                </div>
                <div class="mt-3 pt-3 border-top d-flex justify-content-between align-items-center">
                    <a href="<c:url value='/admin/categories'/>" class="text-decoration-none small fw-bold">Xem chi tiết & Phân trang »</a>
                    <a href="<c:url value='/admin/categories/add'/>" class="btn btn-sm btn-primary">+ Thêm mới</a>
                </div>
            </div>
        </div>

        <div class="col-md-6 col-lg-6">
            <div class="card card-custom p-4 border-start border-success border-4 shadow-sm">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <span class="text-muted text-uppercase fw-bold small">Tổng Người Dùng (Users)</span>
                        <h2 class="fw-bold mt-2 mb-0 text-success">${totalUsers}</h2>
                    </div>
                    <div class="bg-success bg-opacity-10 p-3 rounded-circle">
                        <i class="bi bi-people-fill fs-1 text-success"></i>
                    </div>
                </div>
                <div class="mt-3 pt-3 border-top d-flex justify-content-between align-items-center">
                    <a href="<c:url value='/admin/users'/>" class="text-decoration-none small fw-bold text-success">Xem chi tiết & Phân trang »</a>
                    <a href="<c:url value='/admin/users/add'/>" class="btn btn-sm btn-success">+ Thêm mới</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick info card -->
    <div class="card card-custom p-4 shadow-sm">
        <h5 class="fw-bold mb-3"><i class="bi bi-info-circle-fill text-info me-2"></i>Tính năng nổi bật trong đề tài</h5>
        <div class="row">
            <div class="col-md-6">
                <ul class="list-group list-group-flush">
                    <li class="list-group-item px-0"><i class="bi bi-check-circle-fill text-success me-2"></i>CRUD đầy đủ cho Category & User.</li>
                    <li class="list-group-item px-0"><i class="bi bi-check-circle-fill text-success me-2"></i>Tìm kiếm theo từ khóa linh hoạt.</li>
                    <li class="list-group-item px-0"><i class="bi bi-check-circle-fill text-success me-2"></i>Phân trang dữ liệu phân đoạn chuẩn Spring Data JPA.</li>
                </ul>
            </div>
            <div class="col-md-6">
                <ul class="list-group list-group-flush">
                    <li class="list-group-item px-0"><i class="bi bi-check-circle-fill text-success me-2"></i>Sitemesh 3 Decorator bọc Bootstrap 5 layout.</li>
                    <li class="list-group-item px-0"><i class="bi bi-check-circle-fill text-success me-2"></i>Mã hóa mật khẩu BCrypt cho User.</li>
                    <li class="list-group-item px-0"><i class="bi bi-check-circle-fill text-success me-2"></i>Upload file Multipart và hiển thị qua đường dẫn <code>/image/**</code>.</li>
                </ul>
            </div>
        </div>
    </div>
</body>
</html>
