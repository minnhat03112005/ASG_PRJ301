-- Database: Quản lý chung cư - SQL Server
-- Chạy script này để tạo database và các bảng

USE master;
GO
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'ChungCuDB')
    CREATE DATABASE ChungCuDB;
GO
USE ChungCuDB;
GO

-- Bảng vai trò người dùng
IF OBJECT_ID('dbo.Roles', 'U') IS NOT NULL DROP TABLE dbo.Roles;
CREATE TABLE Roles (
    id INT PRIMARY KEY IDENTITY(1,1),
    code VARCHAR(20) NOT NULL UNIQUE,
    name NVARCHAR(50) NOT NULL
);

-- Bảng người dùng (chủ căn hộ, người thuê đại diện, nhân viên, ban quản lý, admin)
IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL DROP TABLE dbo.Users;
CREATE TABLE Users (
    id INT PRIMARY KEY IDENTITY(1,1),
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name NVARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    role_id INT NOT NULL REFERENCES Roles(id),
    is_active BIT NOT NULL DEFAULT 1,
    created_at DATETIME DEFAULT GETDATE()
);

-- Bảng tòa nhà / block
IF OBJECT_ID('dbo.Blocks', 'U') IS NOT NULL DROP TABLE dbo.Blocks;
CREATE TABLE Blocks (
    id INT PRIMARY KEY IDENTITY(1,1),
    code VARCHAR(10) NOT NULL UNIQUE,
    name NVARCHAR(50) NOT NULL
);

-- Bảng căn hộ
IF OBJECT_ID('dbo.Apartments', 'U') IS NOT NULL DROP TABLE dbo.Apartments;
CREATE TABLE Apartments (
    id INT PRIMARY KEY IDENTITY(1,1),
    block_id INT NOT NULL REFERENCES Blocks(id),
    floor INT NOT NULL,
    number VARCHAR(10) NOT NULL,
    area DECIMAL(10,2) NOT NULL,
    owner_id INT REFERENCES Users(id),
    tenant_rep_id INT REFERENCES Users(id),
    is_rented BIT NOT NULL DEFAULT 0,
    UNIQUE(block_id, floor, number)
);

-- Bảng thành viên trong căn hộ (cư dân)
IF OBJECT_ID('dbo.Residents', 'U') IS NOT NULL DROP TABLE dbo.Residents;
CREATE TABLE Residents (
    id INT PRIMARY KEY IDENTITY(1,1),
    apartment_id INT NOT NULL REFERENCES Apartments(id) ON DELETE CASCADE,
    full_name NVARCHAR(100) NOT NULL,
    relationship NVARCHAR(50),
    id_card VARCHAR(20),
    phone VARCHAR(20),
    created_at DATETIME DEFAULT GETDATE()
);

-- Bảng loại phí dịch vụ
IF OBJECT_ID('dbo.ServiceTypes', 'U') IS NOT NULL DROP TABLE dbo.ServiceTypes;
CREATE TABLE ServiceTypes (
    id INT PRIMARY KEY IDENTITY(1,1),
    code VARCHAR(20) NOT NULL UNIQUE,
    name NVARCHAR(100) NOT NULL,
    unit_price DECIMAL(15,0) NOT NULL,
    unit NVARCHAR(20)
);

-- Bảng hóa đơn / phí dịch vụ hàng tháng theo căn hộ
IF OBJECT_ID('dbo.MonthlyBills', 'U') IS NOT NULL DROP TABLE dbo.MonthlyBills;
CREATE TABLE MonthlyBills (
    id INT PRIMARY KEY IDENTITY(1,1),
    apartment_id INT NOT NULL REFERENCES Apartments(id) ON DELETE CASCADE,
    month INT NOT NULL,
    year INT NOT NULL,
    service_fee DECIMAL(15,0) NOT NULL DEFAULT 0,
    water_fee DECIMAL(15,0) NOT NULL DEFAULT 0,
    parking_fee DECIMAL(15,0) NOT NULL DEFAULT 0,
    total DECIMAL(15,0) NOT NULL,
    status NVARCHAR(20) DEFAULT N'Chưa thanh toán',
    created_at DATETIME DEFAULT GETDATE(),
    UNIQUE(apartment_id, month, year)
);

-- Bảng loại yêu cầu
IF OBJECT_ID('dbo.RequestTypes', 'U') IS NOT NULL DROP TABLE dbo.RequestTypes;
CREATE TABLE RequestTypes (
    id INT PRIMARY KEY IDENTITY(1,1),
    code VARCHAR(30) NOT NULL UNIQUE,
    name NVARCHAR(100) NOT NULL
);

-- Bảng khung giờ chuyển đồ (vào/ra)
IF OBJECT_ID('dbo.MoveTimeSlots', 'U') IS NOT NULL DROP TABLE dbo.MoveTimeSlots;
CREATE TABLE MoveTimeSlots (
    id INT PRIMARY KEY IDENTITY(1,1),
    slot_name NVARCHAR(50) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL
);

-- Bảng yêu cầu từ căn hộ (sửa chữa, trông xe, chuyển đồ, ...)
IF OBJECT_ID('dbo.Requests', 'U') IS NOT NULL DROP TABLE dbo.Requests;
CREATE TABLE Requests (
    id INT PRIMARY KEY IDENTITY(1,1),
    apartment_id INT NOT NULL REFERENCES Apartments(id) ON DELETE CASCADE,
    created_by_user_id INT NOT NULL REFERENCES Users(id),
    request_type_id INT NOT NULL REFERENCES RequestTypes(id),
    title NVARCHAR(200) NOT NULL,
    description NVARCHAR(MAX),
    move_slot_id INT REFERENCES MoveTimeSlots(id),
    planned_date DATE,
    status NVARCHAR(30) NOT NULL DEFAULT N'Mới tạo',
    assigned_staff_id INT REFERENCES Users(id),
    approved_by_id INT REFERENCES Users(id),
    approved_at DATETIME,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME
);

-- Bảng tiến độ xử lý yêu cầu
IF OBJECT_ID('dbo.RequestProgress', 'U') IS NOT NULL DROP TABLE dbo.RequestProgress;
CREATE TABLE RequestProgress (
    id INT PRIMARY KEY IDENTITY(1,1),
    request_id INT NOT NULL REFERENCES Requests(id) ON DELETE CASCADE,
    staff_id INT NOT NULL REFERENCES Users(id),
    status NVARCHAR(50) NOT NULL,
    note NVARCHAR(500),
    created_at DATETIME DEFAULT GETDATE()
);
-- nơi chứa các thông báo của chung cư
CREATE TABLE Announcements (
    id INT PRIMARY KEY IDENTITY(1,1),
    title NVARCHAR(255) NOT NULL,
    content NVARCHAR(MAX) NOT NULL,
    type NVARCHAR(50), 
    created_at DATETIME DEFAULT GETDATE(),
    admin_id INT -- Tạm thời bỏ ràng buộc khóa ngoại để tránh lỗi
);

-- Index cho truy vấn
CREATE INDEX IX_Apartments_Owner ON Apartments(owner_id);
CREATE INDEX IX_Apartments_TenantRep ON Apartments(tenant_rep_id);
CREATE INDEX IX_Requests_Apartment ON Requests(apartment_id);
CREATE INDEX IX_Requests_Status ON Requests(status);
CREATE INDEX IX_Requests_AssignedStaff ON Requests(assigned_staff_id);
CREATE INDEX IX_MonthlyBills_Apartment ON MonthlyBills(apartment_id);
CREATE INDEX IX_MonthlyBills_MonthYear ON MonthlyBills(month, year);
