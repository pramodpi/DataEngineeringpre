use pramod;

/* Problem Statement: Employees with Consecutive Salary Increases

Given an Employee table containing yearly salary records for employees, write a query to find all employees whose salary has increased every year compared to the previous year.

Table: Employee

Column Name	Type
emp_id	int
emp_name	varchar
year	int
salary	int

Example Input:

emp_id	emp_name	year	salary
1	John	2021	40000
1	John	2022	45000
1	John	2023	50000
2	Alice	2021	60000
2	Alice	2022	55000
2	Alice	2023	65000

Expected Output:

emp_id	emp_name
1	John

Explanation: John's salary increased every year (40000 → 45000 → 50000). Alice's salary dropped from 2021 to 2022, so she is excluded.

drop table if exists Employee;
create table Employee
(
emp_id	int,
emp_name varchar(200),
yearjoined	int,
salary	int
);

insert into Employee values (1,'John',2021,40000),(1,'John',2022,45000),(1,'John',2023,50000),(2,'Alice',2021,60000),(2,'Alice',2022,55000),(2,'Alice',2023,65000);
*/
with salary_lag  as (
select emp_id, emp_name, year, salary,
salary - lag(salary) over(partition by emp_id order by year) as pervioussalary
from Employee
)
, salary_gap as (
select 
emp_id,
sum(case when pervioussalary> 0 or pervioussalary is null then 1 else 0 end) as totalpositivecount,
count(*) as totalyears
from salary_lag 
group by emp_id)
select 
distinct emp.emp_id, emp.emp_name 
from
salary_gap ag inner join Employee emp on   emp.emp_id = ag.emp_id 
where ag.totalyears = ag.totalpositivecount

