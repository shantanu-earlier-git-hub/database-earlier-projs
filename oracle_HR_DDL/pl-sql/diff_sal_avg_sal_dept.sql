/*
    difference between salary and avg(sal) in the dept.
 */

select
    department_id,
    employee_id,
    salary,
    AVG(salary) over (partition by department_id) as avg_sal,
    (salary - avg(salary) over (partition by department_id)) as diff
from employees
group by department_id, employee_id,salary;

