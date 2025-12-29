
drop database if exists ss3_lession4;
create database ss3_lession4;
use ss3_lession4;

create table Student(
    student_id int primary key,
    full_name varchar(100) not null,
    date_of_birth date,
    email varchar(100) unique
);

insert into Student(student_id, full_name, date_of_birth, email)
values (1, 'Nguyen Van An', '2005-03-15', 'an.nv@rikkei.edu.vn');

insert into Student(student_id, full_name, date_of_birth, email)
values (2, 'Tran Thi Binh', '2004-07-20', 'binh.tt@rikkei.edu.vn');

insert into Student(student_id, full_name, date_of_birth, email)
values (3, 'Le Hoang Cuong', '2005-01-10', 'cuong.lh@rikkei.edu.vn');

create table Subject(
    subject_id int primary key,
    subject_name varchar(100) not null,
    credit int not null,
    constraint CK_Credit check (credit > 0)
);

insert into Subject(subject_id, subject_name, credit)
values (1, 'Toán cao cấp', 3);

insert into Subject(subject_id, subject_name, credit)
values (2, 'Lập trình C', 4);

insert into Subject(subject_id, subject_name, credit)
values (3, 'Cơ sở dữ liệu', 3);

insert into Subject(subject_id, subject_name, credit)
values (4, 'Tiếng Anh', 2);

insert into Subject(subject_id, subject_name, credit)
values (5, 'Lập trình Java', 4);

drop table if exists Enrollment;
create table Enrollment(
    student_id int not null,
    subject_id int not null,
    enroll_date date not null,
    
    primary key (student_id, subject_id),
    
    constraint FK_Enrollment_Student foreign key (student_id)
        references Student(student_id)
        on update cascade
        on delete cascade,
    
    constraint FK_Enrollment_Subject foreign key (subject_id)
        references Subject(subject_id)
        on update cascade
        on delete cascade
);

-- Thêm dữ liệu đăng ký môn học

insert into Enrollment(student_id, subject_id, enroll_date)
values (1, 1, '2024-01-15');

insert into Enrollment(student_id, subject_id, enroll_date)
values (1, 2, '2024-01-15');

insert into Enrollment(student_id, subject_id, enroll_date)
values (1, 3, '2024-01-16');

insert into Enrollment(student_id, subject_id, enroll_date)
values (2, 2, '2024-01-17');

insert into Enrollment(student_id, subject_id, enroll_date)
values (2, 4, '2024-01-17');

insert into Enrollment(student_id, subject_id, enroll_date)
values (3, 1, '2024-01-18');

insert into Enrollment(student_id, subject_id, enroll_date)
values (3, 5, '2024-01-18');

select * from Enrollment;

select * from Enrollment
where student_id = 1;