create table EMPLOYEES
(
    EMPLOYEE_ID    NUMBER(6)    not null
        constraint EMP_EMP_ID_PK
            primary key,
    FIRST_NAME     VARCHAR2(20),
    LAST_NAME      VARCHAR2(25) not null
        constraint EMP_LAST_NAME_NN
            check ("LAST_NAME" IS NOT NULL),
    EMAIL          VARCHAR2(25) not null
        constraint EMP_EMAIL_UK
            unique
        constraint EMP_EMAIL_NN
            check ("EMAIL" IS NOT NULL),
    PHONE_NUMBER   VARCHAR2(20),
    HIRE_DATE      DATE         not null
        constraint EMP_HIRE_DATE_NN
            check ("HIRE_DATE" IS NOT NULL),
    JOB_ID         VARCHAR2(10) not null
        constraint EMP_JOB_FK
            references JOBS
        constraint EMP_JOB_NN
            check ("JOB_ID" IS NOT NULL),
    SALARY         NUMBER(8, 2)
        constraint EMP_SALARY_MIN
            check (salary > 0),
    COMMISSION_PCT NUMBER(2, 2),
    MANAGER_ID     NUMBER(6)
        constraint EMP_MANAGER_FK
            references EMPLOYEES,
    DEPARTMENT_ID  NUMBER(4)
        constraint EMP_DEPT_FK
            references DEPARTMENTS
)
/

comment on table EMPLOYEES is 'employees table. References with departments,
jobs, job_history tables. Contains a self reference.'
/

comment on column EMPLOYEES.EMPLOYEE_ID is 'Primary key of employees table.'
/

comment on column EMPLOYEES.FIRST_NAME is 'First name of the employee. A not null column.'
/

comment on column EMPLOYEES.LAST_NAME is 'Last name of the employee. A not null column.'
/

comment on column EMPLOYEES.EMAIL is 'Email id of the employee'
/

comment on column EMPLOYEES.PHONE_NUMBER is 'Phone number of the employee; includes country code and area code'
/

comment on column EMPLOYEES.HIRE_DATE is 'Date when the employee started on this job. A not null column.'
/

comment on column EMPLOYEES.JOB_ID is 'Current job of the employee; foreign key to job_id column of the 
jobs table. A not null column.'
/

comment on column EMPLOYEES.SALARY is 'Monthly salary of the employee. Must be greater 
than zero (enforced by constraint emp_salary_min)'
/

comment on column EMPLOYEES.COMMISSION_PCT is 'Commission percentage of the employee; Only employees in sales 
department elgible for commission percentage'
/

comment on column EMPLOYEES.MANAGER_ID is 'Manager id of the employee; has same domain as manager_id in 
departments table. Foreign key to employee_id column of employees table. 
(useful for reflexive joins and CONNECT BY query)'
/

comment on column EMPLOYEES.DEPARTMENT_ID is 'Department id where employee works; foreign key to department_id 
column of the departments table'
/

create index EMP_DEPARTMENT_IX
    on EMPLOYEES (DEPARTMENT_ID)
/

create index EMP_JOB_IX
    on EMPLOYEES (JOB_ID)
/

create index EMP_MANAGER_IX
    on EMPLOYEES (MANAGER_ID)
/

create index EMP_NAME_IX
    on EMPLOYEES (LAST_NAME, FIRST_NAME)
/

