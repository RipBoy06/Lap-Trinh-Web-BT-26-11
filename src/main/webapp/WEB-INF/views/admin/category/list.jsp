<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <title>Quản Lý Danh Mục (Categories)</title>
</head>
<body>
    <div class="card card-custom p-4 shadow-sm">
        <!-- Header & Action -->
        <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 border-bottom pb-3 gap-3">
            <div>
                <h3 class="fw-bold text-primary mb-1"><i class="bi bi-folder2-open me-2"></i>Quản Lý Danh Mục (Categories)</h3>
                <span class="text-muted small">Tổng cộng: <b>${totalItems}</b> danh mục</span>
            </div>
            <a href="<c:url value='/admin/categories/add'/>" class="btn btn-success shadow-sm">
                <i class="bi bi-plus-circle-fill me-1"></i>Thêm Danh Mục Mới
            </a>
        </div>

        <!-- Thanh Tìm Kiếm -->
        <form action="<c:url value='/admin/categories'/>" method="get" class="mb-4">
            <div class="row g-2 align-items-center">
                <div class="col-md-5 col-lg-4">
                    <div class="input-group">
                        <span class="input-group-text bg-white"><i class="bi bi-search text-muted"></i></span>
                        <input type="text" name="keyword" class="form-control" placeholder="Tìm kiếm theo tên danh mục..." value="${keyword}"/>
                    </div>
                </div>
                <div class="col-auto">
                    <button type="submit" class="btn btn-primary"><i class="bi bi-funnel me-1"></i>Tìm Kiếm</button>
                    <c:if test="${not empty keyword}">
                        <a href="<c:url value='/admin/categories'/>" class="btn btn-outline-secondary"><i class="bi bi-x-circle me-1"></i>Bỏ Lọc</a>
                    </c:if>
                </div>
            </div>
        </form>

        <!-- Bảng Dữ Liệu Category -->
        <div class="table-responsive">
            <table class="table table-hover align-middle table-custom mb-0">
                <thead>
                    <tr>
                        <th style="width: 70px;">ID</th>
                        <th style="width: 140px;">Biểu Tượng (Icon)</th>
                        <th>Tên Danh Mục</th>
                        <th style="width: 180px;" class="text-center">Thao Tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${categories}" var="cat" varStatus="stt">
                        <tr>
                            <td class="fw-bold text-muted">${cat.categoryId}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty cat.icon}">
                                        <img src="<c:url value='/image/${cat.icon}'/>" class="rounded shadow-sm border" height="50" width="70" style="object-fit: cover;" alt="${cat.categoryName}"/>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-light text-secondary border">Chưa có icon</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="fw-semibold text-dark">${cat.categoryName}</td>
                            <td class="text-center">
                                <a href="<c:url value='/admin/categories/edit/${cat.categoryId}'/>" class="btn btn-sm btn-outline-primary me-1" title="Chỉnh sửa">
                                    <i class="bi bi-pencil-square me-1"></i>Sửa
                                </a>
                                <a href="<c:url value='/admin/categories/delete/${cat.categoryId}'/>" class="btn btn-sm btn-outline-danger" 
                                   onclick="return confirm('Bạn có chắc muốn xóa danh mục [${cat.categoryName}]?');" title="Xóa">
                                    <i class="bi bi-trash-fill me-1"></i>Xóa
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty categories}">
                        <tr>
                            <td colspan="4" class="text-center py-5 text-muted">
                                <i class="bi bi-inbox fs-2 d-block mb-2"></i>
                                Không tìm thấy danh mục nào phù hợp!
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>

        <!-- Phân Trang (Bootstrap 5 Pagination) -->
        <c:if test="${totalPages > 1}">
            <nav class="mt-4 d-flex justify-content-between align-items-center flex-wrap">
                <span class="text-muted small">
                    Trang <b>${currentPage + 1}</b> / <b>${totalPages}</b>
                </span>
                <ul class="pagination pagination-sm mb-0">
                    <!-- Nút Trước -->
                    <li class="page-item ${currentPage <= 0 ? 'disabled' : ''}">
                        <a class="page-link" href="<c:url value='/admin/categories?keyword=${keyword}&page=${currentPage - 1}'/>">« Trước</a>
                    </li>
                    <!-- Các số trang -->
                    <c:forEach begin="0" end="${totalPages - 1}" var="i">
                        <li class="page-item ${currentPage == i ? 'active' : ''}">
                            <a class="page-link" href="<c:url value='/admin/categories?keyword=${keyword}&page=${i}'/>">${i + 1}</a>
                        </li>
                    </c:forEach>
                    <!-- Nút Sau -->
                    <li class="page-item ${currentPage >= totalPages - 1 ? 'disabled' : ''}">
                        <a class="page-link" href="<c:url value='/admin/categories?keyword=${keyword}&page=${currentPage + 1}'/>">Sau »</a>
                    </li>
                </ul>
            </nav>
        </c:if>
    </div>
</body>
</html>
