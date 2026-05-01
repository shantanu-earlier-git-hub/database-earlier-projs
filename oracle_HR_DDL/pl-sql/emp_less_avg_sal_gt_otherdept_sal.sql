
/*
    employee having less than avg salary and higher salary than other dept

 */

select emp1.EMPLOYEE_ID,
       emp1.DEPARTMENT_ID,
       emp1.SALARY as salary
from EMPLOYEES emp1
inner join
(select
     DEPARTMENT_ID,
     avg(SALARY) as avg_salary
     from EMPLOYEES
group by DEPARTMENT_ID) emp2
on
    emp1.DEPARTMENT_ID = emp2.DEPARTMENT_ID and
    emp1.SALARY < emp2.avg_salary
    and emp1.SALARY > any(select avg(salary) from EMPLOYEES group by EMPLOYEES.DEPARTMENT_ID)
    order by emp1.DEPARTMENT_ID
;


