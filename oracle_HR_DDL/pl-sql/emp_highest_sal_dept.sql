/*
    employee has higest salary in department

 */

/*
    using Rank() function

 */

select DEPARTMENT_ID, SALARY
from(
select
    EMPLOYEE_ID,
    DEPARTMENT_ID,
    SALARY,
    RANK() over (partition by DEPARTMENT_ID order by SALARY desc) as sal
    from EMPLOYEES ) e
where e.sal = 1;


/*
    using inner join

 */


select emp1.DEPARTMENT_ID,
       emp1.SALARY
    from EMPLOYEES emp1
inner join
( select emp2.DEPARTMENT_ID as dept_id,
         max(emp2.SALARY) as max_sal
    from EMPLOYEES emp2
group by emp2.DEPARTMENT_ID)
on
    emp1.SALARY =  max_sal
and emp1.DEPARTMENT_ID = dept_id
order by emp1.DEPARTMENT_ID






