CREATE DATABASE session06;

CREATE SCHEMA btvn03;

set search_path to btvn03;

create table customers
(
    id     serial primary key,
    name   varchar(100),
    email  varchar(100),
    phone  varchar(20),
    points int
);

--1. Thêm 7 khách hàng (trong đó có 1 người không có email)
INSERT INTO Customers (name, email, phone, points)
VALUES ('Nguyễn Văn A', 'nva@gmail.com', '0901234567', 150),
       ('Trần Thị B', 'ttb@gmail.com', '0912345678', 300),
       ('Lê Văn C', NULL, '0923456789', 50),
       ('Phạm Thị D', 'ptd@gmail.com', '0934567890', 450),
       ('Nguyễn Văn A', 'nva2@gmail.com', '0945678901', 120),
       ('Vũ Quang E', 'vqe@gmail.com', '0956789012', 400),
       ('Đặng Hữu F', 'dhf@gmail.com', '0967890123', 250);

--2. Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
select distinct name
from customers;

--3. Tìm các khách hàng chưa có email (IS NULL)
select *
from customers
where email is null;

--4. Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (gợi ý: dùng OFFSET)
select *
from customers
order by points desc
limit 3 offset 1;

--5. Sắp xếp danh sách khách hàng theo tên giảm dần
select *
from customers
order by name desc;