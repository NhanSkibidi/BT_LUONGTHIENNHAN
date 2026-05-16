-- 1. Tạo bảng Dự án (Project)
CREATE TABLE Project (
    MaDuAn VARCHAR(20) PRIMARY KEY,
    TenDuAn VARCHAR(150) NOT NULL,
    NgayBatDau DATE,
    NgayKetThuc DATE,
    NganSach DECIMAL(15, 2),
    CONSTRAINT CK_NgayProject CHECK (NgayKetThuc >= NgayBatDau)
);

-- 2. Tạo bảng Nhân viên (Employee)
CREATE TABLE Employee (
    MaNhanVien VARCHAR(20) PRIMARY KEY,
    TenNhanVien VARCHAR(100) NOT NULL,
    ChucVu VARCHAR(50)
);

-- 3. Tạo bảng Phân công (Assignment) - Bảng trung gian (Nhiều - Nhiều)
CREATE TABLE Assignment (
    MaPhanCong VARCHAR(20) PRIMARY KEY,
    MaNhanVien VARCHAR(20),
    MaDuAn VARCHAR(20),
    NgayBatDau DATE,
    NgayKetThuc DATE,
    CONSTRAINT FK_Assignment_Employee FOREIGN KEY (MaNhanVien) 
        REFERENCES Employee(MaNhanVien) ON DELETE CASCADE,
    CONSTRAINT FK_Assignment_Project FOREIGN KEY (MaDuAn) 
        REFERENCES Project(MaDuAn) ON DELETE CASCADE,
    CONSTRAINT CK_NgayAssignment CHECK (NgayKetThuc >= NgayBatDau)
);

-- 4. Tạo bảng Nhiệm vụ (Task) - Quan hệ Một - Nhiều với Project
CREATE TABLE Task (
    MaNhiemVu VARCHAR(20) PRIMARY KEY,
    TenNhiemVu VARCHAR(250) NOT NULL,
    MaDuAn VARCHAR(20),
    NgayBatDau DATE,
    NgayKetThuc DATE,
    TrangThai VARCHAR(50) DEFAULT 'To Do',
    CONSTRAINT FK_Task_Project FOREIGN KEY (MaDuAn) 
        REFERENCES Project(MaDuAn) ON DELETE CASCADE,
    CONSTRAINT CK_NgayTask CHECK (NgayKetThuc >= NgayBatDau)
);