use ss3_lession6;

insert into Student(student_id, full_name, date_of_birth, email)
values (5, 'Pham Thi Dao', '2005-06-20', 'dao.pham@rikkei.edu.vn');

insert into Enrollment(student_id, subject_id, enroll_date)
values (5, 1, '2024-02-01');

insert into Enrollment(student_id, subject_id, enroll_date)
values (5, 3, '2024-02-01');

insert into Score(student_id, subject_id, mid_score, final_score)
values (5, 1, 6.5, 7.0);

insert into Score(student_id, subject_id, mid_score, final_score)
values (5, 3, 7.5, 8.0);

update Score
set final_score = 8.5
where student_id = 5 and subject_id = 3;

delete from Enrollment
where student_id = 5 and subject_id = 1;

select * from Score;