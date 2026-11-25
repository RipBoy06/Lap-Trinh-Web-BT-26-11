<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <title>${isEdit ? 'Chỉnh Sửa Danh Mục' : 'Thêm Danh Mục Mới'}</title>
</head>
<body>
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card card-custom p-4 shadow-sm">
                <div class="d-flex justify-content-between align-items-center mb-4 border-bottom pb-3">
                    <h3 class="fw-bold text-primary mb-0">
                        <i class="bi ${isEdit ? 'bi-pencil-square' : 'bi-plus-circle'} me-2"></i>
                        ${isEdit ? 'Chỉnh Sửa Danh Mục' : 'Thêm Danh Mục Mới'}
                    </h3>
                    <a href="<c:url value='/admin/categories'/>" class="btn btn-outline-secondary btn-sm">
                        <i class="bi bi-arrow-left me-1"></i>Quay lại danh sách
                    </a>
                </div>

                <form action="<c:url value='/admin/categories/save'/>" method="post" enctype="multipart/form-data" class="needs-validation" novalidate>
                    <c:if test="${isEdit}">
                        <input type="hidden" name="categoryId" value="${category.categoryId}"/>
                        <input type="hidden" name="icon" value="${category.icon}"/>
                    </c:if>

                    <div class="mb-3">
                        <label class="form-label fw-bold">Tên Danh Mục: <span class="text-danger">*</span></label>
                        <input type="text" name="categoryName" class="form-control" placeholder="Nhập tên danh mục (ví dụ: Điện Thoại, Laptop...)" 
                               value="${category.categoryName}" required minlength="2"/>
                        <div class="invalid-feedback">Tên danh mục không được để trống (tối thiểu 2 ký tự).</div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold">Biểu Tượng / Hình Ảnh (Icon):</label>
                        <c:if test="${isEdit && not empty category.icon}">
                            <div class="mb-2">
                                <img src="<c:url value='/image/${category.icon}'/>" class="rounded border shadow-sm" height="80" alt="Current icon"/>
                                <span class="badge bg-light text-muted ms-2">Ảnh hiện tại: ${category.icon}</span>
                            </div>
                        </c:if>
                        <input type="file" name="iconFile" class="form-control" accept="image/*"/>
                        <div class="form-text">Định dạng hỗ trợ: .jpg, .png, .webp (để trống nếu muốn giữ nguyên ảnh cũ).</div>
                    </div>

                    <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-primary px-4">
                            <i class="bi bi-check-circle-fill me-1"></i>${isEdit ? 'Cập Nhật Danh Mục' : 'Lưu Danh Mục'}
                        </button>
                        <a href="<c:url value='/admin/categories'/>" class="btn btn-light px-3">Hủy Bỏ</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Bootstrap 5 Client-Side Validation -->
    <script>
        (function () {
            'use strict';
            var forms = document.querySelectorAll('.needs-validation');
            Array.prototype.slice.call(forms).forEach(function (form) {
                form.addEventListener('submit', function (event) {
                    if (!form.checkValidity()) {
                        event.preventDefault();
                        event.stopPropagation();
                    }
                    form.classList.add('was-validated');
                }, false);
            });
        })();
    </script>
</body>
</html>
