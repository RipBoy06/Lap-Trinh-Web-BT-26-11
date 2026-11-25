<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><sitemesh:write property='title'/> - Spring Boot WebApp</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <sitemesh:write property='head'/>
</head>
<body class="bg-light d-flex flex-column min-vh-100">
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
        <div class="container">
            <a class="navbar-brand text-warning fw-bold" href="<c:url value='/home'/>">
                <i class="bi bi-layers-fill me-2"></i>SPRING BOOT WEBAPP
            </a>
            <div class="d-flex align-items-center gap-2">
                <c:choose>
                    <c:when test="${not empty sessionScope.account}">
                        <span class="text-light small me-2">
                            <i class="bi bi-person-circle me-1 text-info"></i>Xin chào, <b>${sessionScope.account.fullName}</b>
                        </span>
                        <c:if test="${sessionScope.account.roleid == 1}">
                            <a href="<c:url value='/admin'/>" class="btn btn-warning btn-sm fw-semibold">
                                <i class="bi bi-speedometer2 me-1"></i>Trang Admin
                            </a>
                        </c:if>
                        <a href="<c:url value='/logout'/>" class="btn btn-outline-danger btn-sm">
                            <i class="bi bi-box-arrow-right me-1"></i>Đăng xuất
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="<c:url value='/login'/>" class="btn btn-outline-light btn-sm">
                            <i class="bi bi-box-arrow-in-right me-1"></i>Đăng nhập
                        </a>
                        <a href="<c:url value='/register'/>" class="btn btn-warning btn-sm fw-semibold">
                            <i class="bi bi-person-plus-fill me-1"></i>Đăng ký
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </nav>

    <main class="flex-grow-1 py-4 container">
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

        <sitemesh:write property='body'/>
    </main>

    <footer class="bg-dark text-white text-center py-3 mt-auto">
        <small>© 2026 HCMUTE - Lập Trình Web: Spring Boot &amp; SiteMesh 3 Bootstrap | SV: Nguyễn Hoài Hảo</small>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
