


/*
 login to db as user " sys as sysdba" and password ...

 pluggable db open and close script
 */

select name, open_mode from v$pdbs;

alter pluggable database ORCLPDB open;

alter session set container=ORCLPDB;

--alter pluggable database ORCLPDB close;




