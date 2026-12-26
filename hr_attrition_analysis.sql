-- =============================================
-- Employee Attrition Analysis
-- Data: Kaggle - IBM HR Analytics Employee Attrition (1,470 rows)
-- Tool: MySQL 8.0 (MySQL Workbench)
-- =============================================

CREATE DATABASE hr_attrition_project;
USE hr_attrition_project;

-- Allow MySQL to load the local CSV file
SET GLOBAL local_infile = 1;

-- Data import
CREATE TABLE employees (
    Age INT,
    Attrition VARCHAR(5),
    BusinessTravel VARCHAR(30),
    DailyRate INT,
    Department VARCHAR(50),
    DistanceFromHome INT,
    Education INT,
    EducationField VARCHAR(50),
    EmployeeCount INT,
    EmployeeNumber INT,
    EnvironmentSatisfaction INT,
    Gender VARCHAR(10),
    HourlyRate INT,
    JobInvolvement INT,
    JobLevel INT,
    JobRole VARCHAR(50),
    JobSatisfaction INT,
    MaritalStatus VARCHAR(20),
    MonthlyIncome INT,
    MonthlyRate INT,
    NumCompaniesWorked INT,
    Over18 VARCHAR(5),
    OverTime VARCHAR(5),
    PercentSalaryHike INT,
    PerformanceRating INT,
    RelationshipSatisfaction INT,
    StandardHours INT,
    StockOptionLevel INT,
    TotalWorkingYears INT,
    TrainingTimesLastYear INT,
    WorkLifeBalance INT,
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    YearsWithCurrManager INT
);

LOAD DATA LOCAL INFILE 'C:/Users/Ashley/Documents/analysis.sql/hr-attrition-project/hr_attrition.csv'
INTO TABLE employees
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

-- Check the import: should return 1,470 rows
SELECT COUNT(*) FROM employees;

-- =============================================
-- Q1. What is the overall attrition rate?
-- Why: This is the baseline for all later comparisons.
-- Result: 237 of 1,470 employees left (16.12%).
-- =============================================
SELECT
	COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(SUM(Attrition = 'Yes') / COUNT(*) * 100, 2) AS attrition_rate
FROM employees;

-- =============================================
-- Q2. Do employees who work overtime leave more?
-- Result: Yes. About 1 in 3 employees who work overtime left (30.53%), 
-- compared to about 1 in 10 employees who don't (10.44%), nearly 3 times higher, 
-- and well above the overall rate of 16.12%.
-- =============================================
SELECT
	Overtime,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(SUM(Attrition = 'Yes') / COUNT(*) * 100, 2) AS attrition_rate
FROM employees
GROUP BY Overtime;

-- =============================================
-- Q3. Which department has the highest attrition rate?
-- Result: Sales has the highest attrition rate (20.63%), 
-- followed by Human Resources (19.05%) and Research & Development (13.84%). 
-- Sales and HR departments are above the overall attrition rate of 16.12%, while R&D is below it.
-- =============================================
SELECT
	department,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(SUM(Attrition = 'Yes') / COUNT(*) * 100, 2) AS attrition_rate
FROM employees
GROUP BY department;

-- =============================================
-- Q4. Do employees who left earn less than those who stayed?
-- Result: Yes. Employees who left earned an average of $4,787 a month, 
-- compared with $6,833 earned by employees who stayed, about 30% less. 
-- Both groups have a similar income range of about 1,000 to 20,000, 
-- so high earners also leave, but relatively fewer than lower earners.
-- =============================================
SELECT
	Attrition,
    COUNT(*) AS total_employees,
    ROUND(AVG(MonthlyIncome), 2) AS avg_monthly_income,
    MAX(MonthlyIncome) AS max_income,
    MIN(MonthlyIncome) AS min_income
FROM employees
GROUP BY Attrition;

-- =============================================
-- Q5. Are newer employees more likely to leave?
-- Result: Yes. Newer employees are more likely to leave. 
-- Employees who worked for 1 year or less have a 34.88% attrition rate (about 1 in 3), 
-- about double the overall rate of 16.12%. The rate then gradually decreases with tenure: 
-- 2-3 years (18.43%), 4-5 years (13.07%), 6-10 years (12.28%) and 10+ years (8.13%).
-- =============================================
SELECT
	CASE
		WHEN YearsAtCompany <= 1 THEN '1. 0-1 years'
        WHEN YearsAtCompany <= 3 THEN '2. 2-3 years'
        WHEN YearsAtCompany <= 5 THEN '3. 4-5 years'
        WHEN YearsAtCompany <= 10 THEN '4. 6-10 years'
	ELSE '5. 10+ years'
    END AS tenure_group,
    COUNT(*) As total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(SUM(Attrition = 'Yes') / COUNT(*) * 100, 2) AS attrition_rate
FROM employees
GROUP BY tenure_group
ORDER BY tenure_group;

-- =============================================
-- Q6. Does job satisfaction affect attrition?
-- Result: Yes. Job satisfaction affects attrition. 
-- Employees with the lowest job satisfaction (1) have a 22.84% attrition rate (about 1 in 4), 
-- about 1.4 times the overall rate of 16.12%. 
-- Employees with very high job satisfaction (4) have the lowest rate (11.33%, about 1 in 9), 
-- while medium and high job satisfaction have similar rates of about 16%.
-- =============================================
SELECT
	CASE
		WHEN JobSatisfaction = 1 THEN '1. Low'
        WHEN JobSatisfaction = 2 THEN '2. Medium'
        WHEN JobSatisfaction = 3 THEN '3. High'
	ELSE '4. Very High'
	END AS satisfaction_level,
    COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(SUM(Attrition = 'Yes') / COUNT(*) * 100, 2) AS attrition_rate
FROM employees
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

-- =============================================
-- Q7. Does marital status affect attrition?
-- Result: Yes. Attrition rate differs by marital status.
-- Single employees have the highest attrition rate (25.53%, about 1 in 4), 
-- about 1.6 times the overall rate of 16.12%, followed by married (12.48%) and divorced (10.09%).
-- Check: are single employees younger or newer?
-- Note: Single employees are only slightly younger (age 35 vs about 38) and newer (6.4 vs about 7.3 years), so age and tenure explain only part of the gap.
-- =============================================

SELECT
	MaritalStatus,
	COUNT(*) AS total_employees,
    SUM(Attrition = 'Yes') AS employees_left,
    ROUND(SUM(Attrition = 'Yes') / COUNT(*) * 100, 2) AS attrition_rate
FROM employees
GROUP BY MaritalStatus;

SELECT
	MaritalStatus,
    ROUND(AVG(age), 2) AS av_age,
    ROUND(AVG(YearsAtCompany), 2) AS av_tenure,
    COUNT(*) AS total_employees
FROM employees
GROUP BY MaritalStatus;
