CREATE TABLE EMP(
       EMPNO INT(4) primary key,
       ENAME varchar(10),
       JOB varchar(9),
       MGR INT(4),
       HIREDATE DATE,
       SAL DECIMAL(7, 2),
       COMM DECIMAL(7, 2),
       DEPTNO INT(2)
);
CREATE TABLE DEPT(
       DEPTNO INT(2) primary key,
       DNAME varchar(14),
       LOC varchar(13)
);        