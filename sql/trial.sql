/* ===============================
   INSERT DEPARTMENTS
================================ */

INSERT INTO Dim_Department VALUES
(101, 'IT', 'John Manager'),
(102, 'HR', 'Sara Lead'),
(103, 'Finance', 'Raj Director');


/* ===============================
   INSERT LOCATION
================================ */

INSERT INTO Dim_Location VALUES
(1, 'Bhubaneswar', 'Odisha', 'India'),
(2, 'Hyderabad', 'Telangana', 'India');


/* ===============================
   INSERT DATES
================================ */

INSERT INTO Dim_Date VALUES
('2024-01-01', 2024, 1, 1),
('2024-02-01', 2024, 1, 2);


/* ===============================
   INSERT EMPLOYEES
================================ */

INSERT INTO Dim_Employee VALUES
(1, 'Deepak', 'Male', 22, 'BTech', '2023-06-01', 101, 1),
(2, 'Amit', 'Male', 28, 'MBA', '2022-03-15', 102, 2),
(3, 'Priya', 'Female', 30, 'MTech', '2021-09-10', 101, 1),
(4, 'Neha', 'Female', 27, 'BCom', '2022-01-20', 103, 2);


/* ===============================
   INSERT FACT DATA
================================ */

INSERT INTO Fact_Workforce VALUES
(1, 101, 1, '2024-01-01', 75000, 5000, 10, 4.5, 2, FALSE),
(2, 102, 2, '2024-01-01', 60000, 4000, 5, 3.8, 1, TRUE),
(3, 101, 1, '2024-02-01', 82000, 6000, 12, 4.7, 0, FALSE),
(4, 103, 2, '2024-02-01', 70000, 3000, 8, 4.0, 3, FALSE);

SELECT * FROM Fact_Workforce;

USE ROLE ANALYST_ROLE;

SELECT Employee_ID, Department_ID, Salary
FROM Fact_Workforce;

SHOW ROLES;


CREATE ROLE HR_ROLE;
CREATE ROLE ANALYST_ROLE;

SHOW ROLES LIKE 'HR_ROLE';
SHOW ROLES LIKE 'ANALYST_ROLE';

SELECT CURRENT_USER();

GRANT ROLE HR_ROLE TO USER DHEESECODER;
GRANT ROLE ANALYST_ROLE TO USER DHEESECODER;

USE ROLE HR_ROLE;

USE ROLE ANALYST_ROLE;

DESC TABLE Fact_Workforce;
SELECT Employee_ID, Salary
FROM Fact_Workforce;

USE ROLE ANALYST_ROLE;
SELECT DISTINCT Department_ID FROM Fact_Workforce;

SELECT SYSTEM$CLUSTERING_INFORMATION('FACT_WORKFORCE');

SELECT CURRENT_DATABASE(), CURRENT_SCHEMA();

USE DATABASE HR_ANALYTICS_DB;
USE SCHEMA PUBLIC;

SHOW WAREHOUSES LIKE 'HR_WH';

SELECT *
FROM Fact_Workforce
WHERE Date_ID = '2024-01-01';

INSERT INTO Fact_Workforce
SELECT
    SEQ4(),
    UNIFORM(101,103,RANDOM()),
    1,
    DATEADD(DAY, UNIFORM(0, 365, RANDOM()), '2024-01-01'),
    UNIFORM(50000, 100000, RANDOM()),
    5000,
    10,
    4.0,
    2,
    FALSE
FROM TABLE(GENERATOR(ROWCOUNT => 200000));


ALTER TABLE FACT_WORKFORCE DROP ROW ACCESS POLICY dept_policy;

SELECT *
FROM FACT_WORKFORCE
WHERE DATE_ID = '2024-03-01';

SELECT CURRENT_ACCOUNT(), CURRENT_REGION();