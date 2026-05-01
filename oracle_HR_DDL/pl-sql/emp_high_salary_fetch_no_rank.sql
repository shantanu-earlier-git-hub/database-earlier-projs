
/*
 select firstname , lastname , by highest salary of employees
 */

select
    emp.FIRST_NAME,
    emp.LAST_NAME,
    emp.SALARY
from EMPLOYEES emp
order by SALARY desc;

/*
    from above result just provide first 5 rows

 */
select
    emp.FIRST_NAME,
    emp.LAST_NAME,
    emp.SALARY
from EMPLOYEES emp
order by SALARY desc
fetch first 5 rows only;

/*
    lst 5 rows
 */

select
    emp.FIRST_NAME,
    emp.LAST_NAME,
    emp.SALARY
from EMPLOYEES emp
order by SALARY asc
fetch first 5 rows only;


/*
 fetch only second row
 */

select
    emp.FIRST_NAME,
    emp.LAST_NAME,
    emp.SALARY
from EMPLOYEES emp
order by SALARY desc
offset 1 rows fetch first 1 rows only;

