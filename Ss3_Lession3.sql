drop table if exists Subject;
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

select * from Subject;


update Subject
set credit = 4
where subject_id = 1;


update Subject
set subject_name = 'Lập trình C cơ bản'
where subject_id = 2;

select * from Subject;

select * from Subject
where credit >= 4;