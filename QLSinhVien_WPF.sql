
CREATE DATABASE QLSinhVien_WPF;
GO

USE QLSinhVien_WPF;
GO

CREATE TABLE Khoa (
    MaKhoa NVARCHAR(10) PRIMARY KEY,
    TenKhoa NVARCHAR(100) NOT NULL
);

CREATE TABLE Lop (
    MaLop NVARCHAR(10) PRIMARY KEY,
    MaKhoa NVARCHAR(10) NOT NULL,
    CONSTRAINT FK_Lop_Khoa FOREIGN KEY (MaKhoa) REFERENCES Khoa(MaKhoa)
);

CREATE TABLE SinhVien (
    MaSinhVien NVARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    GioiTinh NVARCHAR(10),
    NgaySinh DATE,
    MaLop NVARCHAR(10) NOT NULL,
    CONSTRAINT FK_SinhVien_Lop FOREIGN KEY (MaLop) REFERENCES Lop(MaLop)
);

CREATE TABLE MonHoc (
    MaMonHoc NVARCHAR(10) PRIMARY KEY,
    TenMonHoc NVARCHAR(100) NOT NULL,
    SoTC INT NOT NULL,
    TinhChat NVARCHAR(50)
);

CREATE TABLE KetQua (
    MaSinhVien NVARCHAR(10) NOT NULL,
    MaMonHoc NVARCHAR(10) NOT NULL,
    NamHoc NVARCHAR(20) NOT NULL,
    HocKy INT NOT NULL,
    Diem FLOAT NULL,
    PRIMARY KEY (MaSinhVien, MaMonHoc, NamHoc, HocKy),
    CONSTRAINT FK_KetQua_SinhVien FOREIGN KEY (MaSinhVien) REFERENCES SinhVien(MaSinhVien),
    CONSTRAINT FK_KetQua_MonHoc FOREIGN KEY (MaMonHoc) REFERENCES MonHoc(MaMonHoc)
);

INSERT INTO Khoa VALUES
('CNTT', N'Công ngh? thông tin'),
('CNTP', N'Công ngh? th?c ph?m'),
('CK', N'C? khí'),
('KT', N'K? toán');

INSERT INTO Lop VALUES
('DHTH1', 'CNTT'),
('DHTH2', 'CNTT'),
('DHTP1', 'CNTP'),
('DHKT1', 'KT');

INSERT INTO SinhVien VALUES
('SV001', N'Nguy?n V?n An', N'Nam', '2003-01-10', 'DHTH1'),
('SV002', N'Tr?n Th? Bình', N'N?', '2003-05-15', 'DHTH1'),
('SV003', N'Lê V?n C??ng', N'Nam', '2002-09-20', 'DHTH2');

INSERT INTO MonHoc VALUES
('MH001', N'C? s? d? li?u', 3, N'B?t bu?c'),
('MH002', N'L?p trình .NET', 3, N'B?t bu?c'),
('MH003', N'Trí tu? nhân t?o', 2, N'T? ch?n');