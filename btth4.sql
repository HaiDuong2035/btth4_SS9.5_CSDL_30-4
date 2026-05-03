create database btth4;
use btth4;
create table teachers (
	id int primary key auto_increment,
    full_name varchar(100) not null,
    salary decimal(10, 2) not null check(salary >= 0)
);
create table courses (
	id int primary key auto_increment,
    course_name varchar(100) not null unique,
    teacher_id int,
    foreign key (teacher_id) references teachers(id),
    credits text not null,
    tuition_fee decimal(10, 2) not null check(tuition_fee >= 0) 
);
create table students (
	id varchar(5) primary key,
    full_name varchar(100) not null,
    date_of_birth date not null,
    gender enum('nam', 'nữ')
);
create table enrollments (
	id int primary key auto_increment,
    student_id varchar(5),
    foreign key (student_id) references students(id),
    course_id int,
    foreign key (course_id) references courses(id),
    enrollment_date date not null default(current_date()),
    score decimal(2, 1) check(score between 0 and 10 or score is null)
);
insert teachers(full_name, salary) values
('Nguyễn Thanh A', 7000000),
('Vũ Ngọc B', 6500000),
('Trần Thị C', 7500000);
insert courses(course_name, teacher_id, credits, tuition_fee) values
('IT', 1, 'IT', 1500000),
('Lập trình C++', 1, 'C++', 2000000),
('Triết học', 2, 'Mác Lê-nin', 1500000),
('Lập trình web', 2, 'HTML, CSS, JS', 1000000),
('Cơ sở dữ liệu', null, 'SQL', 2000000),
('Tiếng Anh Giao Tiếp', 3, 'English', 1500000);
insert students values
('SV001', 'Nguyễn Văn A', '2003-01-10', 'nam'),
('SV002', 'Trần Thị B', '2002-05-22', 'nữ'),
('SV003', 'Lê Văn C', '2005-07-15', 'nam'),
('SV004', 'Phạm Thị D', '2001-03-18', 'nữ'),
('SV005', 'Hoàng Văn E', '2002-12-01', 'nam'),
('SV006', 'Đỗ Thị F', '2005-09-09', 'nữ'),
('SV007', 'Nguyễn Văn G', '2001-11-11', 'nam'),
('SV008', 'Trần Thị H', '2002-06-30', 'nữ'),
('SV009', 'Lê Văn I', '2003-08-25', 'nam'),
('SV010', 'Phạm Thị K', '2005-02-14', 'nữ');
insert enrollments (student_id, course_id, enrollment_date, score) values
('SV001', 1, '2026-03-01', 8.5),
('SV001', 2, '2026-03-02', 5.0),
('SV002', 1, '2026-03-01', 9.0),
('SV002', 3, '2026-03-03', 6.5),
('SV003', 6, '2026-03-02', 5.0),
('SV003', 4, '2026-03-04', null),
('SV004', 1, '2026-03-01', 7.5),
('SV005', 5, '2026-03-05', 8.0),
('SV006', 6, '2026-03-03', 8.0),
('SV007', 2, '2026-03-02', 4.5),
('SV008', 4, '2026-03-04', 9.5),
('SV009', 5, '2026-03-05', 7.0),
('SV001', 6, '2026-03-01', 8.0),
('SV004', 3, '2026-03-03', null),
('SV006', 2, '2026-03-02', 4.5);
update teachers
set salary = salary * 1.1
where id in (
	select distinct teacher_id
    from courses
    where course_name = 'IT'
);
select id, full_name, date_of_birth
from students
where date_of_birth > (
	select date_of_birth
    from students
    where id = 'SV001'
);
select s.full_name, s.id, e.score
from enrollments e
inner join courses c on c.id = e.course_id
inner join students s on s.id = e.student_id
where e.score = (
	select max(e2.score)
    from enrollments e2
    inner join courses c2 on c2.id = e2.course_id
    where c2.course_name = 'Tiếng Anh Giao Tiếp'
)
and c.course_name = 'Tiếng Anh Giao Tiếp';
select id, full_name
from students
where id not in (
	select student_id
    from enrollments
);
delete from enrollments
where course_id = (
	select id
    from courses
    where course_name = 'Triết học'
);
delete from courses
where course_name = 'Triết học';