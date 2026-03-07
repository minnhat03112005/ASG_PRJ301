-- Chạy script này MỘT LẦN để sửa các user đã xóa (is_active=0) trước khi có fix Cách 2
-- Các user đó vẫn giữ username gốc nên gây lỗi trùng khi thêm lại
USE ChungCuDB;
GO

UPDATE Users
SET username = username + '_deleted_' + CAST(id AS varchar(10))
WHERE is_active = 0 AND username NOT LIKE '%_deleted_%';
