set echo on

select stu_id, name
from student
where address = '대전' AND year = 4;

select p.name, p.resident_id
from professor p join department d
     using (dept_id)
where d.dept_name='전자공학과' AND p.position = '부교수';

select distinct d.dept_name
from department d join professor p
      using(dept_id)
where p.year_emp > 2002;

//4 규리안됨
select s.stu_id, s.name
from takes t, student s 
where t.stu_id=s.stu_id AND t.class_id like '%02' AND t.grade > 'B0';
//like 쓰면됨

//4.교수님코드
SELECT stu_id, name
FROM student JOIN takes USING (stu_id)
WHERE class_id LIKE '%02' AND grade <= 'B0'; 

//5
select distinct p.prof_id, p.name, p.position
from professor p, class c
where p.prof_id = c.prof_id AND c.year=2012 and c.semester=1
order by name;

//6
select course.title, professor.name
from class, course, professor
where class.course_id = course.course_id AND class.prof_id = professor.prof_id
      AND class.year=2012 AND class.enroll >= 40;
      
//7
select class.course_id, takes.stu_id, takes.grade
from class join takes using (class_id)
where class.year=2012 AND class.semester=2
order by course_id;
//수강생 없는 과목도 결과에 포함시키려면 외부조인을 해야함. not자연조인

//8규리 안됨
select s.stu_id, s.name, t.grade
from (student s join takes t using (stu_id))
                join class c using (class_id)
where c.course_id = 'C502';

//8정현
SELECT s.stu_id, s.name, t.grade
FROM student s JOIN takes t ON s.stu_id = t.stu_id
               JOIN class c ON t.class_id = c.class_id
WHERE c.course_id = 'C502';



//9
select prof_id
from professor 
minus
select prof_id
from class 
where year=2012 and semester=1;

//10 규리안됨
select s2.stu_id, s2.name, s2.address
from student s1, student s2
where s1.dept_id=s2.dept_id AND s1.stu_id = 1292303;

//10나경코드
SELECT student.stu_id, student.name, student.address
FROM student
WHERE student.dept_id = (
            SELECT dept_id 
            FROM student 
            WHERE stu_id = '1292303'
    ) AND student.stu_id != '1292303';
