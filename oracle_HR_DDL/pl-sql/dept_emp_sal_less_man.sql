
/*
 dept where none emp has salary more than managers
 */
select  distinct DEPARTMENT_ID
from EMPLOYEES emp1
where emp1.DEPARTMENT_ID  in (
 select emp.DEPARTMENT_ID
 from EMPLOYEES emp
 inner join EMPLOYEES mgr
 on emp.MANAGER_ID = mgr.EMPLOYEE_ID
 and emp.SALARY < mgr.SALARY)

