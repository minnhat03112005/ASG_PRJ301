-- Dữ liệu mẫu cho hệ thống quản lý chung cư
USE ChungCuDB;
GO

-- Vai trò
INSERT INTO Roles (code, name) VALUES
('ADMIN', N'Quản trị hệ thống'),
('MANAGEMENT', N'Ban quản lý'),
('STAFF', N'Nhân viên'),
('OWNER', N'Chủ căn hộ'),
('TENANT_REP', N'Người đại diện thuê');

-- Mật khẩu mặc định: 123456 (hash đơn giản - trong thực tế dùng BCrypt)
INSERT INTO Users (username, password, full_name, phone, email, role_id, is_active) VALUES
('admin', '123456', N'Administrator', '0900000001', 'admin@chungcu.vn', 1, 1),
('ql1', '123456', N'Nguyễn Văn Quản Lý', '0900000002', 'ql@chungcu.vn', 2, 1),
('nhanvien1', '123456', N'Trần Thị Lễ Tân', '0900000003', 'letan@chungcu.vn', 3, 1),
('kythuat1', '123456', N'Lê Văn Kỹ Thuật', '0900000004', 'kythuat@chungcu.vn', 3, 1),
('chucanho1', '123456', N'Phạm Văn Chủ', '0900000005', 'chu1@mail.com', 4, 1),
('thue1', '123456', N'Hoàng Thị Thuê', '0900000006', 'thue1@mail.com', 5, 1);

-- Tòa nhà
INSERT INTO Blocks (code, name) VALUES
('A', N'Tòa A'),
('B', N'Tòa B');

-- Căn hộ (owner_id=5 là chủ, tenant_rep_id=6 là người thuê căn A101)
INSERT INTO Apartments (block_id, floor, number, area, owner_id, tenant_rep_id, is_rented) VALUES
(1, 1, '101', 85.5, 5, NULL, 0),
(1, 1, '102', 85.5, 5, 6, 1),
(1, 2, '201', 90.0, NULL, NULL, 0);

-- Thành viên trong căn hộ
INSERT INTO Residents (apartment_id, full_name, relationship, id_card, phone) VALUES
(1, N'Phạm Văn Chủ', N'Chủ hộ', '001099001234', '0900000005'),
(1, N'Nguyễn Thị Vợ', N'Vợ', '001099001235', '0911111111'),
(2, N'Hoàng Thị Thuê', N'Người thuê', '001099001236', '0900000006');

-- Loại phí
INSERT INTO ServiceTypes (code, name, unit_price, unit) VALUES
('SVC', N'Phí dịch vụ chung', 15000, N'm²'),
('WATER', N'Tiền nước', 18000, N'm³'),
('PARKING', N'Gửi xe', 150000, N'tháng/xe');

-- Hóa đơn mẫu (tháng 2/2025)
INSERT INTO MonthlyBills (apartment_id, month, year, service_fee, water_fee, parking_fee, total, status) VALUES
(1, 2, 2025, 1282500, 180000, 150000, 1612500, N'Chưa thanh toán'),
(2, 2, 2025, 1282500, 200000, 300000, 1782500, N'Chưa thanh toán'),
(3, 2, 2025, 1350000, 0, 0, 1350000, N'Chưa thanh toán');

-- Loại yêu cầu
INSERT INTO RequestTypes (code, name) VALUES
('REPAIR', N'Sửa chữa'),
('PARKING_REG', N'Đăng ký gửi xe'),
('MOVE_IN', N'Chuyển đồ vào'),
('MOVE_OUT', N'Chuyển đồ ra');

-- Khung giờ chuyển đồ
INSERT INTO MoveTimeSlots (slot_name, start_time, end_time) VALUES
(N'Sáng (8h-10h)', '08:00', '10:00'),
(N'Chiều (14h-16h)', '14:00', '16:00');
     USE ChungCuDB;
     SELECT * FROM Users;


     USE ChungCuDB;
GO
-- Nhật
-- Chèn yêu cầu mẫu 1: Đang chờ Quản lý duyệt (Sẽ hiện ở trang Quản lý)
INSERT INTO Requests (apartment_id, created_by_user_id, request_type_id, title, description, status, created_at)
VALUES (1, 5, 1, N'Sửa vòi nước bị rò', N'Vòi nước bồn rửa bát bị rỉ nước liên tục', N'Mới tạo', GETDATE());

-- Chèn yêu cầu mẫu 2: Đã giao cho nhân viên (Sẽ hiện ở trang Nhân viên và Quản lý)
-- Giả sử ID của nhân viên nhanvien1 là 3
INSERT INTO Requests (apartment_id, created_by_user_id, request_type_id, title, description, status, assigned_staff_id, created_at)
VALUES (2, 6, 1, N'Hỏng bóng đèn hành lang', N'Bóng đèn trước cửa bị cháy', N'Đã giao', 3, GETDATE());