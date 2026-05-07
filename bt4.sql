-- Toàn bộ truy vấn ngoài sẽ trả về rỗng. Vì NOT IN tương đương với `!= 1 AND != 2 AND != NULL`. Phép so sánh `!= NULL` luôn ra FALSE khiến toàn bộ điều kiện sụp đổ.
-- để code sống sót qua các đợt rác dữ liệu null sau này là loại bỏ null ngay trong subquery
-- sử dụng câu lệnh: IS NOT NULL

-- vá lỗi:

create database bt4_ss7_db;
use bt4_ss7_db;

create table courses (
    id int primary key auto_increment,
    title varchar(255),
    price decimal(15, 2)
);

create table enrollments (
    id int primary key auto_increment,
    course_id int,
    student_name varchar(100),
    enrollment_date datetime default current_timestamp,
    foreign key (course_id) references courses(id)
);

insert into courses (title, price) values
('java web fullstack', 5000000),
('python for ai', 7000000),
('reactjs basic', 3000000),
('database design', 4000000),
('aws cloud architect', 9000000);

insert into enrollments (course_id, student_name) values
(1, 'nguyen van a'),
(2, 'tran thi b'),
(1, 'le van c'),
(null, 'uu nhi rác hệ thống'),
(null, 'dòng lỗi mạng');

select * from courses
where id not in (
	select course_id 
    from enrollments 
    where course_id is not null
);