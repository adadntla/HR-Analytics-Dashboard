
-- ============================================================
-- Employee Attrition Analysis
-- Database : hr_analytics
-- Table : HR_Employee_Attrition_SQL
--
-- This SQL script performs exploratory data analysis (EDA)
-- on the IBM HR Employee Attrition dataset.
-- ============================================================



-- ============================================================
-- STEP 1 : USE DATABASE
-- Select the HR Analytics database.
-- ============================================================

USE hr_analytics;



-- ============================================================
-- STEP 2 : PREVIEW DATA
-- Display the first 10 records.
-- Helps verify that the dataset imported correctly.
-- ============================================================

SELECT *
FROM HR_Employee_Attrition_SQL
LIMIT 10;



-- ============================================================
-- STEP 3 : VIEW TABLE STRUCTURE
-- Shows every column name and datatype.
-- ============================================================

DESCRIBE HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 4 : TOTAL NUMBER OF EMPLOYEES
-- Counts every employee in the dataset.
-- ============================================================

SELECT
COUNT(*) AS Total_Employees
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 5 : ATTRITION COUNT
-- Counts employees who left the company.
-- ============================================================

SELECT
COUNT(*) AS Attrition_Count
FROM HR_Employee_Attrition_SQL
WHERE Attrition='Yes';



-- ============================================================
-- STEP 6 : ACTIVE EMPLOYEES
-- Counts employees still working.
-- ============================================================

SELECT
COUNT(*) AS Active_Employees
FROM HR_Employee_Attrition_SQL
WHERE Attrition='No';



-- ============================================================
-- STEP 7 : ATTRITION RATE
-- Calculates employee attrition percentage.
-- Formula:
-- (Employees Left / Total Employees) * 100
-- ============================================================

SELECT
ROUND(
SUM(CASE
WHEN Attrition='Yes' THEN 1
ELSE 0
END)
*100.0/
COUNT(*),2)
AS Attrition_Rate
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 8 : EMPLOYEES BY GENDER
-- Shows employee distribution by gender.
-- ============================================================

SELECT
Gender,
COUNT(*) AS Employees
FROM HR_Employee_Attrition_SQL
GROUP BY Gender
ORDER BY Employees DESC;



-- ============================================================
-- STEP 9 : EMPLOYEES BY DEPARTMENT
-- Displays total employees in each department.
-- Useful for bar charts in Power BI.
-- ============================================================

SELECT
Department,
COUNT(*) AS Employees
FROM HR_Employee_Attrition_SQL
GROUP BY Department
ORDER BY Employees DESC;



-- ============================================================
-- STEP 10 : EMPLOYEES BY JOB ROLE
-- Displays employee count for every job role.
-- ============================================================

SELECT
JobRole,
COUNT(*) AS Employees
FROM HR_Employee_Attrition_SQL
GROUP BY JobRole
ORDER BY Employees DESC;



-- ============================================================
-- STEP 11 : EMPLOYEES BY EDUCATION FIELD
-- Shows employee distribution based on education.
-- ============================================================

SELECT
EducationField,
COUNT(*) AS Employees
FROM HR_Employee_Attrition_SQL
GROUP BY EducationField
ORDER BY Employees DESC;



-- ============================================================
-- STEP 12 : EMPLOYEES BY BUSINESS TRAVEL
-- Shows employee travel frequency.
-- ============================================================

SELECT
BusinessTravel,
COUNT(*) AS Employees
FROM HR_Employee_Attrition_SQL
GROUP BY BusinessTravel
ORDER BY Employees DESC;

-- ============================================================
-- STEP 13 : EMPLOYEES BY MARITAL STATUS
-- Shows employee count based on marital status.
-- ============================================================

SELECT
MaritalStatus,
COUNT(*) AS Employees
FROM HR_Employee_Attrition_SQL
GROUP BY MaritalStatus
ORDER BY Employees DESC;



-- ============================================================
-- STEP 14 : EMPLOYEES BY OVERTIME
-- Shows how many employees work overtime.
-- ============================================================

SELECT
OverTime,
COUNT(*) AS Employees
FROM HR_Employee_Attrition_SQL
GROUP BY OverTime
ORDER BY Employees DESC;



-- ============================================================
-- STEP 15 : AVERAGE AGE
-- Calculates the average age of employees.
-- ============================================================

SELECT
ROUND(AVG(Age),2) AS Average_Age
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 16 : YOUNGEST EMPLOYEE
-- Finds the minimum employee age.
-- ============================================================

SELECT
MIN(Age) AS Youngest_Employee
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 17 : OLDEST EMPLOYEE
-- Finds the maximum employee age.
-- ============================================================

SELECT
MAX(Age) AS Oldest_Employee
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 18 : AVERAGE MONTHLY INCOME
-- Calculates average monthly salary.
-- ============================================================

SELECT
ROUND(AVG(MonthlyIncome),2) AS Average_Monthly_Income
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 19 : HIGHEST MONTHLY INCOME
-- Finds the highest monthly salary.
-- ============================================================

SELECT
MAX(MonthlyIncome) AS Highest_Monthly_Income
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 20 : LOWEST MONTHLY INCOME
-- Finds the lowest monthly salary.
-- ============================================================

SELECT
MIN(MonthlyIncome) AS Lowest_Monthly_Income
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 21 : AVERAGE YEARS AT COMPANY
-- Calculates average employee tenure.
-- ============================================================

SELECT
ROUND(AVG(YearsAtCompany),2) AS Average_Years_At_Company
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 22 : ATTRITION BY GENDER
-- Shows attrition count for each gender.
-- ============================================================

SELECT
Gender,
COUNT(*) AS Attrition
FROM HR_Employee_Attrition_SQL
WHERE Attrition='Yes'
GROUP BY Gender
ORDER BY Attrition DESC;



-- ============================================================
-- STEP 23 : ATTRITION BY DEPARTMENT
-- Shows attrition count department-wise.
-- ============================================================

SELECT
Department,
COUNT(*) AS Attrition
FROM HR_Employee_Attrition_SQL
WHERE Attrition='Yes'
GROUP BY Department
ORDER BY Attrition DESC;



-- ============================================================
-- STEP 24 : ATTRITION BY JOB ROLE
-- Shows attrition count for every job role.
-- ============================================================

SELECT
JobRole,
COUNT(*) AS Attrition
FROM HR_Employee_Attrition_SQL
WHERE Attrition='Yes'
GROUP BY JobRole
ORDER BY Attrition DESC;

-- ============================================================
-- STEP 25 : ATTRITION BY OVERTIME
-- Shows attrition based on overtime.
-- Employees working overtime often have a higher attrition rate.
-- ============================================================

SELECT
OverTime,
COUNT(*) AS Attrition
FROM HR_Employee_Attrition_SQL
WHERE Attrition='Yes'
GROUP BY OverTime
ORDER BY Attrition DESC;



-- ============================================================
-- STEP 26 : ATTRITION BY MARITAL STATUS
-- Shows attrition based on marital status.
-- ============================================================

SELECT
MaritalStatus,
COUNT(*) AS Attrition
FROM HR_Employee_Attrition_SQL
WHERE Attrition='Yes'
GROUP BY MaritalStatus
ORDER BY Attrition DESC;



-- ============================================================
-- STEP 27 : AVERAGE JOB SATISFACTION
-- Calculates the average Job Satisfaction score.
-- ============================================================

SELECT
ROUND(AVG(JobSatisfaction),2)
AS Average_Job_Satisfaction
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 28 : AVERAGE ENVIRONMENT SATISFACTION
-- Calculates the average Environment Satisfaction score.
-- ============================================================

SELECT
ROUND(AVG(EnvironmentSatisfaction),2)
AS Average_Environment_Satisfaction
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 29 : TOP 10 HIGHEST PAID EMPLOYEES
-- Displays employees with the highest Monthly Income.
-- ============================================================

SELECT
EmployeeNumber,
JobRole,
Department,
MonthlyIncome
FROM HR_Employee_Attrition_SQL
ORDER BY MonthlyIncome DESC
LIMIT 10;



-- ============================================================
-- STEP 30 : DEPARTMENT-WISE AVERAGE SALARY
-- Calculates average Monthly Income by department.
-- ============================================================

SELECT
Department,
ROUND(AVG(MonthlyIncome),2)
AS Average_Salary
FROM HR_Employee_Attrition_SQL
GROUP BY Department
ORDER BY Average_Salary DESC;



-- ============================================================
-- STEP 31 : JOB ROLE-WISE AVERAGE SALARY
-- Calculates average Monthly Income by Job Role.
-- ============================================================

SELECT
JobRole,
ROUND(AVG(MonthlyIncome),2)
AS Average_Salary
FROM HR_Employee_Attrition_SQL
GROUP BY JobRole
ORDER BY Average_Salary DESC;



-- ============================================================
-- STEP 32 : AVERAGE DISTANCE FROM HOME
-- Calculates the average commuting distance.
-- ============================================================

SELECT
ROUND(AVG(DistanceFromHome),2)
AS Average_Distance_From_Home
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 33 : AVERAGE YEARS SINCE LAST PROMOTION
-- ============================================================

SELECT
ROUND(AVG(YearsSinceLastPromotion),2)
AS Average_Years_Since_Last_Promotion
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 34 : AVERAGE YEARS WITH CURRENT MANAGER
-- ============================================================

SELECT
ROUND(AVG(YearsWithCurrManager),2)
AS Average_Years_With_Current_Manager
FROM HR_Employee_Attrition_SQL;



-- ============================================================
-- STEP 35 : EMPLOYEES BY EDUCATION LEVEL
-- Displays employee count for each education level.
-- ============================================================

SELECT
Education,
COUNT(*) AS Employees
FROM HR_Employee_Attrition_SQL
GROUP BY Education
ORDER BY Education;



-- ============================================================
-- STEP 36 : ATTRITION BY EDUCATION FIELD
-- Shows attrition count for each education field.
-- ============================================================

SELECT
EducationField,
COUNT(*) AS Attrition
FROM HR_Employee_Attrition_SQL
WHERE Attrition='Yes'
GROUP BY EducationField
ORDER BY Attrition DESC;



-- ============================================================
-- STEP 37 : FINAL DATA CHECK
-- Displays the complete dataset.
-- ============================================================

SELECT *
FROM HR_Employee_Attrition_SQL;