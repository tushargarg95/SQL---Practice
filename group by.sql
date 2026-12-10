                               -- Group By
use employees;
-- Retrieve the total number of employees in each department
select department , count(*) from employee group by department;


-- find the avg salary for each department
select department , avg(salary) from employee group by department;


-- get the highest salary for each position
select position , max(salary) from employee group by position;


-- retrieve the total salary expenditure for each department
select department , sum(salary) from employee group by department;


-- count the number of employees joined in each year
select year(date_of_joining) , count(*) from employee group by year(date_of_joining);


											-- Group by Having
-- Retrieve departments with more than or equal to 8 employee
select department , count(*) from employee group by department having count(*) >=8;


-- retrive departments with more than or equal to 8 employees having salary > 60000
select department , count(*) from employee where salary > 60000 group by department having count(*)>=8; 

-- find positions with an avg salary greater than 50000
select position , avg(salary) from employee group by position having avg(salary)>50000; 


-- find the 2nd highest department where total salary expenditure exceeds 350000
select department , sum(salary) from employee group by department having sum(salary) > 350000
order by sum(salary) desc limit 1 offset 1;


-- find duplicate employees based on first_name
select first_name , count(*) from employee group by first_name having count(*)>1; 


-- how many employees are there in each department for each position
select department , position , count(*) from employee group by department , position order by department asc; 


-- what is the average salary for each department and position
select department , position , avg(salary) from employee group by department,position order by department;

