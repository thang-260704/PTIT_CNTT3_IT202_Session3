create database course_online;
use course_online;

create table students (
	student_id int primary key auto_increment,
    full_name varchar(100),
    email varchar(255),
    gender enum('male','female','other'),
    date_of_birth date,
    class_name varchar(20)
);

create table subjects (
	subject_id int primary key auto_increment,
    subject_name varchar(255),
    credit_hours int
);

create table enrollment (
	subject_id int,
    student_id int,
    semeter varchar(20),
    regist_date datetime,
    primary key (subject_id, student_id),
    foreign key (subject_id) references subjects (subject_id),
    foreign key (student_id) references students (student_id)
);


-- Thêm dữ liệu cho bảng students
insert into students(full_name, email, gender, date_of_birth, class_name)
values ('Nguyen Van A', 'a.nv@gmail.com', 'male', '2005-01-15', 'CN01');

insert into students(full_name, email, gender, date_of_birth, class_name)
values ('Tran Thi B', 'b.tt@gmail.com', 'female', '2005-03-20', 'CN01');

insert into students(full_name, email, gender, date_of_birth, class_name)
values ('Le Van C', 'c.lv@gmail.com', 'male', '2004-08-10', 'CN02');

insert into students(full_name, email, gender, date_of_birth, class_name)
values ('Pham Thi D', 'd.pt@gmail.com', 'female', '2005-05-25', 'CN02');

insert into students(full_name, email, gender, date_of_birth, class_name)
values ('Hoang Van E', 'e.hv@gmail.com', 'male', '2004-12-30', 'CN03');

-- Thêm dữ liệu cho bảng subjects
insert into subjects(subject_name, credit_hours)
values ('Lập trình Java', 4);

insert into subjects(subject_name, credit_hours)
values ('Lập trình C', 3);

insert into subjects(subject_name, credit_hours)
values ('Cơ sở dữ liệu', 3);

insert into subjects(subject_name, credit_hours)
values ('Toán cao cấp', 4);

insert into subjects(subject_name, credit_hours)
values ('Tiếng Anh', 2);

-- Thêm dữ liệu cho bảng enrollment
insert into enrollment(subject_id, student_id, semeter, regist_date)
values (1, 1, 'Spring 2024', '2024-01-10 08:00:00');

insert into enrollment(subject_id, student_id, semeter, regist_date)
values (2, 1, 'Spring 2024', '2024-01-10 08:05:00');

insert into enrollment(subject_id, student_id, semeter, regist_date)
values (3, 3, 'Spring 2024', '2024-01-11 09:00:00');

insert into enrollment(subject_id, student_id, semeter, regist_date)
values (4, 4, 'Spring 2024', '2024-01-11 10:00:00');

insert into enrollment(subject_id, student_id, semeter, regist_date)
values (5, 5, 'Spring 2024', '2024-01-12 08:30:00');

update students
set full_name = concat(full_name, ' Gioi')
where student_id = 1;

update subjects
set subject_name = 'Môn học lập trình C'
where subject_name = 'Lập trình C';

delete from subjects
where subject_id = 2;

delete from subjects
where subject_id = 3;

insert into enrollment(subject_id, student_id, semeter, regist_date)
values (1, 2, 'Spring 2024', '2024-01-15 14:00:00');

delete from enrollment
where subject_id = 1 and student_id = 2;