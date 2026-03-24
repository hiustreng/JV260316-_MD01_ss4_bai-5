--tạo bảng employees
create table employees(
    id serial primary key ,
    full_name varchar(100) ,
    department varchar(50) ,
    position varchar(50) ,
    salary numeric(10,2),
    bonus numeric(10,2),
    join_year int
);
-- thêm dữ liệu vào bảng
insert into employees(id,full_name,department,position,salary,bonus,join_year)values
                                                                                  (1, 'nguyễn văn huy', 'IT','developer',18000000,1000000,2021),
                                                                                  (2, 'trần thị mai', 'HR','recruiter',12000000,Null,2020),
                                                                                  (3, 'lê quốc trung','IT','tester',15000000,800000,2023),
                                                                                  (4, 'nguyễn văn huy','IT', 'developer',18000000,1000000,2021),
                                                                                  (5, 'phạm ngọc hân','finance','accountant',14000000,null,2019),
                                                                                  (6, 'bùi thị lan','HR','HR Manager',20000000,3000000,2018),
                                                                                  (7, 'đằng Hữu Tài','IT','developer',17000000,null,2022);
-- 1 cập nhật lương thưởng
--1.a Tăng 10% lương cho những nhân viên làm trong phòng IT có mức lương dưới 18,000,000
update employees
set salary = salary*1.1
where department like 'IT' and salary < 18000000;
--1.b Với nhân viên có bonus IS NULL, đặt giá trị bonus = 500000
update employees
set bonus = 500000
where bonus is null;
--3 Truy vấn
--3.a Hiển thị danh sách nhân viên thuộc phòng IT hoặc HR, gia nhập sau năm 2020, và có tổng thu nhập (salary + bonus) lớn hơn 15,000,000
select id, full_name, department, join_year
from employees as e
where e.department in ('IT', 'HR') and e.join_year > 2020 and (e.salary + e.bonus) > 15000000;
--3.b Chỉ lấy 3 nhân viên đầu tiên sau khi sắp xếp giảm dần theo tổng thu nhập
select id,full_name,salary, bonus
from employees e
order by (e.salary + e.bonus) DESC
limit 3;
--4 Tìm tất cả nhân viên có tên bắt đầu bằng “Nguyễn” hoặc kết thúc bằng “Hân”
select id,full_name
from employees e
where e.full_name like 'nguyễn%' or e.full_name like '%hân';
--5 Liệt kê các phòng ban duy nhất có ít nhất một nhân viên có bonus IS NOT NULL
select distinct department
from employees e
where e.bonus is not null;
--6 Hiển thị nhân viên gia nhập trong khoảng từ 2019 đến 2022 (BETWEEN)
select id,full_name,join_year
from employees e
where e.join_year between 2019 and 2022;