-- Bước 1: Cập nhật email cho sinh viên có student_id = 3
update Student
set email = 'weanny2004@gmail.com'
where student_id = 3;

update Student
set date_of_birth = '2004-08-15'
where student_id = 2;

delete from Student
where student_id = 5;

select * from Student;