/*====================================================
 SCIENCEQTECH EMPLOYEE PERFORMANCE MAPPING PROJECT
====================================================*/

/*====================================================
 TASK 1 : CREATE DATABASE
====================================================*/

CREATE DATABASE IF NOT EXISTS employee;

USE employee;

/*====================================================
 IMPORT CSV FILES USING TABLE DATA IMPORT WIZARD

1. emp_record_table.csv
2. proj_table.csv
3. data_science_team.csv
====================================================*/

/*====================================================
 VERIFY TABLES
====================================================*/

SELECT * FROM emp_record_table;
SELECT * FROM proj_table;
SELECT * FROM data_science_team;

/*====================================================
 TASK 3
 EMPLOYEE DETAILS WITH DEPARTMENT
====================================================*/

SELECT 
    EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT
FROM
    emp_record_table;

/*====================================================
 TASK 4A
 EMPLOYEE RATING LESS THAN 2
====================================================*/

SELECT 
    EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, EMP_RATING
FROM
    emp_record_table
WHERE
    EMP_RATING < 2;

/*====================================================
 TASK 4B
 EMPLOYEE RATING GREATER THAN 4
====================================================*/

SELECT 
    EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, EMP_RATING
FROM
    emp_record_table
WHERE
    EMP_RATING > 4;

/*====================================================
 TASK 4C
 EMPLOYEE RATING BETWEEN 2 AND 4
====================================================*/

SELECT 
    EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, EMP_RATING
FROM
    emp_record_table
WHERE
    EMP_RATING BETWEEN 2 AND 4;

/*====================================================
 TASK 5
 CONCATENATE EMPLOYEE NAME IN FINANCE DEPARTMENT
====================================================*/

SELECT 
    CONCAT(FIRST_NAME, ' ', LAST_NAME) AS NAME
FROM
    emp_record_table
WHERE
    DEPT = 'FINANCE';

/*====================================================
 TASK 6
 EMPLOYEES WHO HAVE REPORTERS
====================================================*/

SELECT 
    M.EMP_ID,
    M.FIRST_NAME,
    M.LAST_NAME,
    COUNT(E.EMP_ID) AS NUMBER_OF_REPORTERS
FROM
    emp_record_table E
        JOIN
    emp_record_table M ON E.MANAGER_ID = M.EMP_ID
GROUP BY M.EMP_ID , M.FIRST_NAME , M.LAST_NAME;

/*====================================================
 TASK 7
 HEALTHCARE AND FINANCE EMPLOYEES USING UNION
====================================================*/

SELECT 
    *
FROM
    emp_record_table
WHERE
    DEPT = 'HEALTHCARE' 
UNION SELECT 
    *
FROM
    emp_record_table
WHERE
    DEPT = 'FINANCE';

/*====================================================
 TASK 8
 EMPLOYEE RATING WITH MAX DEPARTMENT RATING
====================================================*/

SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    ROLE,
    DEPT,
    EMP_RATING,
    MAX(EMP_RATING) OVER(PARTITION BY DEPT) AS MAX_DEPT_RATING
FROM emp_record_table;

/*====================================================
 TASK 9
 MINIMUM AND MAXIMUM SALARY BY ROLE
====================================================*/

SELECT
    ROLE,
    MIN(SALARY) AS MIN_SALARY,
    MAX(SALARY) AS MAX_SALARY
FROM emp_record_table
GROUP BY ROLE;

/*====================================================
 TASK 10
 RANK EMPLOYEES BASED ON EXPERIENCE
====================================================*/

SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    EXP,
    RANK() OVER(ORDER BY EXP DESC) AS EXPERIENCE_RANK
FROM emp_record_table;

/*====================================================
 TASK 11
 CREATE VIEW
====================================================*/

CREATE VIEW HIGH_SALARY_EMPLOYEES AS
    SELECT 
        EMP_ID, FIRST_NAME, LAST_NAME, COUNTRY, SALARY
    FROM
        emp_record_table
    WHERE
        SALARY > 6000;

SELECT * FROM HIGH_SALARY_EMPLOYEES;

/*====================================================
 TASK 12
 NESTED QUERY
====================================================*/

SELECT 
    *
FROM
    emp_record_table
WHERE
    EMP_ID IN (SELECT 
            EMP_ID
        FROM
            emp_record_table
        WHERE
            EXP > 10);

/*====================================================
 TASK 13
 STORED PROCEDURE
====================================================*/

DROP PROCEDURE IF EXISTS GET_EMPLOYEE_DETAILS;

DELIMITER $$

CREATE PROCEDURE GET_EMPLOYEE_DETAILS()

BEGIN

    SELECT *
    FROM emp_record_table
    WHERE EXP > 3;

END $$

DELIMITER ;

CALL GET_EMPLOYEE_DETAILS();

/*====================================================
 TASK 14
 STORED FUNCTION
====================================================*/

DROP FUNCTION IF EXISTS CHECK_JOB_PROFILE;

DELIMITER $$

CREATE FUNCTION CHECK_JOB_PROFILE(EXPERIENCE INT)

RETURNS VARCHAR(50)

DETERMINISTIC

BEGIN

    DECLARE JOB_PROFILE VARCHAR(50);

    IF EXPERIENCE <= 2 THEN
        SET JOB_PROFILE='JUNIOR DATA SCIENTIST';

    ELSEIF EXPERIENCE > 2 AND EXPERIENCE <= 5 THEN
        SET JOB_PROFILE='ASSOCIATE DATA SCIENTIST';
        
    ELSEIF EXPERIENCE > 5 AND EXPERIENCE <= 10 THEN
        SET JOB_PROFILE='SENIOR DATA SCIENTIST';

    ELSEIF EXPERIENCE > 10 AND EXPERIENCE <= 12 THEN
        SET JOB_PROFILE='LEAD DATA SCIENTIST';

    ELSE
        SET JOB_PROFILE='MANAGER';

    END IF;

    RETURN JOB_PROFILE;

END $$

DELIMITER ;

SELECT 
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    ROLE,
    EXP,
    CHECK_JOB_PROFILE(EXP) AS STANDARD_JOB_PROFILE
FROM
    data_science_team;

/*====================================================
 TASK 15
 CREATE INDEX
====================================================*/

EXPLAIN
SELECT *
FROM emp_record_table
WHERE FIRST_NAME='Eric';

CREATE INDEX IDX_FIRST_NAME
ON emp_record_table(FIRST_NAME);

EXPLAIN
SELECT *
FROM emp_record_table
WHERE FIRST_NAME='Eric';

/*====================================================
 TASK 16
 BONUS CALCULATION
====================================================*/

SELECT 
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    SALARY,
    EMP_RATING,
    (SALARY * 0.05 * EMP_RATING) AS BONUS
FROM
    emp_record_table;

/*====================================================
 TASK 17
 AVERAGE SALARY DISTRIBUTION
====================================================*/

SELECT 
    CONTINENT, COUNTRY, AVG(SALARY) AS AVG_SALARY
FROM
    emp_record_table
GROUP BY CONTINENT , COUNTRY
ORDER BY CONTINENT , COUNTRY;

/*====================================================
 END OF PROJECT
====================================================*/