create database course_management;
use course_management;

create table teachers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    salary decimal(12, 2)  not null check (salary >= 0)
);
 
create table courses (
    id int primary key auto_increment,
    course_name varchar(150)  not null,
    teacher_id  int null,
    credits     tinyint not null check (credits > 0),
    tuition_fee decimal(12, 2)  not null check (tuition_fee >= 0),
    foreign key (teacher_id) references teachers(id)
);
 
create table students (
    id int primary key auto_increment,
    full_name varchar(100)  not null,
    date_of_birth date not null,
    gender enum('Nam','Nữ','Khác') not null
);
 
create table enrollments (
    id int primary key auto_increment,
    student_id int not null,
    course_id int not null,
    date date not null,
    score decimal(4, 2) null check (score is null or (score >= 0 and score <= 10)),
    foreign key (student_id) references students(id),
    foreign key (course_id)  references courses(id)
);
 
insert into teachers (full_name, salary) values
    ('Nguyễn Văn An',   18000000),
    ('Trần Thị Bích',   20000000),
    ('Lê Hoàng Cường',  22000000);
 
insert into courses (course_name, teacher_id, credits, tuition_fee) values
    ('Lập trình Python cơ bản', 1, 3, 3500000),
    ('Cơ sở dữ liệu IT', 1, 3, 3200000),
    ('Toán rời rạc', 2, 4, 2800000),
    ('Kỹ năng giao tiếp', 2, 2, 2000000),
    ('Thiết kế Web - HTML & CSS',  3, 3, 3000000),
    ('Nhập môn Trí tuệ nhân tạo IT', null, 4, 4000000);  -- chưa phân công
 
insert into students (full_name, date_of_birth, gender) values
    ('Phạm Minh Đức', '2003-04-15', 'Nam'),
    ('Hoàng Thị Lan', '2003-09-22', 'Nữ'),
    ('Vũ Quang Huy',  '2002-11-05', 'Nam'),
    ('Đặng Thị Thu', '2004-01-30', 'Nữ'),
    ('Bùi Văn Tùng', '2003-07-18', 'Nam'),
    ('Ngô Thị Hà', '2002-03-12', 'Nữ'),
    ('Đinh Công Sơn', '2004-06-25', 'Nam'),
    ('Lý Thị Ngọc', '2003-12-08', 'Nữ'),
    ('Trương Văn Khoa', '2002-08-14', 'Nam'),
    ('Mai Thị Phương', '2004-02-20', 'Nữ');
 
insert into enrollments (student_id, course_id, date, score) values
    (1,  1, '2024-09-01',  7.50),
    (1,  3, '2024-09-01',  8.00),
    (2,  1, '2024-09-02',  6.50),
    (2,  4, '2024-09-02',  9.00),
    (3,  2, '2024-09-03',  7.00),
    (3,  5, '2024-09-03',  8.50),
    (4,  1, '2024-09-04',  5.50),
    (4,  2, '2024-09-04',  6.00),
    (5,  3, '2024-09-05',  9.50),
    (5,  4, '2024-09-05',  7.50),
    (6,  5, '2024-09-06',  8.00),
    (7,  1, '2024-09-07',  7.00),
    (8,  2, '2024-09-07',  6.50),
    (9,  3, '2024-09-08',  null),  
    (10, 5, '2024-09-08',  null);  -- chưa thi
 
update teachers
set    salary = salary * 1.1
where  id in (
    select distinct teacher_id
    from   courses
    where  course_name like '%IT%'
      and  teacher_id is not null
);

select * from teachers;
select * from courses;
select * from students;
select * from enrollments;