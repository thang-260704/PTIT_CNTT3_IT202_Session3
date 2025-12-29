use ss3_lession4;

drop table if exists Score;
create table Score(
    student_id int not null,
    subject_id int not null,
    mid_score decimal(3,1),
    final_score decimal(3,1),
    
    primary key (student_id, subject_id),
    
    constraint FK_Score_Student foreign key (student_id)
        references Student(student_id),
    
    constraint FK_Score_Subject foreign key (subject_id)
        references Subject(subject_id),
    
    constraint CK_MidScore check (mid_score >= 0 and mid_score <= 10),
    constraint CK_FinalScore check (final_score >= 0 and final_score <= 10)
);

insert into Score(student_id, subject_id, mid_score, final_score)
values (1, 1, 7.5, 8.0);

insert into Score(student_id, subject_id, mid_score, final_score)
values (1, 2, 6.0, 7.5);

insert into Score(student_id, subject_id, mid_score, final_score)
values (2, 2, 9.0, 8.5);

insert into Score(student_id, subject_id, mid_score, final_score)
values (2, 4, 7.0, 6.5);

update Score
set final_score = 8.5
where student_id = 1 and subject_id = 2;

select * from Score;

select * from Score
where final_score >= 8;