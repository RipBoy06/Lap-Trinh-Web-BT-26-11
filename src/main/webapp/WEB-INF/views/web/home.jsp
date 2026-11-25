<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Trang Chủ</title>
</head>
<body>
<div class="row justify-content-center py-4">
    <div class="col-lg-8">
        <div class="card border-0 shadow-sm rounded-3">
            <div class="card-body p-5 text-center">
                <c:choose>
                    <c:when test="${not empty sessionScope.account}">
                        <div class="mb-3">
                            <i class="bi bi-person-circle text-primary" style="font-size: 4rem;"></i>
                        </div>
                        <h2 class="fw-bold mb-2">Xin chào, ${sessionScope.account.fullName}!</h2>
                        <p class="text-muted mb-4">
                            Bạn đang đăng nhập với tài khoản <strong>@${sessionScope.account.userName}</strong>
                            (<c:choose>
                                <c:when test="${sessionScope.account.roleid == 1}"><span class="badge bg-danger">Admin</span></c:when>
                                <c:when test="${sessionScope.account.roleid == 2}"><span class="badge bg-warning text-dark">Manager</span></c:when>
                                <c:otherwise><span class="badge bg-info text-dark">User</span></c:otherwise>
                            </c:choose>)
                        </p>

                        <div class="d-flex justify-content-center gap-3 flex-wrap">
                            <c:if test="${sessionScope.account.roleid == 1}">
                                <a href="<c:url value='/admin'/>" class="btn btn-primary px-4 py-2">
                                    <i class="bi bi-speedometer2 me-2"></i>Vào Trang Quản Trị (Admin)
                                </a>
                            </c:if>
                            <a href="<c:url value='/logout'/>" class="btn btn-outline-danger px-4 py-2">
                                <i class="bi bi-box-arrow-right me-2"></i>Đăng Xuất
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="mb-3">
                            <i class="bi bi-shield-check text-warning" style="font-size: 4rem;"></i>
                        </div>
                        <h2 class="fw-bold mb-2">Chào mừng đến với Spring Boot WebApp</h2>
                        <p class="text-muted mb-4">
                            Hệ thống quản lý Category &amp; User sử dụng Spring Boot, JSP/JSTL, SiteMesh 3 và Bootstrap 5.
                        </p>
                        <div class="d-flex justify-content-center gap-3">
                            <a href="<c:url value='/login'/>" class="btn btn-primary px-4 py-2">
                                <i class="bi bi-box-arrow-in-right me-2"></i>Đăng Nhập
                            </a>
                            <a href="<c:url value='/register'/>" class="btn btn-outline-success px-4 py-2">
                                <i class="bi bi-person-plus-fill me-2"></i>Đăng Ký Tài Khoản
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>
</body>
</html>
