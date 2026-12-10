                               -- Operators
-- write a query to increase the salary of all employees by 10% and display
-- columns first name , old salary and new salary
use employees;
select * from employee;
select first_name,salary as old_salary,salary*1.1 as new_salary from employee;


-- find first_name,salary of employees where salary are in odd numbers
select first_name,salary from employee where salary%2=1;


-- retrieve info of employees where position is manager and dept is HR
select * from employee where position = "manager" and department = "HR";


-- find employee info where position is manager and dept is not IT
select * from employee where position = "manager" and department != "IT";
-- or
select * from employee where position = "manager" and not department = "IT";


-- find employee info where position is manager and dept is not from IT and HR
select * from employee where position = "manager" and
(department != "IT" and department != "HR");


-- find employee info where position is manager and dept is either IT or HR
select * from employee where position = "manager" and
(department = "IT" or department = "HR");
-- or
select * from employee where position = "manager" and department in ("it" ,"hr");


-- find employee info where position is manager and dept is not from IT or HR
select * from employee where position = "manager" and
(department != "IT" and department != "HR");
-- or
select * from employee where position = "manager" and 
department not in ("it","hr");


-- find employee info where salary is greater than 40k and smaller than 60k
select * from employee where salary between 40000 and 60000;


-- list employees names who has joined between '2020-01-01' and '2022-12-31'
select * from employee where date_of_joining between '2020-01-01' and '2022-12-31';


-- write a query to find employees who are either in the HR department 
-- or have a salary between 30000 and 60000
select * from employee where department = "HR" or (salary between 30000 and 60000);


-- LIKE 

-- Give name and position of all managers in my company
select first_name,position from employee where position like "%manager%";


-- give names of all employees whose name matches the pattern 
-- rahul,rahil,rahel,etc
select first_name from employee where first_name like "rah_l";


-- give names of all employees whose name matches the pattern
-- piyush,piynsh,piyash,etc
select first_name from employee where first_name like "piy_sh";


-- Find employees whose first name starts with the letter "A" and whose salary is above 50000
select first_name,salary from employee where first_name like "A%" and salary >50000;
