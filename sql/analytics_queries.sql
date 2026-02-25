/* 1. Average Salary by Department (CTE) */

WITH dept_salary AS (
    SELECT Department_ID,
           AVG(Salary) AS Avg_Salary
    FROM Fact_Workforce
    GROUP BY Department_ID
)
SELECT *
FROM dept_salary
ORDER BY Avg_Salary DESC;


/* 2. Salary Ranking Within Department (Window Function) */

SELECT Employee_ID,
       Department_ID,
       Salary,
       RANK() OVER (
           PARTITION BY Department_ID
           ORDER BY Salary DESC
       ) AS Salary_Rank
FROM Fact_Workforce;


/* 3. Attrition Rate by Department */

SELECT Department_ID,
       COUNT(*) AS Total_Employees,
       SUM(CASE WHEN Attrition_Flag = TRUE THEN 1 ELSE 0 END) AS Attritions,
       ROUND(
           (SUM(CASE WHEN Attrition_Flag = TRUE THEN 1 ELSE 0 END) * 100.0)
           / COUNT(*), 2
       ) AS Attrition_Rate_Percent
FROM Fact_Workforce
GROUP BY Department_ID;


/* 4. Monthly Salary Trend */

SELECT d.Year,
       d.Month,
       AVG(f.Salary) AS Avg_Monthly_Salary
FROM Fact_Workforce f
JOIN Dim_Date d
  ON f.Date_ID = d.Date_ID
GROUP BY d.Year, d.Month
ORDER BY d.Year, d.Month;


/* =====================================================
   5. Performance vs Salary
===================================================== */

SELECT Department_ID,
       AVG(Performance_Score) AS Avg_Performance,
       AVG(Salary) AS Avg_Salary
FROM Fact_Workforce
GROUP BY Department_ID;


/* 6. Top 5 High Performers Company-wide */

SELECT Employee_ID,
       Performance_Score,
       Salary
FROM Fact_Workforce
ORDER BY Performance_Score DESC
LIMIT 5;