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
     USE ChungCuDB;     SELECT * FROM Users;

     USE ChungCuDB;
ALTER TABLE MonthlyBills ADD water_usage DECIMAL(15,2) NOT NULL DEFAULT 0;

USE ChungCuDB;
GO

-- Tin 1: Khẩn cấp (Sẽ hiện màu đỏ)
INSERT INTO Announcements (title, content, type, admin_id) 
VALUES (N'Sửa chữa máy bơm nước tòa A', N'Do máy bơm trục chính gặp sự cố, tòa A sẽ bị yếu nước từ 22h tối nay đến 5h sáng mai. Rất mong cư dân thông cảm.', 'urgent', 2);

-- Tin 2: Thông báo (Sẽ hiện màu xanh dương)
INSERT INTO Announcements (title, content, type, admin_id) 
VALUES (N'Nhắc nhở nộp phí tháng 3', N'Hiện tại đã có thông báo phí tháng 3. Cư dân vui lòng kiểm tra mục "Chi tiết phí hàng tháng" để hoàn thành đúng hạn.', 'info', 2);

-- Tin 3: Sự kiện (Sẽ hiện màu xanh lá)
INSERT INTO Announcements (title, content, type, admin_id) 
VALUES (N'Hội thảo Phòng cháy chữa cháy', N'BQL tổ chức buổi diễn tập PCCC tại sân chung vào 9h sáng Chủ Nhật tuần này. Kính mời cư dân tham gia.', 'event', 2);

SELECT * FROM Announcements;