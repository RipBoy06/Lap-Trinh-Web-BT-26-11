<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <title>${isEdit ? 'Chỉnh Sửa Người Dùng' : 'Thêm Người Dùng Mới'}</title>
</head>
<body>
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card card-custom p-4 shadow-sm">
                <div class="d-flex justify-content-between align-items-center mb-4 border-bottom pb-3">
                    <h3 class="fw-bold text-success mb-0">
                        <i class="bi ${isEdit ? 'bi-person-gear' : 'bi-person-plus'} me-2"></i>
                        ${isEdit ? 'Chỉnh Sửa Người Dùng' : 'Thêm Người Dùng Mới'}
                    </h3>
                    <a href="<c:url value='/admin/users'/>" class="btn btn-outline-secondary btn-sm">
                        <i class="bi bi-arrow-left me-1"></i>Quay lại danh sách
                    </a>
                </div>

                <form action="<c:url value='/admin/users/save'/>" method="post" enctype="multipart/form-data" class="needs-validation" novalidate>
                    <c:if test="${isEdit}">
                        <input type="hidden" name="id" value="${user.id}"/>
                        <input type="hidden" name="avatar" value="${user.avatar}"/>
                    </c:if>

                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Tài Khoản (Username): <span class="text-danger">*</span></label>
                            <input type="text" name="userName" class="form-control ${isEdit ? 'bg-light' : ''}" 
                                   value="${user.userName}" ${isEdit ? 'readonly' : 'required minlength="3" pattern="^[a-zA-Z0-9_]+$"'}
                                   placeholder="vd: nguyenvana"/>
                            <div class="invalid-feedback">Tài khoản từ 3 ký tự trở lên (chỉ gồm chữ, số và gạch dưới).</div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-bold">Họ Và Tên: <span class="text-danger">*</span></label>
                            <input type="text" name="fullName" class="form-control" value="${user.fullName}" required minlength="2" placeholder="vd: Nguyễn Văn A"/>
                            <div class="invalid-feedback">Vui lòng nhập họ và tên (tối thiểu 2 ký tự).</div>
                        </div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Email: <span class="text-danger">*</span></label>
                            <input type="email" name="email" class="form-control" value="${user.email}" required placeholder="vd: vana@gmail.com"/>
                            <div class="invalid-feedback">Vui lòng nhập email hợp lệ.</div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-bold">Số Điện Thoại:</label>
                            <input type="tel" name="phone" class="form-control" value="${user.phone}" pattern="^0[0-9]{9}$" placeholder="0xxxxxxxxx (10 số)"/>
                            <div class="invalid-feedback">Số điện thoại phải gồm 10 chữ số bắt đầu bằng số 0.</div>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">
                            Mật Khẩu: <c:if test="${!isEdit}"><span class="text-danger">*</span></c:if>
                        </label>
                        <input type="password" name="newPassword" class="form-control" placeholder="${isEdit ? 'Để trống nếu không muốn đổi mật khẩu' : 'Nhập mật khẩu (tối thiểu 6 ký tự)'}"
                               ${!isEdit ? 'required minlength="6"' : ''}/>
                        <div class="invalid-feedback">Mật khẩu phải từ 6 ký tự trở lên.</div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Vai Trò (Role):</label>
                            <select name="roleid" class="form-select">
                                <option value="3" ${user.roleid == 3 ? 'selected' : ''}>Thành viên (User)</option>
                                <option value="2" ${user.roleid == 2 ? 'selected' : ''}>Quản lý (Manager)</option>
                                <option value="1" ${user.roleid == 1 ? 'selected' : ''}>Quản trị viên (Admin)</option>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-bold">Trạng Thái Tài Khoản:</label>
                            <select name="status" class="form-select">
                                <option value="1" ${user.status == 1 ? 'selected' : ''}>Hoạt động (Active)</option>
                                <option value="0" ${user.status == 0 ? 'selected' : ''}>Khóa (Locked)</option>
                            </select>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold">Ảnh Đại Diện (Avatar):</label>
                        <c:if test="${isEdit && not empty user.avatar}">
                            <div class="mb-2">
                                <c:choose>
                                    <c:when test="${user.avatar.startsWith('http')}">
                                        <img src="${user.avatar}" class="rounded-circle border shadow-sm" height="60" width="60" style="object-fit: cover;" alt="Avatar"/>
                                    </c:when>
                                    <c:otherwise>
                                        <img src="<c:url value='/image/${user.avatar}'/>" class="rounded-circle border shadow-sm" height="60" width="60" style="object-fit: cover;" alt="Avatar"/>
                                    </c:otherwise>
                                </c:choose>
                                <span class="badge bg-light text-muted ms-2">Ảnh hiện tại: ${user.avatar}</span>
                            </div>
                        </c:if>
                        <input type="file" name="avatarFile" class="form-control" accept="image/*"/>
                        <div class="form-text">Định dạng hỗ trợ: .jpg, .png, .webp (để trống nếu muốn giữ nguyên).</div>
                    </div>

                    <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-success px-4">
                            <i class="bi bi-check-circle-fill me-1"></i>${isEdit ? 'Cập Nhật Người Dùng' : 'Lưu Người Dùng'}
                        </button>
                        <a href="<c:url value='/admin/users'/>" class="btn btn-light px-3">Hủy Bỏ</a>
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
