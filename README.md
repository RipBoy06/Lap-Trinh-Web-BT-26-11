# Spring Boot Admin CRUD - Category & User Management

Dự án Web hoàn thiện các chức năng Quản trị (Role Admin) sử dụng **Spring Boot**, **JSP/JSTL**, kết nối cơ sở dữ liệu **SQL Server**, giao diện áp dụng **SiteMesh 3** với template **Bootstrap 5**.

---

## 📌 Các tính năng chính

### 0. Xác thực & Phân quyền (Authentication & Authorization)
- **Đăng ký (`/register`)**: Form đăng ký tài khoản mới, kiểm tra trùng Username/Email, mã hóa mật khẩu bằng **BCrypt**.
- **Đăng nhập (`/login`)**: Đăng nhập bằng Username hoặc Email, hỗ trợ Remember Me cookie, tự động điều hướng theo quyền (`roleid == 1` vào `/admin`, User thường vào `/home`).
- **Đăng xuất (`/logout`)**: Hủy Session an toàn và chuyển hướng về trang đăng nhập.
- **Phân quyền (`/admin/**`)**: `AdminInterceptor` bảo vệ toàn bộ route Admin, chỉ cho phép tài khoản có `roleid = 1` truy cập.

### 1. Quản lý Danh mục (Category Management - `/admin/categories`)
- **Hiển thị danh sách**: Bảng danh mục với ID, biểu tượng (icon), tên danh mục, hành động.
- **Thêm mới & Cập nhật (CRUD)**: Form Bootstrap có validation, hỗ trợ upload ảnh icon.
- **Tìm kiếm (Search)**: Tìm kiếm danh mục theo từ khóa tên danh mục.
- **Phân trang (Pagination)**: Phân trang linh hoạt (mặc định 5 bản ghi/trang), giữ lại từ khóa tìm kiếm khi chuyển trang.
- **Xóa**: Xóa danh mục với hộp thoại xác nhận an toàn.

### 2. Quản lý Người dùng (User Management - `/admin/users`)
- **Hiển thị danh sách**: Bảng người dùng với Avatar, Username, Họ tên, Email, SĐT, Role (Admin/User badge), Trạng thái, Thao tác.
- **Thêm mới & Cập nhật (CRUD)**:
  - Form validation đầy đủ.
  - Mã hóa mật khẩu an toàn với **BCrypt**.
  - Hỗ trợ upload ảnh đại diện (avatar).
- **Tìm kiếm (Search)**: Tìm kiếm đa trường (Username, Fullname, Email).
- **Phân trang (Pagination)**: Phân trang mượt mà kèm thanh chuyển trang chuẩn Bootstrap.
- **Đổi nhanh trạng thái (Toggle Status)**: Bật/Tắt hoạt động chỉ với 1 click.
- **Xóa**: Xóa người dùng kèm cảnh báo xác nhận.

### 3. Giao diện & Kiến trúc
- **SiteMesh 3 Decorators**:
  - `admin.jsp`: Layout chuẩn cho Admin gồm Sidebar điều hướng, Topbar, Container hiển thị thông báo (Alerts), và Footer.
  - `web.jsp`: Layout chuẩn cho trang người dùng/khách.
- **Bootstrap 5 & FontAwesome**: Giao diện responsive, hiện đại và thân thiện.
- **Spring Data JPA**: Tối ưu hóa truy vấn dữ liệu với `Pageable` và JPQL.
- **File Upload Handler**: Quản lý ảnh tải lên lưu trữ tại thư mục tĩnh ngoài dự án và ánh xạ qua URL `/image/**`.

---

## 🛠 Công nghệ sử dụng
- **Java**: 17
- **Framework**: Spring Boot 3.3.5
- **View Template**: JSP / JSTL (Jakarta EE)
- **Decorator Engine**: SiteMesh 3.2.1
- **Security Utility**: jBCrypt
- **Database**: Microsoft SQL Server
- **ORM**: Spring Data JPA / Hibernate

---

## 🚀 Hướng dẫn cài đặt và chạy ứng dụng

### 1. Cơ sở dữ liệu
Cấu hình trong file `src/main/resources/application.properties`:
```properties
spring.datasource.url=jdbc:sqlserver://localhost:1433;databaseName=ShoppingServiceMVC;encrypt=true;trustServerCertificate=true;
spring.datasource.username=sa
spring.datasource.password=123
```
*Lưu ý:* Đảm bảo SQL Server đang chạy và database `ShoppingServiceMVC` đã có sẵn các bảng `Category` và `[User]`.

### 2. Chạy ứng dụng bằng Maven
Mở terminal tại thư mục dự án:
```bash
mvn spring-boot:run
```

Hoặc đóng gói thành file WAR và chạy:
```bash
mvn clean package -DskipTests
java -jar target/SpringBoot_Admin_CRUD.war
```

### 3. Truy cập các đường dẫn
- **Trang chủ**: [http://localhost:8080/home](http://localhost:8080/home)
- **Đăng nhập**: [http://localhost:8080/login](http://localhost:8080/login)
- **Đăng ký**: [http://localhost:8080/register](http://localhost:8080/register)
- **Trang Dashboard Admin**: [http://localhost:8080/admin](http://localhost:8080/admin)
- **Quản lý Category**: [http://localhost:8080/admin/categories](http://localhost:8080/admin/categories)
- **Quản lý User**: [http://localhost:8080/admin/users](http://localhost:8080/admin/users)
