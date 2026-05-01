/*
    find the employees with same salary
*/

select emp1.EMPLOYEE_ID, emp1.SALARY
from EMPLOYEES emp1
         inner join
     EMPLOYEES emp2
     on (
         emp1.SALARY = emp2.SALARY
             and emp1.EMPLOYEE_ID < > emp2.EMPLOYEE_ID
         )




