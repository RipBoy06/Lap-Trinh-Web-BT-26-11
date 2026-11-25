<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <title>Quản Lý Người Dùng (Users)</title>
</head>
<body>
    <div class="card card-custom p-4 shadow-sm">
        <!-- Header & Action -->
        <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 border-bottom pb-3 gap-3">
            <div>
                <h3 class="fw-bold text-success mb-1"><i class="bi bi-people-fill me-2"></i>Quản Lý Người Dùng (Users)</h3>
                <span class="text-muted small">Tổng cộng: <b>${totalItems}</b> người dùng</span>
            </div>
            <a href="<c:url value='/admin/users/add'/>" class="btn btn-success shadow-sm">
                <i class="bi bi-person-plus-fill me-1"></i>Thêm Người Dùng Mới
            </a>
        </div>

        <!-- Thanh Tìm Kiếm -->
        <form action="<c:url value='/admin/users'/>" method="get" class="mb-4">
            <div class="row g-2 align-items-center">
                <div class="col-md-5 col-lg-4">
                    <div class="input-group">
                        <span class="input-group-text bg-white"><i class="bi bi-search text-muted"></i></span>
                        <input type="text" name="keyword" class="form-control" placeholder="Tìm theo tài khoản, họ tên, email..." value="${keyword}"/>
                    </div>
                </div>
                <div class="col-auto">
                    <button type="submit" class="btn btn-success"><i class="bi bi-funnel me-1"></i>Tìm Kiếm</button>
                    <c:if test="${not empty keyword}">
                        <a href="<c:url value='/admin/users'/>" class="btn btn-outline-secondary"><i class="bi bi-x-circle me-1"></i>Bỏ Lọc</a>
                    </c:if>
                </div>
            </div>
        </form>

        <!-- Bảng Dữ Liệu Users -->
        <div class="table-responsive">
            <table class="table table-hover align-middle table-custom mb-0">
                <thead>
                    <tr>
                        <th style="width: 60px;">ID</th>
                        <th style="width: 70px;">Avatar</th>
                        <th>Tài Khoản / Họ Tên</th>
                        <th>Email / Số ĐT</th>
                        <th style="width: 120px;">Vai Trò</th>
                        <th style="width: 130px;" class="text-center">Trạng Thái</th>
                        <th style="width: 180px;" class="text-center">Thao Tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${users}" var="u">
                        <tr>
                            <td class="fw-bold text-muted">${u.id}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty u.avatar && u.avatar.startsWith('http')}">
                                        <img src="${u.avatar}" class="rounded-circle border shadow-sm" height="42" width="42" style="object-fit: cover;" alt="avatar"/>
                                    </c:when>
                                    <c:when test="${not empty u.avatar}">
                                        <img src="<c:url value='/image/${u.avatar}'/>" class="rounded-circle border shadow-sm" height="42" width="42" style="object-fit: cover;" alt="avatar"/>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="rounded-circle bg-secondary bg-opacity-25 d-flex align-items-center justify-content-center" style="width: 42px; height: 42px;">
                                            <i class="bi bi-person text-secondary fs-5"></i>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <span class="fw-bold text-dark d-block">${u.userName}</span>
                                <small class="text-muted">${u.fullName}</small>
                            </td>
                            <td>
                                <span class="d-block small"><i class="bi bi-envelope me-1 text-muted"></i>${u.email}</span>
                                <small class="text-muted"><i class="bi bi-telephone me-1"></i>${not empty u.phone ? u.phone : 'Chưa có SĐT'}</small>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${u.roleid == 1}">
                                        <span class="badge bg-danger">Admin</span>
                                    </c:when>
                                    <c:when test="${u.roleid == 2}">
                                        <span class="badge bg-warning text-dark">Manager</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-info text-dark">User</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="text-center">
                                <a href="<c:url value='/admin/users/toggle-status/${u.id}'/>" class="text-decoration-none" title="Bấm để đổi trạng thái">
                                    <c:choose>
                                        <c:when test="${u.status == 1}">
                                            <span class="badge bg-success"><i class="bi bi-check-circle me-1"></i>Hoạt động</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary"><i class="bi bi-lock me-1"></i>Đã Khóa</span>
                                        </c:otherwise>
                                    </c:choose>
                                </a>
                            </td>
                            <td class="text-center">
                                <a href="<c:url value='/admin/users/edit/${u.id}'/>" class="btn btn-sm btn-outline-primary me-1" title="Chỉnh sửa">
                                    <i class="bi bi-pencil-square me-1"></i>Sửa
                                </a>
                                <a href="<c:url value='/admin/users/delete/${u.id}'/>" class="btn btn-sm btn-outline-danger" 
                                   onclick="return confirm('Bạn có chắc muốn xóa người dùng [${u.userName}]?');" title="Xóa">
                                    <i class="bi bi-trash-fill me-1"></i>Xóa
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty users}">
                        <tr>
                            <td colspan="7" class="text-center py-5 text-muted">
                                <i class="bi bi-people fs-2 d-block mb-2"></i>
                                Không tìm thấy người dùng nào phù hợp!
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
                    <li class="page-item ${currentPage <= 0 ? 'disabled' : ''}">
                        <a class="page-link" href="<c:url value='/admin/users?keyword=${keyword}&page=${currentPage - 1}'/>">« Trước</a>
                    </li>
                    <c:forEach begin="0" end="${totalPages - 1}" var="i">
                        <li class="page-item ${currentPage == i ? 'active' : ''}">
                            <a class="page-link" href="<c:url value='/admin/users?keyword=${keyword}&page=${i}'/>">${i + 1}</a>
                        </li>
                    </c:forEach>
                    <li class="page-item ${currentPage >= totalPages - 1 ? 'disabled' : ''}">
                        <a class="page-link" href="<c:url value='/admin/users?keyword=${keyword}&page=${currentPage + 1}'/>">Sau »</a>
                    </li>
                </ul>
            </nav>
        </c:if>
    </div>
</body>
</html>
