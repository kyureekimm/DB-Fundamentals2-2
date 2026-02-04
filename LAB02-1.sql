alter table course0746 
add (dept_no varchar2(10)
      references dept0746(dept_id));
      
desc course0746
insert into course0746 (course_id, title, credit, dept_no) values ('E410', '인공지능', 3, '923');
insert into course0746 (course_id, title, credit) values ('L202', '서양미술사', 3);

select * from course0746;

update course0746
set dept_no = '920', credit = credit + 1
where course_id like 'C%';


update dept0746
set dept_name = '컴퓨터학과'
where dept_name = '컴퓨터공학과';

delete from course0746
where course_id = 'C501';

select * from dept0746;

delete from dept0746
where dept_id='925';

