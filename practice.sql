-------+--------+-----------+------+------------+---------+---------+--------+
| EMPNO | ENAME  | JOB       | MGR  | HIREDATE   | SAL     | COMM    | DEPTNO |
+-------+--------+-----------+------+------------+---------+---------+--------+
|  7369 | SMITH  | CLERK     | 7902 | 1980-12-17 |  800.00 |    NULL |     20 |
|  7499 | ALLEN  | SALESMAN  | 7698 | 1981-02-20 | 1600.00 |  300.00 |     30 |
|  7521 | WARD   | SALESMAN  | 7698 | 1981-02-22 | 1250.00 |  500.00 |     30 |
|  7566 | JONES  | MANAGER   | 7839 | 1981-04-02 | 2975.00 |    NULL |     20 |
|  7654 | MARTIN | SALESMAN  | 7698 | 1981-09-28 | 1250.00 | 1400.00 |     30 |
|  7698 | BLAKE  | MANAGER   | 7839 | 1981-05-01 | 2850.00 |    NULL |     30 |
|  7782 | CLARK  | MANAGER   | 7839 | 1981-06-09 | 2450.00 |    NULL |     10 |
|  7788 | SCOTT  | ANALYST   | 7566 | 1987-04-19 | 3000.00 |    NULL |     20 |
|  7839 | KING   | PRESIDENT | NULL | 1981-11-17 | 5000.00 |    NULL |     10 |
|  7844 | TURNER | SALESMAN  | 7698 | 1981-09-08 | 1500.00 |    0.00 |     30 |
|  7876 | ADAMS  | CLERK     | 7788 | 1987-05-23 | 1100.00 |    NULL |     20 |
|  7900 | JAMES  | CLERK     | 7698 | 1981-12-03 |  950.00 |    NULL |     30 |
|  7902 | FORD   | ANALYST   | 7566 | 1981-12-03 | 3000.00 |    NULL |     20 |
|  7934 | MILLER | CLERK     | 7782 | 1982-01-23 | 1300.00 |    NULL |     10 |
+-------+--------+-----------+------+------------+---------+---------+--------+

Table

50.WAQTD ALL THE DEATILS OF EMPLOYEES WORKING AS SALESMAN IN THE DEPT 20 ABD
EARNING COMM MORE THAN SMITH AND HIRED AFTER KING.
SELECT * FROM EMP WHERE JOB='SALESMAN' AND DEPTNO=20 AND YEAR(HIREDATE)>(SELECT YEAR(HIREDATE) FROM EMP WHERE ENAME='KING') AND COMM >(SELECT COMM FROM EMP WHERE ENAME='SMITH');
Empty set (0.01 sec)

.WAQTD ALL THE DEATILS OF EMPLOYEES WORKING AS SALESMAN IN THE DEPT 20 
SELECT * FROM EMP WHERE JOB='SALESMAN' AND DEPTNO=20;
Empty set (0.02 sec)

51.WAQTD NAMES OF THE EMPLOYEES EARNING MORE THAN SMITH IN SALES DEPT.
 SELECT ENAME FROM EMP WHERE SAL>(SELECT SAL FROM EMP WHERE ENAME='SMITH' HAVING JOB='SALESMAN');
+--------+
| ENAME  |
+--------+
| ALLEN  |
| WARD   |
| MARTIN |
| TURNER |
+--------+

52.WAQTD DETAILS OF THE EMPLOYEES WORKING AS ANALYST IN THE MGR GRATER THAN 700.
 SELECT * FROM EMP WHERE JOB='ANALYST' HAVING MGR>700;
+-------+-------+---------+------+------------+---------+------+--------+
| EMPNO | ENAME | JOB     | MGR  | HIREDATE   | SAL     | COMM | DEPTNO |
+-------+-------+---------+------+------------+---------+------+--------+
|  7788 | SCOTT | ANALYST | 7566 | 1987-04-19 | 3000.00 | NULL |     20 |
|  7902 | FORD  | ANALYST | 7566 | 1981-12-03 | 3000.00 | NULL |     20 |
+-------+-------+---------+------+------------+---------+------+--------+

53.DISPLAY ALL THE EMPLOYEES WHOSE JOB NAME ENDING WITH 'S'.
 SELECT * FROM EMP WHERE JOB LIKE '%S';
Empty set (0.00 sec)


DISPLAY ALL THE EMPLOYEES WHOSE JOB NAME START WITH 'A'
mysql> SELECT * FROM EMP WHERE JOB LIKE 'A%';
+-------+-------+---------+------+------------+---------+------+--------+
| EMPNO | ENAME | JOB     | MGR  | HIREDATE   | SAL     | COMM | DEPTNO |
+-------+-------+---------+------+------------+---------+------+--------+
|  7788 | SCOTT | ANALYST | 7566 | 1987-04-19 | 3000.00 | NULL |     20 |
|  7902 | FORD  | ANALYST | 7566 | 1981-12-03 | 3000.00 | NULL |     20 |
+-------+-------+---------+------+------------+---------+------+--------+

54.WAQTD NAME , ANNUAL SALARY OF THE EMPLOYEES IF THEIR ANNUAL SALARY IS MORE
THAN ALL THE MANAGER.
 SELECT ENAME ,SAL FROM EMP WHERE SAL>(SELECT SUM(SAL) FROM EMP WHERE JOB='MANAGER');
Empty set (0.00 sec)

SUM OF THE SAL WHERE JOB IS MANAGER
 SELECT SUM(SAL) FROM EMP WHERE JOB='MANAGER';
+----------+
| SUM(SAL) |
+----------+
|  8275.00 |
+----------+

55.WAQTD DETAILS OF EMPLOYESS WHOSE HIREDATE GREATER THAN SALESMAN.
SELECT * FROM EMP WHERE DATE(HIREDATE)>(SELECT HIREDATE FROM EMP WHERE ENAME='SALESMAN');
Empty set (0.01 sec)

56.WAQTD THE PRESIDENT SALARY.
SELECT SAL FROM EMP WHERE JOB='SALARY';
Empty set (0.01 sec)57.

57.WAQTD THE COUNT OF EMP IN EACH DEPT.
SELECT COUNT(*),DEPTNO FROM EMP GROUP BY DEPTNO;
+----------+--------+
| COUNT(*) | DEPTNO |
+----------+--------+
|        5 |     20 |
|        6 |     30 |
|        3 |     10 |
+----------+--------+
3 rows in set (0.00 sec)

58.WAQTD THE DNAME OF EMP OF EACH DEPT.

mysql> SELECT ENAME ,DEPTNO FROM EMP ORDER BY DEPTNO ;
+--------+--------+
| ENAME  | DEPTNO |
+--------+--------+
| CLARK  |     10 |
| KING   |     10 |
| MILLER |     10 |
| SMITH  |     20 |
| JONES  |     20 |
| SCOTT  |     20 |
| ADAMS  |     20 |
| FORD   |     20 |
| ALLEN  |     30 |
| WARD   |     30 |
| MARTIN |     30 |
| BLAKE  |     30 |
| TURNER |     30 |
| JAMES  |     30 |
+--------+--------+

59.WAQTD SALARY GREATER THAN ALLEN AND SMITH.
 SELECT SAL FROM EMP WHERE SAL>(SELECT SAL FROM EMP WHERE ENAME='ALLEN' AND ENAME='SMITH');
Empty set (0.00 sec)

 SELECT SAL FROM EMP WHERE ENAME='ALLEN';
+---------+
| SAL     |
+---------+
| 1600.00 |
+---------+

60.WAQTD DETAILS OF AN EMPLOYEE WHOSE SALARY IS GREATER THAN ALLEN AFTER THE HIKE
OF 10%.
 SELECT * FROM EMP WHERE SAL >(SELECT (SAL+(SAL*0.10)) FROM EMP WHERE ENAME='ALLEN');
+-------+-------+-----------+------+------------+---------+------+--------+
| EMPNO | ENAME | JOB       | MGR  | HIREDATE   | SAL     | COMM | DEPTNO |
+-------+-------+-----------+------+------------+---------+------+--------+
|  7566 | JONES | MANAGER   | 7839 | 1981-04-02 | 2975.00 | NULL |     20 |
|  7698 | BLAKE | MANAGER   | 7839 | 1981-05-01 | 2850.00 | NULL |     30 |
|  7782 | CLARK | MANAGER   | 7839 | 1981-06-09 | 2450.00 | NULL |     10 |
|  7788 | SCOTT | ANALYST   | 7566 | 1987-04-19 | 3000.00 | NULL |     20 |
|  7839 | KING  | PRESIDENT | NULL | 1981-11-17 | 5000.00 | NULL |     10 |
|  7902 | FORD  | ANALYST   | 7566 | 1981-12-03 | 3000.00 | NULL |     20 |
+-------+-------+-----------+------+------------+---------+------+--------+			
