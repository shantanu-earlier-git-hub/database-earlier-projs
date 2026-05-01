select
    EMPLOYEE_ID,
    SALARY
from EMPLOYEES
where SALARY > 5000
order by EMPLOYEE_ID
offset 10 rows fetch next 10 rows only;


select
        SALARY,
        avg(SALARY)
from EMPLOYEES
group by SALARY
having avg(salary) > 1000;


with avg_temp (avg_sal) as (
    select
        avg(salary)
    from EMPLOYEES
)
select SALARY
    from EMPLOYEES emp, avg_temp
where emp.SALARY > avg_sal;


select
    DEPARTMENT_ID as deptId,
    count(EMPLOYEE_ID) as emp_count
from EMPLOYEES emp
group by emp.DEPARTMENT_ID
order by emp_count desc
FETCH first 3 rows only;