create database session7_gioi8;
use session7_gioi8;
create table ghidanh(
	id_ghidanh int primary key,
    id_hocvien int,
    id_khoahoc int,
    tenkhoahoc varchar(255),
    tengiangvien varchar(255),
    giatien int,
    ngayghidanh date,
    trangthaihoanthanh varchar(50)
);
insert into ghidanh values
	(1, 101, 1, 'SQL cho nguoi moi bat dau', 'Nguyen Van A', 500000, '2023-01-20', 'Da hoan thanh'),
	(2, 102, 1, 'SQL cho nguoi moi bat dau', 'Nguyen Van A', 500000, '2023-02-15', 'Chua hoan thanh'),
	(3, 103, 2, 'Python co ban', 'Tran Thi B', 700000, '2023-02-25', 'Da hoan thanh'),
	(4, 101, 2, 'Python co ban', 'Tran Thi B', 700000, '2023-03-05', 'Da hoan thanh'),
	(5, 104, 3, 'Thiet ke Web chuyen nghiep', 'Le Van C', 1200000, '2023-03-10', 'Chua hoan thanh'),
	(6, 102, 3, 'Thiet ke Web chuyen nghiep', 'Le Van C', 1200000, '2023-04-12', 'Chua hoan thanh'),
	(7, 105, 1, 'SQL cho nguoi moi bat dau', 'Nguyen Van A', 600000, '2023-05-15', 'Da hoan thanh'),
	(8, 103, 3, 'Thiet ke Web chuyen nghiep', 'Le Van C', 1200000, '2023-05-20', 'Da hoan thanh'),
	(9, 101, 4, 'Machine Learning ung dung', 'Nguyen Van A', 1500000, '2023-06-01', 'Chua hoan thanh'),
	(10, 106, 2, 'Python co ban', 'Tran Thi B', 700000, '2022-11-30', 'Da hoan thanh'),
	(11, 102, 2, 'Python co ban', 'Tran Thi B', 700000, '2023-07-01', 'Chua hoan thanh');
select * from ghidanh;
-- Đánh giá hiệu suất giảng viên trong Quý 1 năm 2023: Tìm những giảng viên có tổng doanh thu từ các khóa học trong Quý 1/2023 (tháng 1, 2, 3) lớn hơn 1,000,000. Hiển thị ten_giang_vien và tong_doanh_thu_q1.
select tengiangvien,
    SUM(giatien) as tong_doanh_thu_q1
    from ghidanh
    where ngayghidanh between '2023-01-01' and '2023-03-31'
    group by tengiangvien
    having SUM(giatien) > 1000000;

-- Tìm các khóa học phổ biến nhưng có tỷ lệ hoàn thành thấp: Liệt kê các khóa học có ít nhất 2 học viên ghi danh và có tỷ lệ hoàn thành dưới 50%. Tỷ lệ hoàn thành được tính bằng (số lượt hoàn thành / tổng số lượt ghi danh) * 100. Hiển thị ten_khoa_hoc, so_luong_ghi_danh, và ty_le_hoan_thanh.
select tenkhoahoc,
	count(*) as so_luong_ghi_danh,
    SUM(case when trangthaihoanthanh = 'Da hoan thanh' then 1 else 0 end)/count(*) *100 < 50 
	-- Công thức tính %: 'số lượt hoàn thành' / 'số lượt ghi danh' x100
    from ghidanh
    group by tenkhoahoc
    having count(*) >= 2 and SUM(case when trangthaihoanthanh = 'Da hoan thanh' then 1 else 0 end)/count(*) *100 < 50;

-- Xác định học viên tích cực nhất: Liệt kê những học viên đã ghi danh vào ít nhất 2 khóa học khác nhau và có tổng chi tiêu lớn hơn 1,000,000. Hiển thị id_hoc_vien, so_khoa_hoc_da_dang_ky và tong_chi_tieu.
select id_hocvien,
	count(distinct id_khoahoc) as so_khoa_hoc_da_dang_ky,
    SUM(giatien) as tong_chi_tieu
    from ghidanh
    group by id_hocvien
    having count(distinct id_khoahoc) >= 2 and  SUM(giatien) > 1000000;

-- Phân tích doanh thu theo tháng trong năm 2023: Tính tổng doanh thu cho mỗi tháng trong năm 2023. Chỉ hiển thị những tháng có doanh thu lớn hơn 1,000,000. Hiển thị thang_ghi_danh và tong_doanh_thu. Sắp xếp kết quả theo tháng tăng dần.
select 
	month(ngayghidanh) as thang_ghi_danh,
    SUM(giatien) as tong_doanh_thu
    from ghidanh
    where year(ngayghidanh) = 2023
    group by month(ngayghidanh)
    having SUM(giatien) > 1000000
    order by month(ngayghidanh);
