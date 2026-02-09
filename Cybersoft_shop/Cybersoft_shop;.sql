CREATE DATABASE Cybersoft_shop;
USE Cybersoft_shop;

--  Bảng Loại Sản Phẩm
CREATE TABLE LoaiSanPham (
    MaLoaiSP INT PRIMARY KEY IDENTITY(1,1),
    TenLoaiSP VARCHAR(255) NOT NULL
);

--  Bảng Loại Sản Phẩm
CREATE TABLE SanPham (
    MaSP INT PRIMARY KEY IDENTITY(1,1),
    TenSP VARCHAR(255) NOT NULL,
    Gia DECIMAL(10,2) NOT NULL,
    Mota TEXT NULL,
    MaLoaiSP INT,
)

--  Bảng Hóa Đơn
CREATE TABLE HoaDon (
    MaHoaDon INT PRIMARY KEY IDENTITY(1,1),
    NgayMua DATETIME NOT NULL DEFAULT GETDATE(),
    MaKH INT NOT NULL
);

--Bảng Khách Hàng
CREATE TABLE KhachHang (
    MaKH INT PRIMARY KEY IDENTITY(1,1),
    Ho VARCHAR(5) NOT NULL,
    Ten VARCHAR(255) NOT NULL,
    Email VARCHAR(255) NOT NULL UNIQUE,
    DiaChi VARCHAR(255) NULL,
    SoDT VARCHAR(15) NULL
);

-- Thiết lập khóa ngoại giữa SanPham và LoaiSanPham
ALTER TABLE SanPham
ADD CONSTRAINT FK_SanPham_LoaiSanPham
FOREIGN KEY (MaLoaiSP) REFERENCES LoaiSanPham(MaLoaiSP);

-- Thiết lập khóa ngoại giữa HoaDon và KhachHang
ALTER TABLE HoaDon
ADD CONSTRAINT FK_HoaDon_KhachHang
FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH);

-- Bảng Chi Tiết Hóa Đơn
CREATE TABLE ChiTietHoaDon (
    MaSP INT NOT NULL,
    MaHoaDon INT NOT NULL,
    SoLuong INT NOT NULL,
    GiaBan DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (MaHoaDon, MaSP)
);

-- Thiết lập khóa ngoại giữa ChiTietHoaDon và SanPham
ALTER TABLE ChiTietHoaDon
ADD CONSTRAINT FK_ChiTietHoaDon_SanPham
FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP);

-- Thiết lập khóa ngoại giữa ChiTietHoaDon và HoaDon
ALTER TABLE ChiTietHoaDon
ADD CONSTRAINT FK_ChiTietHoaDon_HoaDon
FOREIGN KEY (MaHoaDon) REFERENCES HoaDon(MaHoaDon);