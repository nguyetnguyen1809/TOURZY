CREATE DATABASE TOURZY
GO
USE TOURZY
GO

-- Bảng CHUYENDI
CREATE TABLE ChuyenDi (
    MaChuyenDi NVARCHAR(50) NOT NULL PRIMARY KEY,
    TenChuyenDi NVARCHAR(100),
    HinhThuc NVARCHAR(50),
    HanhTrinh NVARCHAR(200),
    SoNgayDi INT,
    Gia INT,
    SoLuong INT,
    ChiTiet NVARCHAR(1000),
    MoTa NVARCHAR(1000)
);

-- Bảng TAIKHOAN
CREATE TABLE TaiKhoan (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    TenDangNhap NVARCHAR(50) UNIQUE NOT NULL,
    MatKhau NVARCHAR(100) NOT NULL,
    VaiTro NVARCHAR(20) DEFAULT 'user',	
    ResetOTP NVARCHAR(10),
    OTPExpiry DATETIME,
    IsDeleted BIT DEFAULT 0
);

-- Bảng THONGTINCANHAN
CREATE TABLE ThongTinCaNhan (
    MaTaiKhoan INT NOT NULL PRIMARY KEY,
    Ten NVARCHAR(100),
    SDT VARCHAR(10),
    DiaChi NVARCHAR(255),
	Email NVARCHAR(255),
    FOREIGN KEY (MaTaiKhoan) REFERENCES TaiKhoan(ID) ON DELETE CASCADE
);

-- Bảng HUONGDANVIEN
CREATE TABLE HuongDanVien (
    MaHDV NVARCHAR(50) NOT NULL PRIMARY KEY,
    Ten NVARCHAR(100),
    SDT VARCHAR(10),
    Email NVARCHAR(100)
);

-- Bảng LICHTRINH
CREATE TABLE LichTrinh (
    MaChuyenDi NVARCHAR(50) NOT NULL,
    NgayBatDau DATETIME NOT NULL,
    MaHDV NVARCHAR(50),
    PRIMARY KEY (MaChuyenDi, NgayBatDau),
    FOREIGN KEY (MaChuyenDi) REFERENCES ChuyenDi(MaChuyenDi) ON DELETE CASCADE,
    FOREIGN KEY (MaHDV) REFERENCES HuongDanVien(MaHDV) ON DELETE SET NULL
);

-- Bảng DANHGIA
CREATE TABLE DanhGia (
    MaChuyenDi NVARCHAR(50) NOT NULL,
    MaTaiKhoan INT NOT NULL,
    Sao INT,
    BinhLuan NVARCHAR(MAX),
    PRIMARY KEY (MaChuyenDi, MaTaiKhoan),
    FOREIGN KEY (MaChuyenDi) REFERENCES ChuyenDi(MaChuyenDi) ON DELETE CASCADE,
    FOREIGN KEY (MaTaiKhoan) REFERENCES TaiKhoan(ID) ON DELETE CASCADE
);

-- Bảng DANHSACHDANGKY
CREATE TABLE DanhSachDangKy (
    MaTaiKhoan INT NOT NULL,
    MaChuyenDi NVARCHAR(50) NOT NULL,
    NgayBatDau DATETIME NOT NULL,
    SoLuong INT,
    TrangThai NVARCHAR(50),
    PRIMARY KEY (MaTaiKhoan, MaChuyenDi, NgayBatDau),
    FOREIGN KEY (MaTaiKhoan) REFERENCES TaiKhoan(ID) ON DELETE CASCADE,
    FOREIGN KEY (MaChuyenDi, NgayBatDau) REFERENCES LichTrinh(MaChuyenDi, NgayBatDau) ON DELETE CASCADE
);

-- Bảng DANHSACHDUKHACH
CREATE TABLE DanhSachDuKhach (
    MaChuyenDi NVARCHAR(50) NOT NULL,
    NgayBatDau DATETIME NOT NULL,
    CCCD VARCHAR(12) NOT NULL,
    Ten NVARCHAR(100),
    SDT VARCHAR(10),
    PRIMARY KEY (MaChuyenDi, NgayBatDau, CCCD),
    FOREIGN KEY (MaChuyenDi, NgayBatDau) REFERENCES LichTrinh(MaChuyenDi, NgayBatDau) ON DELETE CASCADE
);

-- Bảng YEUCAU
CREATE TABLE YeuCau (
    MaTaiKhoan INT NOT NULL,
    MaChuyenDi NVARCHAR(50) NOT NULL,
    NgayBatDau DATETIME NOT NULL,
    SoLuong INT,
    PRIMARY KEY (MaTaiKhoan, MaChuyenDi, NgayBatDau)
);

CREATE TABLE ThoiTiet (
    MaChuyenDi NVARCHAR(50) NOT NULL,
    Ngay DATETIME NOT NULL,
    DiaDiem NVARCHAR(100),
    DuBao NVARCHAR(255),
    TrangThai NVARCHAR(50),
    PRIMARY KEY (MaChuyenDi, Ngay),
    FOREIGN KEY (MaChuyenDi) REFERENCES ChuyenDi(MaChuyenDi) ON DELETE CASCADE
);

-- Insert data into ChuyenDi
INSERT INTO ChuyenDi (MaChuyenDi, TenChuyenDi, HinhThuc, HanhTrinh, SoNgayDi, Gia, SoLuong, ChiTiet, MoTa) VALUES
('CD001', N'Tour Đà Lạt', N'Du lịch sinh thái', N'Đà Lạt - Thác Datanla - Làng Cù Lần', 3, 4500000, 30, 
 N'Chuyến đi khám phá vẻ đẹp thiên nhiên Đà Lạt với các điểm đến nổi bật như Thác Datanla hùng vĩ, Làng Cù Lần yên bình và những đồi thông xanh mướt. Du khách sẽ được thưởng thức đặc sản địa phương và tham gia các hoạt động văn hóa.', 
 N'Tour du lịch Đà Lạt 3 ngày 2 đêm mang đến trải nghiệm tuyệt vời với khí hậu mát mẻ, cảnh sắc thơ mộng và những điểm tham quan đặc sắc. Phù hợp cho gia đình, cặp đôi và nhóm bạn.'),
('CD002', N'Tour Phú Quốc', N'Du lịch biển', N'Phú Quốc - Bãi Sao - Làng chài Hàm Ninh', 4, 6500000, 25, 
 N'Chuyến đi đến đảo ngọc Phú Quốc với các hoạt động tắm biển tại Bãi Sao, tham quan làng chài Hàm Ninh và khám phá các đảo nhỏ bằng cano. Bao gồm các bữa ăn hải sản tươi sống.', 
 N'Tour Phú Quốc 4 ngày 3 đêm mang đến trải nghiệm thư giãn bên bãi biển xanh ngọc, thưởng thức hải sản tươi ngon và khám phá văn hóa địa phương.'),
('CD003', N'Tour Sapa', N'Du lịch khám phá', N'Hà Nội - Sapa - Fansipan', 4, 5500000, 20, 
 N'Hành trình khám phá Tây Bắc với điểm nhấn là Sapa, đỉnh Fansipan huyền thoại và các bản làng dân tộc thiểu số. Du khách sẽ được trải nghiệm văn hóa địa phương và cảnh sắc núi non hùng vĩ.', 
 N'Tour Tây Bắc 4 ngày 3 đêm là lựa chọn lý tưởng cho những ai yêu thiên nhiên và muốn tìm hiểu văn hóa bản địa.'),
('CD004', N'Tour Huế', N'Du lịch văn hóa', N'Huế - Đà Nẵng - Hội An', 4, 5200000, 30, 
 N'Chuyến đi khám phá miền Trung với các di sản văn hóa tại Huế, phố cổ Hội An và cảnh sắc biển Đà Nẵng. Du khách sẽ được tham quan Kinh thành Huế, cầu Rồng và chùa Linh Ứng.', 
 N'Tour miền Trung 4 ngày 3 đêm mang đến hành trình khám phá di sản văn hóa Việt Nam và những bãi biển tuyệt đẹp.'),
('CD005', N'Tour Vịnh Hạ Long', N'Du lịch biển', N'Hà Nội - Vịnh Hạ Long', 2, 3500000, 40, 
 N'Tour du lịch Vịnh Hạ Long với hành trình khám phá các hang động nổi tiếng như hang Sửng Sốt, đảo Titop và chèo thuyền kayak. Bao gồm bữa ăn trên du thuyền sang trọng.', 
 N'Tour Vịnh Hạ Long 2 ngày 1 đêm là hành trình ngắn ngày nhưng đầy thú vị, phù hợp với những người bận rộn muốn khám phá kỳ quan thiên nhiên.'),
('CD006', N'Tour Đà Nẵng', N'Du lịch nghỉ dưỡng', N'Đà Nẵng - Bà Nà Hills', 3, 4800000, 35, 
 N'Chuyến đi khám phá Đà Nẵng với điểm nhấn là khu du lịch Bà Nà Hills, Cầu Vàng nổi tiếng và bãi biển Mỹ Khê. Du khách sẽ được trải nghiệm cáp treo dài nhất thế giới.', 
 N'Tour Đà Nẵng 3 ngày 2 đêm mang đến kỳ nghỉ dưỡng thư giãn với cảnh sắc tuyệt đẹp và các hoạt động giải trí đa dạng.'),
('CD007', N'Tour Cần Thơ', N'Du lịch sinh thái', N'Cần Thơ - Chợ nổi Cái Răng - Vườn trái cây', 3, 3800000, 30, 
 N'Hành trình khám phá miền Tây với chợ nổi Cái Răng, vườn trái cây phong phú và các làng nghề truyền thống. Du khách sẽ được thưởng thức các món ăn đặc sản miền Tây.', 
 N'Tour miền Tây 3 ngày 2 đêm là lựa chọn tuyệt vời để trải nghiệm văn hóa sông nước và sự thân thiện của người dân Nam Bộ.'),
('CD008', N'Tour Nha Trang', N'Du lịch biển', N'Nha Trang - Vinpearl Land - Vịnh Nha Phu', 3, 5000000, 25, 
 N'Chuyến đi khám phá Nha Trang với các hoạt động tắm biển, tham quan Vinpearl Land và lặn ngắm san hô tại vịnh Nha Phu. Bao gồm vé vào cổng Vinpearl Land.', 
 N'Tour Nha Trang 3 ngày 2 đêm mang đến kỳ nghỉ sôi động với các hoạt động giải trí và cảnh sắc biển tuyệt đẹp.'),
('CD009', N'Tour Ninh Bình', N'Du lịch văn hóa', N'Hà Nội - Ninh Bình', 2, 3000000, 40, 
 N'Hành trình khám phá Ninh Bình với khu du lịch Tràng An, chùa Bái Đính Và Hang Múa. Du khách sẽ được trải nghiệm đi thuyền ngắm cảnh và tham quan di sản văn hóa.', 
 N'Tour Ninh Bình 2 ngày 1 đêm là lựa chọn lý tưởng cho những ai muốn khám phá vẻ đẹp thiên nhiên và văn hóa Việt Nam.'),
('CD010', N'Tour Đồng Tháp', N'Du lịch sinh thái', N'Cần Thơ - Đồng Tháp', 2, 2800000, 35, 
 N'Chuyến đi khám phá làng hoa Sa Đéc nổi tiếng, rừng tràm Trà Sư và các làng nghề truyền thống. Du khách sẽ được thưởng thức các món ăn miền Tây.', 
 N'Tour Đồng Tháp 2 ngày 1 đêm mang đến trải nghiệm thư giãn với cảnh sắc đồng quê và văn hóa miền Tây.'),
('CD011', N'Tour Quy Nhơn', N'Du lịch biển', N'Quy Nhơn - Kỳ Co - Eo Gió', 3, 4600000, 30, 
 N'Hành trình khám phá Quy Nhơn với bãi biển Kỳ Co hoang sơ, Eo Gió thơ mộng và các điểm tham quan văn hóa địa phương. Bao gồm các bữa ăn hải sản tươi ngon.', 
 N'Tour Quy Nhơn 3 ngày 2 đêm là lựa chọn tuyệt vời để thư giãn bên bãi biển và khám phá vẻ đẹp miền Trung.'),
('CD012', N'Tour Côn Đảo', N'Du lịch biển', N'Côn Đảo - Bãi Đầm Trầu', 3, 6000000, 20, 
 N'Chuyến đi khám phá Côn Đảo với bãi Đầm Trầu, nhà tù Côn Đảo và lặn ngắm san hô. Du khách sẽ được trải nghiệm không gian yên bình và lịch sử hào hùng.', 
 N'Tour Côn Đảo 3 ngày 2 đêm mang đến trải nghiệm độc đáo với thiên nhiên hoang sơ và lịch sử Việt Nam.'),
('CD013', N'Tour Mộc Châu', N'Du lịch khám phá', N'Hà Nội - Sơn La - Mộc Châu', 3, 4200000, 25, 
 N'Hành trình khám phá cao nguyên Mộc Châu với đồi chè xanh mướt, thác Dải Yếm và các bản làng dân tộc. Du khách sẽ được thưởng thức đặc sản Tây Bắc.', 
 N'Tour Mộc Châu 3 ngày 2 đêm là lựa chọn lý tưởng cho những ai yêu thiên nhiên và văn hóa bản địa.'),
('CD014', N'Tour Hà Giang', N'Du lịch khám phá', N'Hà Nội - Hà Giang - Đồng Văn', 4, 5800000, 20, 
 N'Chuyến đi khám phá Hà Giang với cao nguyên đá Đồng Văn, đèo Mã Pí Lèng và chợ phiên vùng cao. Du khách sẽ được trải nghiệm văn hóa dân tộc thiểu số.', 
 N'Tour Hà Giang 4 ngày 3 đêm mang đến hành trình khám phá vẻ đẹp hùng vĩ và văn hóa độc đáo của vùng cao Đông Bắc.'),
('CD015', N'Tour Lý Sơn', N'Du lịch biển', N'Quảng Ngãi - Lý Sơn', 3, 4800000, 25, 
 N'Hành trình khám phá đảo Lý Sơn với các điểm tham quan như chùa Hang, cổng Tò Vò và lặn ngắm san hô. Bao gồm các bữa ăn hải sản tươi ngon.', 
 N'Tour Lý Sơn 3 ngày 2 đêm mang đến trải nghiệm tuyệt vời với thiên nhiên hoang sơ và đặc sản địa phương.'),
('CD016', N'Tour Cát Bà', N'Du lịch biển', N'Hải Phòng - Cát Bà', 3, 4000000, 30, 
 N'Chuyến đi khám phá đảo Cát Bà với vịnh Lan Hạ, bãi tắm Cát Cò và chèo thuyền kayak. Du khách sẽ được thưởng thức hải sản tươi ngon.', 
 N'Tour Cát Bà 3 ngày 2 đêm là lựa chọn lý tưởng để thư giãn và khám phá vẻ đẹp thiên nhiên miền Bắc.');


-- Insert data into TaiKhoan
INSERT INTO TaiKhoan (TenDangNhap, MatKhau, VaiTro, IsDeleted) VALUES
('nghung', '123', 'admin', 0),
('user', '123', 'user', 0),
('user1', '123', 'user', 0),
('user2', '123', 'user', 0),
('admin1', '123', 'admin', 0),
('user3', '123', 'user', 0),
('user4', '123', 'user', 0);

-- Insert data into ThongTinCaNhan
INSERT INTO ThongTinCaNhan (MaTaiKhoan, Ten, SDT, DiaChi, Email) VALUES
(6, N'Nguyen Hung', '0901234567', N'123 Đường Láng, Hà Nội', 'an.nguyen@example.com'),
(7, N'Trần Thị Bình', '0912345678', N'45 Nguyễn Huệ, Huế', 'hungdao1481@gmail.com'),
(1, N'Nguyễn Văn An', '0901234567', N'123 Đường Láng, Hà Nội', 'an.nguyen@example.com'),
(2, N'Trần Thị Bình', '0912345678', N'45 Nguyễn Huệ, Huế', 'binh.tran@example.com'),
(3, N'Admin Hệ Thống', '0923456789', N'789 Đường Lê Lợi, TP.HCM', 'admin@example.com'),
(4, N'Lê Minh Châu', '0934567890', N'12 Trần Phú, Đà Nẵng', 'chau.le@example.com'),
(5, N'Phạm Quốc Duy', '0945678901', N'56 Hùng Vương, Nha Trang', 'duy.pham@example.com');

-- Insert data into HuongDanVien
INSERT INTO HuongDanVien (MaHDV, Ten, SDT, Email) VALUES
('HDV001', N'Nguyễn Thành Nam', '0987654321', 'nam.nguyen@example.com'),
('HDV002', N'Phạm Thị Hoa', '0976543210', 'hoa.pham@example.com'),
('HDV003', N'Trần Văn Hùng', '0965432109', 'hung.tran@example.com'),
('HDV004', N'Lê Thị Mai', '0954321098', 'mai.le@example.com'),
('HDV005', N'Hoàng Văn Long', '0943210987', 'long.hoang@example.com'),
('HDV006', N'Nguyễn Thị Lan', '0932109876', 'lan.nguyen@example.com'),
('HDV007', N'Trần Quốc Tuấn', '0921098765', 'tuan.tran@example.com'),
('HDV008', N'Phạm Văn Khánh', '0910987654', 'khanh.pham@example.com'),
('HDV009', N'Vũ Thị Hồng', '0909876543', 'hong.vu@example.com'),
('HDV010', N'Đỗ Minh Đức', '0898765432', 'duc.do@example.com'),
('HDV011', N'Bùi Thị Thanh', '0887654321', 'thanh.bui@example.com'),
('HDV012', N'Ngô Văn Hào', '0876543210', 'hao.ngo@example.com'),
('HDV013', N'Lý Thị Ngọc', '0865432109', 'ngoc.ly@example.com'),
('HDV014', N'Hà Văn Tâm', '0854321098', 'tam.ha@example.com'),
('HDV015', N'Đặng Thị Thu', '0843210987', 'thu.dang@example.com'),
('HDV016', N'Vương Minh Quang', '0832109876', 'quang.vuong@example.com'),
('HDV017', N'Nguyễn Văn Hải', '0821098765', 'hai.nguyen@example.com'),
('HDV018', N'Trần Thị Hương', '0810987654', 'huong.tran@example.com');

-- Insert data into LichTrinh
INSERT INTO LichTrinh (MaChuyenDi, NgayBatDau, MaHDV) VALUES
('CD001', '2025-05-04', 'HDV001'),
('CD001', '2025-05-06', 'HDV002'),
('CD002', '2025-05-05', 'HDV003'),
('CD002', '2025-05-07', 'HDV001'),
('CD003', '2025-05-04', 'HDV002'),
('CD004', '2025-05-06', 'HDV003'),
('CD005', '2025-05-05', 'HDV001'),
('CD006', '2025-05-07', 'HDV002'),
('CD007', '2025-05-04', 'HDV003'),
('CD008', '2025-05-06', 'HDV001'),
('CD009', '2025-05-05', 'HDV002'),
('CD010', '2025-05-07', 'HDV003'),
('CD011', '2025-05-04', 'HDV001'),
('CD012', '2025-05-06', 'HDV002'),
('CD013', '2025-05-05', 'HDV003'),
('CD014', '2025-05-07', 'HDV001'),
('CD015', '2025-05-04', 'HDV002'),
('CD016', '2025-05-06', 'HDV003');

-- Insert data into DanhGia
INSERT INTO DanhGia (MaChuyenDi, MaTaiKhoan, Sao, BinhLuan) VALUES
('CD001', 1, 5, N'Tour rất thú vị, hướng dẫn viên nhiệt tình!'),
('CD002', 2, 4, N'Biển đẹp, nhưng lịch trình hơi gấp.'),
('CD003', 4, 5, N'Cảnh sắc Tây Bắc tuyệt vời, rất đáng trải nghiệm!');

-- Insert data into DanhSachDangKy
INSERT INTO DanhSachDangKy (MaTaiKhoan, MaChuyenDi, NgayBatDau, SoLuong, TrangThai) VALUES
(1, 'CD001', '2025-05-04', 2, N'Đã xác nhận'),
(2, 'CD002', '2025-05-05', 3, N'Đang chờ'),
(4, 'CD003', '2025-05-04', 1, N'Đã xác nhận'),
(5, 'CD004', '2025-05-06', 4, N'Đã xác nhận');

-- Insert data into DanhSachDuKhach
INSERT INTO DanhSachDuKhach (MaChuyenDi, NgayBatDau, CCCD, Ten, SDT) VALUES
('CD001', '2025-05-04', '123456789012', N'Nguyễn Văn An', '0901234567'),
('CD001', '2025-05-04', '123456789013', N'Nguyễn Thị Mai', '0901234568'),
('CD002', '2025-05-05', '123456789014', N'Trần Thị Bình', '0912345678'),
('CD003', '2025-05-04', '123456789015', N'Lê Minh Châu', '0934567890');

-- Insert data into YeuCau
INSERT INTO YeuCau (MaTaiKhoan, MaChuyenDi, NgayBatDau, SoLuong) VALUES
(1, 'CD005', '2025-05-09', 2),
(2, 'CD006', '2025-05-10', 3),
(4, 'CD007', '2025-05-04', 1),
(5, 'CD008', '2025-05-06', 2);

-- Insert data into DanhSachDangKy
INSERT INTO DanhSachDangKy (MaTaiKhoan, MaChuyenDi, NgayBatDau, SoLuong, TrangThai) VALUES
(6, 'CD009', '2025-05-05', 3, N'Đang chờ'),
(7, 'CD010', '2025-05-07', 4, N'Đã xác nhận'),
(1, 'CD011', '2025-05-04', 2, N'Đã xác nhận'),
(3, 'CD012', '2025-05-06', 2, N'Đang chờ');

-- Insert data into DanhSachDuKhach
INSERT INTO DanhSachDuKhach (MaChuyenDi, NgayBatDau, CCCD, Ten, SDT) VALUES
('CD009', '2025-05-05', '123456789016', N'Nguyễn Thị Lan', '0932109876'),
('CD010', '2025-05-07', '123456789017', N'Lê Minh Châu', '0934567891'),
('CD011', '2025-05-04', '123456789018', N'Trần Thị Thu', '0912345679'),
('CD012', '2025-05-06', '123456789019', N'Phạm Quốc Duy', '0945678902');

-- Insert data into YeuCau
INSERT INTO YeuCau (MaTaiKhoan, MaChuyenDi, NgayBatDau, SoLuong) VALUES
(6, 'CD013', '2025-05-05', 2),
(7, 'CD014', '2025-05-07', 1),
(1, 'CD015', '2025-05-04', 3),
(2, 'CD016', '2025-05-06', 4);

-- Insert data into DanhGia
INSERT INTO DanhGia (MaChuyenDi, MaTaiKhoan, Sao, BinhLuan) VALUES
('CD005', 1, 4, N'Vịnh Hạ Long đẹp, nhưng thời gian ngắn quá.'),
('CD006', 2, 5, N'Đà Nẵng thật tuyệt vời, bãi biển và Bà Nà Hills quá đẹp!'),
('CD007', 4, 3, N'Miền Tây rất thú vị nhưng dịch vụ chưa được như kỳ vọng.');