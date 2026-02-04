set echo on

//1   
select year, count(*)
from student
group by year
order by year;

//2
select count(*)
from student
group by dept_id
order by dept_id;

//3
select dept_id,  year, count(*)
from student
group by dept_id, year
order by dept_id, year;

//4-a
select dept_id, count(*)
from student
where address='서울'
group by dept_id;

//4-b 
select dept_name, count(*)
from student join department using(dept_id)
where address='서울'
group by dept_name
order by dept_name;

//5 
select dept_name, count(*)
from student join department using(dept_id)
where address='서울'
group by dept_name
having count(*) >= 2;

//6
select prof_id, count(*), avg(enroll)
from class
group by prof_id
order by prof_id;

//7
select prof_id, count(class_id), avg(enroll)
from professor left outer join class using(prof_id)
group by prof_id
order by prof_id;

//8
select title, sum(enroll)
from class join course using(course_id)
where year = 2012 and  semester = 1
group by title;

//2)중첩질의
//1
select stu_id, name, grade
from (student join takes using(stu_id)) join class using(class_id)
where course_id in
    (select course_id
     from course
     where course_id='C502');
     
//2 틀림 몰라
select distinct *
from (select prof_id
        from professor left outer join class using(prof_id)
        where year = 2012 and semester = 1) A
order by prof_id;

//2 gpt
SELECT professor.prof_id
FROM professor
LEFT JOIN class
ON professor.prof_id = class.prof_id AND class.year = 2012 AND class.semester = 1
WHERE class.prof_id IS NULL;

        
//3 세모
select stu_id, name, address
from student
where dept_id = (select dept_id
                 from student
                 where stu_id='1292303') AND stu_id !='1292303';
                 
//4 완벽
select prof_id, year_emp
from professor
where 2023-year_emp >= (select max(2023-year_emp)
                        from professor);
                        
select prof_id, year_emp
from professor
where year_emp <= (select min(year_emp)
                        from professor);
                        
//5 마지막where 가 이해안됨
select p1.dept_id, p1.prof_id, p1.year_emp
from professor p1
where year_emp = (select min(year_emp)
                        from professor p2
                        where p1.dept_id=p2.dept_id);
        




