<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng Ký Tài Khoản</title>
</head>
<body>
<div class="row justify-content-center align-items-center py-3">
    <div class="col-md-7 col-lg-5">
        <div class="card border-0 shadow-sm rounded-3">
            <div class="card-header bg-dark text-white text-center py-3 rounded-top-3">
                <h4 class="mb-0 fw-bold"><i class="bi bi-person-plus-fill me-2 text-warning"></i>ĐĂNG KÝ TÀI KHOẢN</h4>
            </div>
            <div class="card-body p-4">
                <form action="<c:url value='/register'/>" method="post" class="needs-validation" novalidate>
                    <div class="mb-3">
                        <label for="userName" class="form-label fw-semibold">Tên đăng nhập <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" id="userName" name="userName"
                               value="${userName}" placeholder="Ví dụ: nguyenvana" required minlength="3">
                        <div class="invalid-feedback">Tên đăng nhập phải có ít nhất 3 ký tự!</div>
                    </div>

                    <div class="mb-3">
                        <label for="fullName" class="form-label fw-semibold">Họ và tên <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" id="fullName" name="fullName"
                               value="${fullName}" placeholder="Nhập họ và tên đầy đủ" required>
                        <div class="invalid-feedback">Vui lòng nhập họ và tên!</div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="email" class="form-label fw-semibold">Email <span class="text-danger">*</span></label>
                            <input type="email" class="form-control" id="email" name="email"
                                   value="${email}" placeholder="email@example.com" required>
                            <div class="invalid-feedback">Vui lòng nhập đúng định dạng email!</div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="phone" class="form-label fw-semibold">Số điện thoại</label>
                            <input type="tel" class="form-control" id="phone" name="phone"
                                   value="${phone}" placeholder="09xxxxxxxx">
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="passWord" class="form-label fw-semibold">Mật khẩu <span class="text-danger">*</span></label>
                            <input type="password" class="form-control" id="passWord" name="passWord"
                                   placeholder="Tối thiểu 6 ký tự" required minlength="6">
                            <div class="invalid-feedback">Mật khẩu phải có ít nhất 6 ký tự!</div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="confirmPassword" class="form-label fw-semibold">Xác nhận mật khẩu <span class="text-danger">*</span></label>
                            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword"
                                   placeholder="Nhập lại mật khẩu" required minlength="6">
                            <div class="invalid-feedback">Vui lòng xác nhận mật khẩu!</div>
                        </div>
                    </div>

                    <div class="d-grid gap-2 mt-2">
                        <button type="submit" class="btn btn-success fw-semibold py-2">
                            <i class="bi bi-check-circle-fill me-1"></i>Đăng Ký Tài Khoản
                        </button>
                    </div>
                </form>

                <hr class="my-4">
                <div class="text-center small">
                    Đã có tài khoản?
                    <a href="<c:url value='/login'/>" class="text-decoration-none fw-semibold">Đăng nhập tại đây</a>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    (() => {
        'use strict';
        const forms = document.querySelectorAll('.needs-validation');
        Array.from(forms).forEach(form => {
            form.addEventListener('submit', event => {
                const pwd = document.getElementById('passWord');
                const confirm = document.getElementById('confirmPassword');
                if (pwd.value !== confirm.value) {
                    confirm.setCustomValidity('Mật khẩu xác nhận không khớp!');
                } else {
                    confirm.setCustomValidity('');
                }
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
