drop database if exists StudentManagement;
create database StudentManagement;
use StudentManagement;

drop table if exists Student;
create table Student(
    student_id int primary key,
    full_name varchar(100) not null,
    date_of_birth date,
    email varchar(100) unique
);

insert into Student(student_id, full_name, date_of_birth, email)
values (1, 'Nguyen Van A', '2005-03-15', 'an.nv@rikkei.edu.vn');

insert into Student(student_id, full_name, date_of_birth, email)
values (2, 'Tran Thi Bi', '2004-07-20', 'binh.tt@rikkei.edu.vn');

insert into Student(student_id, full_name, date_of_birth, email)
values (3, 'Nguyen Quyet Thang', '2004-07-26', 'weanny2004@gmail.com');

select * from Student;

select student_id, full_name from Student;