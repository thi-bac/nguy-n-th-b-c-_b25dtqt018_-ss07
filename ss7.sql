------bai1-------
create database ss7_1;
use ss7_1;
create table san_pham(
sanpham_id INT PRIMARY KEY,
ten_san_pham VARCHAR(255),
danh_muc VARCHAR(100),
gia_ban INT,
so_luong_ton INT
);

insert into san_pham (sanpham_id,ten_san_pham,danh_muc,gia_ban,so_luong_ton)
values 
(1, 'Laptop Dell XPS 13', 'Laptop', 28000000, 15),
(2, 'iPhone 14 Pro Max', 'Điện thoại', 32000000, 30),
(3, 'Bàn phím cơ Logitech', 'Phụ kiện', 2500000, 50),
(4, 'Laptop MacBook Air M2', 'Laptop', 29500000, 20),
(5, 'Samsung Galaxy S23 Ultra', 'Điện thoại', 26000000, 25),
(6, 'Chuột không dây Fuhlen', 'Phụ kiện', 450000, 100),
(7, 'Tai nghe Sony WH-1000XM5', 'Phụ kiện', 8500000, 40),
(8, 'Laptop HP Envy 15', 'Laptop', 24000000, 18);

select *
from san_pham
where gia_ban between 20000000 and 30000000 ;

select *
from san_pham
where ten_san_pham like '%Laptop%';

select count(*) as so_luong_phu_kien
from san_pham
where danh_muc = 'Phụ kiện';

select *
from san_pham
order by gia_ban desc
limit 3;


---------bai2-------
create table sach(
id INT PRIMARY KEY,
tieu_de VARCHAR(255),
tac_gia VARCHAR(255),
the_loai VARCHAR(100),
nam_xuat_ban INT,
trang_thai VARCHAR(50)
);
insert into sach(id,tieu_de,tac_gia,the_loai,nam_xuat_ban,trang_thai)
values 
(1, 'Dế Mèn phiêu lưu ký', 'Tô Hoài', 'Văn học', 1941, 'Có sẵn'),
(2, 'Cho tôi xin một vé đi tuổi thơ', 'Nguyễn Nhật Ánh', 'Văn học', 2008, 'Đã mượn'),
(3, 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 1936, 'Có sẵn'),
(4, 'Nhà giả kim', 'Paulo Coelho', 'Tiểu thuyết', 1988, 'Có sẵn'),
(5, 'Mắt biếc', 'Nguyễn Nhật Ánh', 'Văn học', 1990, 'Đã mượn'),
(6, 'Trên đường băng', 'Tony Buổi Sáng', 'Kỹ năng sống', 2015, 'Có sẵn'),
(7, 'Đắc nhân tâm', 'Dale Carnegie', 'Kỹ năng sống', 1936, 'Có sẵn');

select *
from sach
where tac_gia = 'Nguyễn Nhật Ánh';
select *
from sach 
where the_loai in ('Văn học', 'Tiểu thuyết');

select count(*) as so_sach_da_muon
from sach
where trang_thai = 'Đã mượn';

select *
from sach
order by nam_xuat_ban asc
limit 2;


----- bai 3-------
create table phim(
id INT PRIMARY KEY,
tieu_de VARCHAR(255),
dao_dien VARCHAR(255),
nam_phat_hanh INT,
the_loai VARCHAR(100),
diem_danh_gia DECIMAL(3, 1)
);
insert into phim(id,tieu_de,dao_dien,nam_phat_hanh,the_loai,diem_danh_gia)
values (1, 'Inception', 'Christopher Nolan', 2010, 'Khoa học viễn tưởng', 8.8),
(2, 'The Dark Knight', 'Christopher Nolan', 2008, 'Hành động', 9.0),
(3, 'Parasite', 'Bong Joon Ho', 2019, 'Tâm lý', 8.5),
(4, 'Mắt Biếc', 'Victor Vũ', 2019, 'Lãng mạn', 7.8),
(5, 'Interstellar', 'Christopher Nolan', 2014, 'Khoa học viễn tưởng', 8.6),
(6, 'Avengers: Endgame', 'Anthony Russo', 2019, 'Hành động', 8.4),
(7, 'Joker', 'Todd Phillips', 2019, 'Tâm lý', 8.4);

select *
from phim
where dao_dien = 'Christopher Nolan';
select *
from phim
where nam_phat_hanh between 2010 and 2019;
select avg(diem_danh_gia) as diem_trung_binh
from phim;
select *
from phim
order by diem_danh_gia desc
limit 3;



------ bai 4------
create table mon_an(
id INT PRIMARY KEY,
ten_mon VARCHAR(255),
danh_muc VARCHAR(100), -- 'Món chính', 'Khai vị', 'Tráng miệng', 'Đồ uống'
gia_tien INT,
trang_thai_phuc_vu VARCHAR(50) -- 'Đang phục vụ', 'Tạm ngưng'
);
insert into mon_an(id,ten_mon,danh_muc,gia_tien,trang_thai_phuc_vu) 
values
(1, 'Phở Bò Tái', 'Món chính', 50000, 'Đang phục vụ'),
(2, 'Cơm Gà Xối Mỡ', 'Món chính', 45000, 'Đang phục vụ'),
(3, 'Gỏi Cuốn Tôm Thịt', 'Khai vị', 30000, 'Đang phục vụ'),
(4, 'Bún Bò Huế', 'Món chính', 55000, 'Tạm ngưng'),
(5, 'Nước Cam Ép', 'Đồ uống', 25000, 'Đang phục vụ'),
(6, 'Chè Hạt Sen', 'Tráng miệng', 20000, 'Đang phục vụ'),
(7, 'Cà Phê Sữa Đá', 'Đồ uống', 22000, 'Đang phục vụ'),
(8, 'Bò Lúc Lắc', 'Món chính', 70000, 'Đang phục vụ');

select *
from mon_an
where danh_muc in ( 'Món chính', 'Khai vị');

select *
from mon_an
where trang_thai_phuc_vu = 'Đang phục vụ'
  and gia_tien = (
        select min(gia_tien)
        from mon_an
        where trang_thai_phuc_vu = 'Đang phục vụ'
  );


select *
from mon_an
order by gia_tien asc
limit 3;  
  
    
    
