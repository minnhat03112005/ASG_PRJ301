# Ứng dụng Quản lý Chung cư (Java Web - MVC, JDBC, SQL Server)

Ứng dụng web quản lý và xử lý yêu cầu của cư dân (căn hộ) cho ban quản lý chung cư.

## Yêu cầu hệ thống

- Java 17+
- Apache Tomcat 10 (hoặc tương thích Servlet 4.0)
- Microsoft SQL Server (chạy schema + data trong thư mục `database/`)

## Cấu trúc dự án (MVC)

- **Model**: `com.chungcu.model` (User, Role, Apartment, Resident, MonthlyBill, Request, RequestProgress, ...)
- **DAO**: `com.chungcu.dao` (kết nối SQL Server qua JDBC trong `com.chungcu.util.DBUtil`)
- **Controller**: `com.chungcu.servlet` (Login, Logout, Admin, Management, Staff, Resident)
- **View**: JSP trong `web/WEB-INF/jsp/`
- **Filter**: `com.chungcu.filter` (AuthFilter, RoleFilter) – quản lý đăng nhập và phân quyền theo session

## Cài đặt và chạy

### 1. Tạo cơ sở dữ liệu SQL Server

- Mở SQL Server Management Studio (hoặc công cụ tương đương), kết nối với server.
- Chạy lần lượt:
  - `database/schema.sql` – tạo database `ChungCuDB` và các bảng.
  - `database/data.sql` – chèn dữ liệu mẫu (vai trò, người dùng, tòa nhà, căn hộ, hóa đơn, loại yêu cầu, …).

### 2. Cấu hình kết nối JDBC

- Sửa trong `web/WEB-INF/web.xml` các tham số:
  - `jdbcUrl`: URL kết nối SQL Server (đổi `localhost`, `1433`, `ChungCuDB` nếu cần).
  - `jdbcUser`: tên đăng nhập SQL (ví dụ `sa`).
  - `jdbcPassword`: mật khẩu SQL.

Ví dụ:

```xml
<context-param>
    <param-name>jdbcUrl</param-name>
    <param-value>jdbc:sqlserver://localhost:1433;databaseName=ChungCuDB;encrypt=true;trustServerCertificate=true;</param-value>
</context-param>
<context-param>
    <param-name>jdbcUser</param-name>
    <param-value>sa</param-value>
</context-param>
<context-param>
    <param-name>jdbcPassword</param-name>
    <param-value>YourPassword</param-value>
</context-param>
```

### 3. Thêm thư viện vào `web/WEB-INF/lib/`

- **SQL Server JDBC Driver**:  
  Tải [Microsoft SQL Server JDBC Driver](https://docs.microsoft.com/en-us/sql/connect/jdbc/download-microsoft-jdbc-driver-for-sql-server) (ví dụ `mssql-jdbc-12.x.x.jre11.jar`) và đặt vào `web/WEB-INF/lib/`.

- **JSTL** (để dùng `<c:forEach>`, `<c:if>`, `<fmt:formatDate>`, … trong JSP):  
  Thêm vào `web/WEB-INF/lib/`:
  - `jakarta.servlet.jsp.jstl-api-2.0.0.jar` (hoặc tương đương API)
  - `jakarta.servlet.jsp.jstl-impl` (implementation, ví dụ GlassFish JSTL impl)

Hoặc dùng JSTL 1.2 (nếu dùng Tomcat 9 / javax):
  - `jstl-1.2.jar`

### 4. Chạy ứng dụng

- Mở dự án trong NetBeans, chọn Run (hoặc Deploy lên Tomcat).
- Ứng dụng chạy tại: `http://localhost:8080/assignment/` (path theo `context.xml`: `path="/assignment"`).
- Trang chủ sẽ chuyển hướng đến `/assignment/login`.

### 5. Tài khoản mẫu (sau khi chạy `data.sql`)

| Vai trò        | Username    | Mật khẩu | Chức năng chính                                      |
|----------------|-------------|----------|------------------------------------------------------|
| Admin          | admin       | 123456   | Quản trị: quản lý người dùng                         |
| Ban quản lý    | ql1         | 123456   | Phê duyệt yêu cầu, gán nhân viên, theo dõi tiến độ   |
| Nhân viên      | nhanvien1   | 123456   | Xử lý yêu cầu được giao, cập nhật tiến độ            |
| Nhân viên KT   | kythuat1    | 123456   | (cùng vai trò nhân viên)                             |
| Chủ căn hộ     | chucanho1   | 123456   | Xem phí dịch vụ, đăng ký yêu cầu, xem căn hộ & cư dân |
| Người thuê ĐD  | thue1       | 123456   | Giống chủ căn hộ (cho căn hộ thuê)                   |

## Phân quyền (Session + Filter)

- **AuthFilter**: Mọi request (trừ `/login`, `/logout`, `/`) đều yêu cầu đăng nhập. Nếu chưa đăng nhập → chuyển về `/login`.
- **RoleFilter**: Kiểm tra vai trò theo URL:
  - `/admin/*` → chỉ **ADMIN**
  - `/management/*` → chỉ **MANAGEMENT**
  - `/staff/*` → chỉ **STAFF**
  - `/resident/*` → chỉ **OWNER** hoặc **TENANT_REP**

Sau đăng nhập, người dùng được lưu trong session (`currentUser`). Trang chủ sau login được chọn theo vai trò (Admin home, Management requests, Staff requests, Resident bills).

## Chức năng theo vai trò

- **Chủ căn hộ / Người đại diện thuê**: Xem phí dịch vụ (dịch vụ, nước, gửi xe) theo tháng; đăng ký yêu cầu (sửa chữa, gửi xe, chuyển đồ vào/ra với khung giờ quy định); xem danh sách căn hộ và thành viên; xem chi tiết và tiến độ từng yêu cầu.
- **Ban quản lý**: Xem toàn bộ yêu cầu; phê duyệt / từ chối; gán nhân viên xử lý; theo dõi tiến độ.
- **Nhân viên**: Xem danh sách yêu cầu được giao; cập nhật trạng thái và ghi chú tiến độ (cư dân xem được).
- **Admin**: Trang quản trị; quản lý người dùng (thêm, sửa, xóa, phân quyền).

## Ghi chú kỹ thuật

- Kết nối DB: JDBC qua `DBUtil.getConnection()`; có thể cấu hình JNDI trong `context.xml` (Resource) nếu dùng DataSource.
- Mật khẩu trong DB đang lưu dạng plain text (phục vụ bài tập); thực tế nên dùng BCrypt hoặc cơ chế hash an toàn.
- Ứng dụng tổ chức theo mô hình MVC, dùng Session và Filter để phân quyền theo loại người dùng.
