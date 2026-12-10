-- Functions 

use employees;
select * from employee;
-- Find count of employees in IT department
select count(*) from employee where department = "IT";


-- find count of managers in IT department
select count(*) from employee where department = "IT" and position like "%manager%";


-- find max salary in marketing department
select department, max(salary) as maximum_salary from employee where department = "marketing";


-- find total salary of trainee in HR department
select department, sum(salary) as total_salary from employee where department ="HR";


-- what is the salary disparity between managers
select max(salary) as max_salary, min(salary) as min_salary, 
max(salary)-min(salary) as disparity from employee where position like "%manager%"; 


-- find employees with salary > average salary
-- this ques is done with the group by clause bcz aggregation function is done before the where clause


-- give full name (first + last) of employees in Upper case
select first_name , last_name, concat(first_name," ",last_name) as Full_Name from employee;


-- find length of email id in HR department having the longest email id
select max(length(email)) from employee where department = "HR" ;


-- find characters before @ in email id
select left(email,locate("@",email)-1) from employee ;


-- find characters after @ in email id
select right(email,length(email) - locate("@",email)) from employee;


-- find characters after "@" and before "." in email id
select email from employee;
select mid(email,locate("@",email)+1,(locate(".com",email)-locate("@",email))-1) from employee;
-- or 
select mid(email,locate("@",email)+1,locate(".",email,locate("@",email))-locate("@",email)-1) from employee;


-- Date Time Functions

-- find employees joined between 2024 and 2026
select * from employee where date_of_joining between "2024-01-01" and "2026-12-31";
-- or
select * from employee where year(date_of_joining) between 2024 and 2026;


-- find how long have employees been in this company w.r.t year in terms of experience 
select first_name,year(curdate())-year(date_of_joining) as experience from employee;
-- or we use timestampdiff() function bcz TIMESTAMPDIFF() calculates the actual difference
-- between two dates in the specified unit, such as YEAR, MONTH, or DAY. 

-- find employees who have joined in the month of "January" 
select first_name,date_of_joining from employee where monthname(date_of_joining) = "January";


-- find count of employees joined on weekdays
select count(*) from employee where dayofweek(date_of_joining) not in (1,7);
-- dayofweek ---> sunday = 1 , saturday = 7
-- weekday ---> sunday = 6, saturday = 5 , Tuesday = 1


-- find count of employees joined on weekends
select count(*) from employee where dayofweek(date_of_joining) in (1,7);


-- find employees joined at the end of month from 25th to 30th for every month
select first_name from employee where day(date_of_joining) between 25 and 30;


-- find info of bottom 5 employees with highest salary
select * from employee order by salary asc limit 5;


-- find info of top 5 employees with highest salary
select * from employee order by salary desc limit 5;


-- find employees with the 3rd highest salary
select * from employee order by salary desc limit 1 offset 2;


-- write a SQL query to retrieve employee info with 3rd lowest salary in HR dept
select * from employee where department = "HR" order by salary asc limit 1 offset 2;


-- write a SQL query to retrieve the unique combinations of first_name and last_name from the employee table
select distinct concat(first_name ," ", last_name) from employee; 
