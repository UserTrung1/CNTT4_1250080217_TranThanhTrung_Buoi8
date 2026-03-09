--cau a

CREATE OR REPLACE PROCEDURE sp_NhapHangSX
(
    p_MaHangSX VARCHAR2,
    p_TenHang VARCHAR2,
    p_DiaChi VARCHAR2,
    p_SoDT VARCHAR2,
    p_Email VARCHAR2
)
AS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*)
    INTO v_count
    FROM HangSX
    WHERE TenHang = p_TenHang;

    IF v_count > 0 THEN
        DBMS_OUTPUT.PUT_LINE('ten hang da ton tai');
    ELSE

        INSERT INTO HangSX
        VALUES(p_MaHangSX,p_TenHang,p_DiaChi,p_SoDT,p_Email);

        DBMS_OUTPUT.PUT_LINE('them hang thanh cong');

    END IF;

END;
/
BEGIN
    sp_NhapHangSX('HS001','TRANTHANHTRUNG','HCM','0909','trung@gmail.com');
END;
/
SELECT * FROM HangSX;

--cau b

CREATE OR REPLACE PROCEDURE sp_NhapSP
(
    p_MaSP VARCHAR2,
    p_TenHang VARCHAR2,
    p_TenSP VARCHAR2,
    p_SoLuong NUMBER,
    p_MauSac VARCHAR2,
    p_GiaBan NUMBER,
    p_DonViTinh VARCHAR2,
    p_MoTa CLOB
)
AS
    v_MaHangSX VARCHAR2(10);
    v_count NUMBER;
BEGIN

    SELECT MaHangSX
    INTO v_MaHangSX
    FROM HangSX
    WHERE TenHang = p_TenHang;

    SELECT COUNT(*)
    INTO v_count
    FROM SanPham
    WHERE MaSP = p_MaSP;

    IF v_count > 0 THEN

        UPDATE SanPham
        SET TenSP = p_TenSP,
            SoLuong = p_SoLuong,
            MauSac = p_MauSac,
            GiaBan = p_GiaBan,
            DonViTinh = p_DonViTinh,
            MoTa = p_MoTa
        WHERE MaSP = p_MaSP;

        DBMS_OUTPUT.PUT_LINE('cap nhat san pham');

    ELSE

        INSERT INTO SanPham
        VALUES(p_MaSP,v_MaHangSX,p_TenSP,p_SoLuong,p_MauSac,p_GiaBan,p_DonViTinh,p_MoTa);

        DBMS_OUTPUT.PUT_LINE('them san pham');

    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('ten hang khong ton tai');

END;
/
BEGIN
    sp_NhapSP('SP01','TRANTHANHTRUNG','IPHONE14',10,'den',20000000,'cai','dien thoai');
END;
/
SELECT * FROM SanPham;

--cau c

CREATE OR REPLACE PROCEDURE sp_TimHangSX
(
    p_MaHangSX VARCHAR2
)
AS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*)
    INTO v_count
    FROM HANGSX
    WHERE MaHangSX = p_MaHangSX;

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('khong ton tai hang san xuat');
    ELSE
        FOR x IN (
            SELECT * 
            FROM HANGSX
            WHERE MaHangSX = p_MaHangSX
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE('Ma Hang: ' || x.MaHangSX);
            DBMS_OUTPUT.PUT_LINE('Ten Hang: ' || x.TenHang);
            DBMS_OUTPUT.PUT_LINE('Dia Chi: ' || x.DiaChi);
            DBMS_OUTPUT.PUT_LINE('So DT: ' || x.SoDT);
            DBMS_OUTPUT.PUT_LINE('Email: ' || x.Email);
        END LOOP;
    END IF;

END;

EXEC sp_TimHangSX('HS001');

--cau d


CREATE OR REPLACE PROCEDURE sp_XoaHangSX
(
    p_MaHangSX VARCHAR2
)
AS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*)
    INTO v_count
    FROM HANGSX
    WHERE MaHangSX = p_MaHangSX;

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('hang san xuat khong ton tai');
    ELSE
        DELETE FROM HANGSX
        WHERE MaHangSX = p_MaHangSX;

        DBMS_OUTPUT.PUT_LINE('da xoa hang san xuat');
    END IF;

END;
/
SELECT * FROM HANGSX;
EXEC sp_XoaHangSX('HS001');

--cau e

CREATE OR REPLACE PROCEDURE sp_CapNhatHangSX
(
    p_MaHangSX VARCHAR2,
    p_DiaChi VARCHAR2,
    p_SoDT VARCHAR2,
    p_Email VARCHAR2
)
AS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*)
    INTO v_count
    FROM HANGSX
    WHERE MaHangSX = p_MaHangSX;

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('hang san xuat khong ton tai');
    ELSE
        UPDATE HANGSX
        SET DiaChi = p_DiaChi,
            SoDT = p_SoDT,
            Email = p_Email
        WHERE MaHangSX = p_MaHangSX;

        DBMS_OUTPUT.PUT_LINE('cap nhat thanh cong');
    END IF;

END;
/
SELECT * FROM HANGSX;
EXEC sp_CapNhatHangSX('HS001','HCM','0909930726','trung@gmail.com');

--cau f

CREATE OR REPLACE PROCEDURE sp_SanPhamTheoHang
(
    p_MaHangSX VARCHAR2
)
AS
    v_count NUMBER;
BEGIN

    SELECT COUNT(*)
    INTO v_count
    FROM SanPham
    WHERE MaHangSX = p_MaHangSX;

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('hong co san pham cua hang nay');
    ELSE
        FOR x IN (
            SELECT *
            FROM SanPham
            WHERE MaHangSX = p_MaHangSX
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE('Ma SP: ' || x.MaSP);
            DBMS_OUTPUT.PUT_LINE('Ten SP: ' || x.TenSP);
            DBMS_OUTPUT.PUT_LINE('Gia Ban: ' || x.GiaBan);
            DBMS_OUTPUT.PUT_LINE('So Luong: ' || x.SoLuong);
            DBMS_OUTPUT.PUT_LINE('Mau Sac: ' || x.MauSac);
        END LOOP;
    END IF;

END;
/
EXEC sp_SanPhamTheoHang('HS001');


--cau g


CREATE OR REPLACE PROCEDURE sp_TongSoLuongSP
(
    p_MaHangSX VARCHAR2
)
AS
    v_tong NUMBER;
BEGIN

    SELECT SUM(SoLuong)
    INTO v_tong
    FROM SanPham
    WHERE MaHangSX = p_MaHangSX;

    IF v_tong IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('hong co san pham cua hang nay');
    ELSE
        DBMS_OUTPUT.PUT_LINE('tong so luong san pham: ' || v_tong);
    END IF;

END;
/
EXEC sp_TongSoLuongSP('HS001');

--cau h


CREATE OR REPLACE PROCEDURE sp_TongTienNhap
(
    p_SoHDN VARCHAR2
)
AS
    v_tong NUMBER;
BEGIN

    SELECT SUM(SoLuongN * DonGiaN)
    INTO v_tong
    FROM Nhap
    WHERE SoHDN = p_SoHDN;

    IF v_tong IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('hoa don khong ton tai hoac khong co du lieu');
    ELSE
        DBMS_OUTPUT.PUT_LINE('tong tien nhap: ' || v_tong);
    END IF;

END;
/

INSERT INTO Nhap
VALUES ('HDN01','SP01',10,20000000);

INSERT INTO Nhap
VALUES ('HDN01','SP02',5,15000000);

COMMIT;

EXEC sp_TongTienNhap('HDN01');

--PhieuBaiTap2

--cau a

CREATE OR REPLACE PROCEDURE sp_ThemNhanVien(
    p_MaNV VARCHAR2,
    p_TenNV VARCHAR2,
    p_GioiTinh VARCHAR2,
    p_DiaChi VARCHAR2,
    p_SoDT VARCHAR2,
    p_Email VARCHAR2,
    p_TenPhong VARCHAR2,
    p_Flag NUMBER,
    p_KQ OUT NUMBER
)
AS
BEGIN

IF p_Flag = 1 THEN

INSERT INTO NhanVien(MaNV,TenNV,GioiTinh,DiaChi,SoDT,Email,TenPhong)
VALUES(p_MaNV,p_TenNV,p_GioiTinh,p_DiaChi,p_SoDT,p_Email,p_TenPhong);

p_KQ := 1;

ELSE
p_KQ := 0;

END IF;

END;
/

ALTER TABLE NhanVien
ADD MaNV VARCHAR2(50);

SET SERVEROUTPUT ON

DECLARE
v_kq NUMBER;
BEGIN

sp_ThemNhanVien(
'NV05',
'Tr?n Thành Trung',
'Nam',
'HCM',
'0909930725',
'trung@gmail.com',
'Sinh Vien',
1,
v_kq
);

DBMS_OUTPUT.PUT_LINE('Ket qua: ' || v_kq);

END;
/
SELECT * FROM NhanVien;

--cau b

CREATE OR REPLACE PROCEDURE sp_CapNhatNhanVien(
    p_MaNV VARCHAR2,
    p_TenNV VARCHAR2,
    p_GioiTinh VARCHAR2,
    p_DiaChi VARCHAR2,
    p_SoDT VARCHAR2,
    p_Email VARCHAR2,
    p_TenPhong VARCHAR2,
    p_KQ OUT NUMBER
)
AS
BEGIN

UPDATE NhanVien
SET
    TenNV = p_TenNV,
    GioiTinh = p_GioiTinh,
    DiaChi = p_DiaChi,
    SoDT = p_SoDT,
    Email = p_Email,
    TenPhong = p_TenPhong
WHERE MaNV = p_MaNV;

IF SQL%ROWCOUNT > 0 THEN
    p_KQ := 1;
ELSE
    p_KQ := 0;
END IF;

END;
/

DECLARE
v_kq NUMBER;
BEGIN

sp_CapNhatNhanVien(
'NV10',
'Tran Thanh Trung Update',
'Nam',
'Ha Noi',
'0988888888',
'trungnew@gmail.com',
'CNTT',
v_kq
);

DBMS_OUTPUT.PUT_LINE('Ket qua: ' || v_kq);

END;
/
SELECT * FROM NhanVien;

--cau c

CREATE OR REPLACE PROCEDURE sp_XoaNhanVien(
    p_MaNV VARCHAR2,
    p_KQ OUT NUMBER
)
AS
BEGIN

DELETE FROM NhanVien
WHERE MaNV = p_MaNV;

IF SQL%ROWCOUNT > 0 THEN
    p_KQ := 1;
ELSE
    p_KQ := 0;
END IF;

END;
/


DECLARE
v_kq NUMBER;
BEGIN

sp_XoaNhanVien(
'NV10',
v_kq
);

DBMS_OUTPUT.PUT_LINE('Ket qua: ' || v_kq);

END;
/

SELECT * FROM NhanVien;

--cau d

CREATE OR REPLACE PROCEDURE sp_TimNhanVien(
    p_MaNV VARCHAR2
)
AS
    v_TenNV NhanVien.TenNV%TYPE;
    v_GioiTinh NhanVien.GioiTinh%TYPE;
    v_DiaChi NhanVien.DiaChi%TYPE;
    v_SoDT NhanVien.SoDT%TYPE;
    v_Email NhanVien.Email%TYPE;
    v_TenPhong NhanVien.TenPhong%TYPE;
BEGIN

SELECT TenNV, GioiTinh, DiaChi, SoDT, Email, TenPhong
INTO v_TenNV, v_GioiTinh, v_DiaChi, v_SoDT, v_Email, v_TenPhong
FROM NhanVien
WHERE MaNV = p_MaNV;

DBMS_OUTPUT.PUT_LINE('Ten NV: ' || v_TenNV);
DBMS_OUTPUT.PUT_LINE('Gioi tinh: ' || v_GioiTinh);
DBMS_OUTPUT.PUT_LINE('Dia chi: ' || v_DiaChi);
DBMS_OUTPUT.PUT_LINE('So DT: ' || v_SoDT);
DBMS_OUTPUT.PUT_LINE('Email: ' || v_Email);
DBMS_OUTPUT.PUT_LINE('Ten phong: ' || v_TenPhong);

EXCEPTION
WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Khong tim thay nhan vien');

END;
/

BEGIN
sp_TimNhanVien('NV05');
END;
/

--cau e

CREATE OR REPLACE FUNCTION fn_DemNhanVien
RETURN NUMBER
AS
    v_SoLuong NUMBER;
BEGIN

SELECT COUNT(*)
INTO v_SoLuong
FROM NhanVien;

RETURN v_SoLuong;

END;
/

SELECT fn_DemNhanVien FROM dual;

--cau f

CREATE OR REPLACE FUNCTION fn_DemNV_TheoPhong(
    p_TenPhong VARCHAR2
)
RETURN NUMBER
AS
    v_SoLuong NUMBER;
BEGIN

SELECT COUNT(*)
INTO v_SoLuong
FROM NhanVien
WHERE TenPhong = p_TenPhong;

RETURN v_SoLuong;

END;
/

SELECT fn_DemNV_TheoPhong('CNTT') FROM dual;

--cau g

CREATE OR REPLACE PROCEDURE sp_HienThiNhanVien
AS
CURSOR c_nv IS
    SELECT MaNV, TenNV, GioiTinh, DiaChi, SoDT, Email, TenPhong
    FROM NhanVien;

v_nv c_nv%ROWTYPE;

BEGIN

OPEN c_nv;

LOOP
    FETCH c_nv INTO v_nv;
    EXIT WHEN c_nv%NOTFOUND;

    DBMS_OUTPUT.PUT_LINE(
        v_nv.MaNV || '  ' ||
        v_nv.TenNV || '  ' ||
        v_nv.GioiTinh || '  ' ||
        v_nv.DiaChi || '  ' ||
        v_nv.SoDT || '  ' ||
        v_nv.Email || '  ' ||
        v_nv.TenPhong
    );

END LOOP;

CLOSE c_nv;

END;
/



BEGIN
sp_HienThiNhanVien;
END;
/