-- PHẦN 1 
-- 1.1 tạo 4 bảng BenhNhan, DichVu, PhieuKham, HoaDon 
CREATE DATABASE QuanLyPhongKham;
USE QuanLyPhongKham;
CREATE TABLE BenhNhan (
benhnhan_id VARCHAR(10) PRIMARY KEY,
ho_ten VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
so_dien_thoai VARCHAR(15) NOT NULL,
dia_chi VARCHAR(200) 
);
CREATE TABLE DichVu (
dichvu_id VARCHAR(10) PRIMARY KEY,
ten_dich_vu VARCHAR(150) NOT NULL UNIQUE,
gia_dich_vu DECIMAL(12,2) NOT NULL CHECK( gia_dich_vu > 0),
trang_thai VARCHAR(50) NOT NULL DEFAULT 'Hoạt động',
thoi_gian_uoc_tinh INT NOT NULL 
);
CREATE TABLE PhieuKham (
phieukham_id INT PRIMARY KEY AUTO_INCREMENT,
benhnhan_id VARCHAR(10) NOT NULL,
dichvu_id VARCHAR(10) NOT NULL,
ngay_kham DATE NOT NULL,
ngay_tai_kham DATE,
tong_tien DECIMAL(12,2) DEFAULT 0,
FOREIGN KEY (benhnhan_id) REFERENCES BenhNhan(benhnhan_id),
FOREIGN KEY (dichvu_id) REFERENCES DichVu(dichvu_id)
);
CREATE TABLE HoaDon (
hoadon_id INT PRIMARY KEY AUTO_INCREMENT,
phieukham_id INT NOT NULL,
phuong_thuc_tt VARCHAR(50) NOT NULL,
ngay_tt DATE NOT NULL,
so_tien_tt DECIMAL(12,2) NOT NULL CHECK( so_tien_tt > 0),
FOREIGN KEY ( phieukham_id) REFERENCES PhieuKham(phieukham_id)
);

-- 1.2 chèn dữ liệu vào 4 bảng đã tạo sử dụng dữ liệu mẫu
INSERT INTO BenhNhan( benhnhan_id, ho_ten, email, so_dien_thoai, dia_chi)
VALUES 
('BN001','Nguyen Anh Tu','tu.nguyen@example.com','0912345678','Hanoi, Vietnam'),
('BN002','Tran Thi Mai','mai.tran@example.com','0923456789','Ho Chi Minh, Vietnam'),
('BN003','Le Minh Hoang','hoang.le@example.com','0934567890','Danang, Vietnam'),
('BN004','Pham Hoang Nam','nam.pham@example.com','0945678901','Hue, Vietnam'),
('BN005','Vu Minh Thu','thu.vu@example.com','0956789012','Hai Phong, Vietnam'),
('BN006','Nguyen Thi Lan','lan.nguyen@example.com','0967890123','Quang Ninh, Vietnam'),
('BN007','Bui Minh Tuan','tuan.bui@example.com','0978901234','Bac Giang, Vietnam'),
('BN008','Pham Quang Hieu','hieu.pham@example.com','0989012345','Quang Nam, Vietnam');
SELECT * FROM BenhNhan;

INSERT INTO DichVu( dichvu_id, ten_dich_vu, gia_dich_vu, trang_thai, thoi_gian_uoc_tinh)
VALUES
('DV001','Khám tổng quát','200.0','Hoạt động',30),
('DV002','Chụp X-Quang','150.0','Tạm ngưng',15),
('DV003','Xét nghiệm máu','300.0','Hoạt Động',20),
('DV004','Siêu âm 4D','400.0','Hoạt động',45),
('DV005','Khám chuyên khoa','250.0','Hoạt động',30),
('DV006','Nội soi dạ dày','500.0','Hoạt động',60),
('DV007','Khám mắt','150.0','Hoạt động',20),
('DV008','Khám tai mũi họng','200.0','Tạm ngưng',25);
SELECT * FROM DichVu;

INSERT INTO PhieuKham( benhnhan_id, dichvu_id, ngay_kham, ngay_tai_kham, tong_tien)
VALUES 
('BN001','DV001','2026-09-01','2026-09-10','200.0'),
('BN002','DV002','2026-09-02','2026-09-11','150.0'),
('BN003','DV003','2026-09-03','2026-09-12','300.0'),
('BN004','DV004','2026-09-04','2026-09-13','400.0'),
('BN005','DV005','2026-09-05','2026-09-14','250.0'),
('BN006','DV006','2026-09-06','2026-09-15','500.0'),
('BN007','DV007','2026-09-07','2026-09-16','150.0'),
('BN008','DV008','2026-09-08','2026-09-17','200.0');
SELECT * FROM Phieukham;

INSERT INTO HoaDon( phieukham_id, phuong_thuc_tt, ngay_tt, so_tien_tt)
VALUES 
(1,'cash','2026-09-01','200.0'),
(2,'Credit Card','2026-09-02','150.0'),
(3,'Bank Transfer','2026-09-03','300.0'),
(4,'cash','2026-09-04','400.0'),
(5,'Credit Card','2026-09-05','250.0'),
(6,'Bank Transfer','2026-09-06','500.0'),
(7,'cash','2026-09-07','150.0'),
(8,'Credit Card','2026-09-08','200.0');
SELECT * FROM HoaDon;

-- 1.3 cập nhật dữ liệu
-- viết câu lệnh UPDATE để cập nhật lại tong_tien trong bảng PhieuKham theo công thức 
-- tong_tien = gia_dich_vu + 50.0( phí vật tư y tế cơ bản)
-- điều kiện là chỉ cập nhật cho các phiếu khám sử dụng dịch vụ có trạng thái(trang_thai) là 'Hoạt động' 
-- chỉ cập nhật ngày khám đã qua (ví dụ ngay_kham < CURDATE())
-- dùng JOIN để lấy giá dịch vụ từ bảng DichVu
UPDATE PhieuKham p
JOIN DichVu d ON p.dichvu_id = d.dichvu_id
SET p.tong_tien = d.gia_dich_vu + 50.0
WHERE d.trang_thai = 'Hoạt động'
AND p.ngay_kham < CURDATE();
SELECT * FROM PhieuKham;

-- 1.4: xóa dữ liệu
-- Viết câu lệnh DELETE để xóa các thanh toán trong bảng HoaDon nếu
-- phương thức thanh toán là Cash (phuong_thuc_tt)
-- và số tiền thanh toán < 200.0 (so_tien_tt)
SET SQL_SAFE_UPDATES = 0;
DELETE FROM HoaDon
WHERE phuong_thuc_tt = 'Cash'
AND so_tien_tt < 200.0;
SET SQL_SAFE_UPDATES = 1;
SELECT * FROM HoaDon;

-- PHẦN 2 Truy vấn dữ liệu
-- 2.1 lấy thông tin bệnh nhân gồm benhnhanid, họ tên, email, sdt, địa chỉ được sắp xếp theo họ tên bệnh nhân tăng dần
SELECT * FROM BenhNhan
ORDER BY ho_ten ASC; 

-- 2.2 lấy thông tin các dịch vụ gồm mã dịch vụ, tên dịch vụ, giá dich vụ, thời gian ước tính , sắp xếp theo
-- giá dịch vụ giảm dần 
SELECT dichvu_id, ten_dich_vu, gia_dich_vu, thoi_gian_uoc_tinh
FROM DichVu
ORDER BY gia_dich_vu DESC;

-- 2.3 lay thong tin benh nhan va dich vu da dang ky, gom ma benh nhan, ho ten benh nhan,
-- ma dich vu, ngay kham va ngay tai kham
SELECT p.benhnhan_id,
       b.ho_ten,
       p.dichvu_id,
       p.ngay_kham,
       p.ngay_tai_kham
FROM PhieuKham p
JOIN BenhNhan b ON p.benhnhan_id = b.benhnhan_id;

-- 2.4 lay danh sach benh nhan va tong tien da thanh toan khi kham benh 
-- gom ma benh nhan, ho ten benh nhan, phuong thuc thanh toan, so tien tt, 
-- sap xep theo so tien thanh toan giam dan
SELECT p.benhnhan_id,
       h.phuong_thuc_tt,
       h.so_tien_tt
FROM PhieuKham p
JOIN HoaDon h ON p.phieukham_id = h.phieukham_id
ORDER BY h.so_tien_tt DESC;

-- 2.5 lay thong tin benh nhan tu vi tri thu 2 den thu 4 trong bang BenhNhan duoc sap xep theo ten benh nhan
SELECT * FROM BenhNhan
ORDER BY ho_ten LIMIT 2 OFFSET 2;

-- 2.6 lay danh sach cac benh nhan da dang ky it nhat 2 phieu kham 
-- va co tong so tien thanh toan tren 500.0
-- gom ma benh nhan, ho ten benh nhan va so luong phieu kham da dang ky
SELECT b.benhnhan_id,
       b.ho_ten,
       COUNT(phieukham_id)
FROM BenhNhan b
JOIN PhieuKham p ON b.benhnhan_id = p.phieukham_id
WHERE p.tong_tien > 500.0
GROUP BY benhnhan_id, ho_ten
HAVING COUNT(phieukham_id) >= 2;


-- 2.7: lay danh sach cac dich vu co tong so tien thanh toan < 1000.0 
-- va co it nhat 3 benh nhan dang ky 
-- gom ma dich vu, ten dich vu, gia dich vu va tong so tien thanh toan
SELECT d.dichvu_id,
       d.ten_dich_vu,
       d.gia_dich_vu,
       p.tong_tien
FROM PhieuKham p
JOIN DichVu d ON p.dichvu_id = d.dichvu_id
WHERE p.tong_tien < 1000.0
GROUP BY dichvu_id,ten_dich_vu,gia_dich_vu,tong_tien
HAVING COUNT(p.benhnhan_id) >= 3;

-- 2.8 lay danh sach cac benh nhan co tong so tien thanh toan > 500.0
-- gom ma benh nhan, ho ten benh nhan, ma dich vu, tong so tien thanh toan
SELECT p.benhnhan_id,
       b.ho_ten,
       p.dichvu_id,
       p.tong_tien
FROM PhieuKham p 
JOIN BenhNhan b ON p.benhnhan_id = b.benhnhan_id
WHERE p.tong_tien > 500.0;

-- 2.9 lay danh sach cac benh nhan gom 
-- ma benh nhan, ho ten, email, sdt 
-- co ho ten chua chu 'Minh'
-- hoac dia chi o 'Hanoi'
-- sap xep theo ket qua ho ten tang dan
SELECT benhnhan_id, ho_ten, email, so_dien_thoai
FROM BenhNhan 
WHERE ho_ten LIKE '%Minh%'
OR dia_chi = 'Hanoi'
ORDER BY ho_ten ASC;

-- 2.10: lay danh sach tat ca cac dich vu gom
-- ma dich vu, ten dich vu, gia
-- sap xep theo gia dich vu giam dan.
-- hien thi 3 dich vu tiep theo sau 2 dich vu dau tien ( lay ket qua cua trang thu 2, moi trang co 2 dich vu)
SELECT dichvu_id, ten_dich_vu, gia_dich_vu
FROM DichVu
ORDER BY gia_dich_vu DESC LIMIT 3 OFFSET 2;

-- PHAN 3: tao View
-- 3.1: tao view lay thong tin cac dich vu va benh nhan da dang ky
-- dieu kien ngay_kham < 2026-09-08
-- hien thi cac thong tin gom: ma dich vu, ten dich vu, ma benh nhan, ten benh nhan
CREATE VIEW vw_DichVu_BenhNhan AS
SELECT d.dichvu_id,
       d.ten_dich_vu,
       p.benhnhan_id,
       b.ho_ten
FROM PhieuKham p
JOIN BenhNhan b ON p.benhnhan_id = b.benhnhan_id
JOIN DichVu d ON p.dichvu_id = d.dichvu_id
WHERE p.ngay_kham < 2026-09-08;

-- 3.2: tao view lay thong tin benh nhan va phieu kham da dang ky 
-- dieu kien gia dich vu > 200
-- hien thi cac thong tin sau: ma benh nhan, ho ten benh nhan, ma dich vu, gia dich vu
CREATE VIEW vw_BenhNhan_PhieuKham_DichVu AS
SELECT p.benhnhan_id,
       b.ho_ten,
       d.dichvu_id,
       d.gia_dich_vu
FROM PhieuKham p
JOIN BenhNhan b ON p.benhnhan_id = b.benhnhan_id
JOIN DichVu d ON p.dichvu_id = d.dichvu_id
WHERE gia_dich_vu > 200.0;

-- PHAN 4: Tao trigger
-- 4.1: 
DELIMITER $$
CREATE TRIGGER trg_check_insert_phieukham 
BEFORE INSERT ON PhieuKham
FOR EACH ROW 
BEGIN
     IF ngay_tai_kham < ngay_kham THEN 
          SIGNAL SQLSTATE '45000'
          SET MESSAGE_TEXT = 'Ngày tái khám không thể trước ngày khám bệnh được!';
	 END IF;
END$$
DELIMITER ;

-- 4.2:
DELIMITER $$
CREATE TRIGGER trg_update_dichvu_status_on_booking
AFTER INSERT ON PhieuKham
FOR EACH ROW 
BEGIN
    
END$$
DELIMITER ;

-- PHAN 5: tao PROCEDURE
 -- 5.1: 
 DELIMITER $$
 CREATE PROCEDURE p_add_benhnhan (
      IN p.benhnhan_id VARCHAR(15),
      IN P.ho_ten VARCHAR(100),
      IN p.email VARCHAR(100),
      IN p.so_dien_thoai VARCHAR(15),
      IN p.dia_chi VARCHAR(200)
      )
 BEGIN
      INSERT INTO Benhnhan( benhnhan_id, ho_ten, email, so_dien_thoai, dia_chi)
      VALUES
      ( p.benhnhan_id, p.ho_ten, p.email, p.so_dien_thoai, p.dia_chi)
 END $$
 DELIMITER ;
 CALL p_add_benhnhan ( 9,Nguyen Van A, a.nguyen@example.com, 0987654321, Hanoi);





