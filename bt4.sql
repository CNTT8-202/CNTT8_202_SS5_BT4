use ss05_04;

-- tạo bảng orders
create table orders (
    id int primary key,
    customer_name varchar(100),
    status varchar(20),
    reason varchar(50)
);

-- dữ liệu mẫu
insert into orders (id, customer_name, status, reason) values
(1, 'an', 'failed', 'khach_huy'),
(2, 'binh', 'failed', 'quan_dong_cua'),
(3, 'cuong', 'success', null),
(4, 'dung', 'failed', 'khong_co_tai_xe'),
(5, 'huy', 'failed', 'bom_hang');

--------------------------------------------------
-- cách 1: dùng OR
select *
from orders
where status = 'failed'
  and (
        reason = 'khach_huy'
     or reason = 'quan_dong_cua'
     or reason = 'khong_co_tai_xe'
     or reason = 'bom_hang'
  );

--------------------------------------------------
-- cách 2: dùng IN (tốt hơn)
select *
from orders
where status = 'failed'
  and reason in ('khach_huy', 'quan_dong_cua', 'khong_co_tai_xe', 'bom_hang');