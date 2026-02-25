/* WAREHOUSE + DATABASE SETUP*/

CREATE OR REPLACE WAREHOUSE HR_WH
  WAREHOUSE_SIZE = 'MEDIUM'
  AUTO_SUSPEND = 60
  AUTO_RESUME = TRUE;

CREATE OR REPLACE DATABASE HR_ANALYTICS_DB;

USE WAREHOUSE HR_WH;
USE DATABASE HR_ANALYTICS_DB;
USE SCHEMA PUBLIC;


/* DIMENSION TABLES */

CREATE OR REPLACE TABLE Dim_Department (
    Department_ID INT PRIMARY KEY,
    Department_Name STRING,
    Manager STRING
);

CREATE OR REPLACE TABLE Dim_Location (
    Location_ID INT PRIMARY KEY,
    City STRING,
    State STRING,
    Country STRING
);

CREATE OR REPLACE TABLE Dim_Date (
    Date_ID DATE PRIMARY KEY,
    Year INT,
    Quarter INT,
    Month INT
);

CREATE OR REPLACE TABLE Dim_Employee (
    Employee_ID INT PRIMARY KEY,
    Name STRING,
    Gender STRING,
    Age INT,
    Education STRING,
    Hire_Date DATE,
    Department_ID INT,
    Location_ID INT
);


/* FACT TABLE */

CREATE OR REPLACE TABLE Fact_Workforce (
    Employee_ID INT,
    Department_ID INT,
    Location_ID INT,
    Date_ID DATE,
    Salary FLOAT,
    Bonus FLOAT,
    Overtime_Hours FLOAT,
    Performance_Score FLOAT,
    Absenteeism_Days INT,
    Attrition_Flag BOOLEAN
);


/* PERFORMANCE OPTIMIZATION */

-- Clustering improves pruning for time-based queries
ALTER TABLE Fact_Workforce
CLUSTER BY (Date_ID);

