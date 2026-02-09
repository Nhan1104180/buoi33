CREATE DATABASE db_QLBanSach
USE db_QLBanSach


-- Table: KhachHang
CREATE TABLE KhachHang (
    MaKH INT PRIMARY KEY IDENTITY(1,1),
    TaiKhoan NVARCHAR(100) NOT NULL,
    MatKhau NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    DiaChi NVARCHAR(255),
    DienThoai NVARCHAR(15),
    GioiTinh NVARCHAR(10),
    NgaySinh DATE NOT NULL DEFAULT GETDATE(),
    HoTen NVARCHAR(100) NOT NULL
);

-- Table: DonHang
CREATE TABLE DonHang (
    MaDonHang INT PRIMARY KEY IDENTITY(1,1),
    DaThanhToan BIT NOT NULL DEFAULT 0,
    NgayGiao DATETIME NOT NULL DEFAULT GETDATE(),
    NgayDat DATETIME NOT NULL DEFAULT GETDATE(),
    TinhTrang NVARCHAR(50) NOT NULL,
    MaKH INT NOT NULL,
);

-- table: Sach
CREATE TABLE Sach (
    MaSach INT PRIMARY KEY IDENTITY(1,1),
    TenSach NVARCHAR(255) NOT NULL,
    GiaBan DECIMAL(18, 2) NOT NULL,
    Mota NVARCHAR(255),
    AnhBia NVARCHAR(255),
    NgayCapNhat DATETIME NOT NULL DEFAULT GETDATE(),
    SoLuongTon INT NOT NULL DEFAULT 0,
);

-- Table: TacGia
CREATE TABLE TacGia (
    MaTacGia INT PRIMARY KEY IDENTITY(1,1),
    TenTacGia NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(255),
    TieuSu NVARCHAR(255),
    DienThoai NVARCHAR(15)
);

-- Table: Chude
CREATE TABLE ChuDe (
    MaChuDe INT PRIMARY KEY IDENTITY(1,1),
    TenChuDe NVARCHAR(100) NOT NULL
);

-- Table: NhaXuatBan
CREATE TABLE NhaXuatBan (
    MaNXB INT PRIMARY KEY IDENTITY(1,1),
    TenNXB NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(255),
    DienThoai NVARCHAR(15)
);

-- Thiết lập khóa ngoại giữa DonHang và KhachHang
ALTER TABLE DonHang
ADD CONSTRAINT FK_DonHang_KhachHang
FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH);

-- Thêm cột MaChuDe vào bảng Sach
ALTER TABLE Sach
ADD MaChuDe INT NOT NULL;

-- Thiết lập khóa ngoại giữa Sach và ChuDe
ALTER TABLE Sach
ADD CONSTRAINT FK_Sach_Chude
FOREIGN KEY (MaChuDe) REFERENCES ChuDe(MaChuDe);

-- Thêm cột MaNXB vào bảng Sach
ALTER TABLE Sach
ADD MaNXB INT NOT NULL;

-- Thiết lập khóa ngoại giữa Sach và NhaXuatBan
ALTER TABLE Sach
ADD CONSTRAINT FK_Sach_NhaXuatBan
FOREIGN KEY (MaNXB) REFERENCES NhaXuatBan(MaNXB);

-- Table: Chi tiết đơn hàng
CREATE TABLE ChiTietDonHang (
    MaSach INT,
    MaDonHang INT,
    SoLuong INT,
    DonGia DECIMAL(18,2),
    PRIMARY KEY (MaDonHang, MaSach)
)

-- Thiết lập khóa ngoại giữa ChiTietDonHang và Sach
ALTER TABLE ChiTietDonHang
ADD CONSTRAINT FK_ChiTietDonHang_Sach
FOREIGN KEY (MaSach) REFERENCES Sach(MaSach);

-- Thiết lập khóa ngoại giữa ChiTietDonHang và DonHang
ALTER TABLE ChiTietDonHang
ADD CONSTRAINT FK_ChiTietDonHang_DonHang
FOREIGN KEY (MaDonHang) REFERENCES DonHang(MaDonHang);

-- Table: Sach_TacGia (Bảng liên kết nhiều-nhiều giữa Sach và TacGia)
CREATE TABLE Sach_TacGia (
    MaTacGia INT,
    MaSach INT,
    PRIMARY KEY (MaSach, MaTacGia)
)

-- Thiết lập khóa ngoại giữa Sach_TacGia và Sach
ALTER TABLE Sach_TacGia
ADD CONSTRAINT FK_Sach_TacGia_Sach
FOREIGN KEY (MaSach) REFERENCES Sach(MaSach);

-- Thiết lập khóa ngoại giữa Sach_TacGia và TacGia
ALTER TABLE Sach_TacGia
ADD CONSTRAINT FK_Sach_TacGia_TacGia
FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia);