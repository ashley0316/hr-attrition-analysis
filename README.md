# Employee Attrition Analysis

I used SQL and Excel to look at what affects employee attrition, using IBM's HR data on 1,470 employees from Kaggle.

## What I found

1. Overall, 237 of 1,470 employees left, an attrition rate of 16.12% (about 1 in 6).
2. About 1 in 3 employees who work overtime left (30.53%), compared with about 1 in 10 employees who don't (10.44%), nearly 3 times higher.
3. Newer employees are more likely to leave. Employees who worked for 1 year or less have a 34.88% attrition rate (about 1 in 3), about double the overall rate. The rate then gradually decreases with tenure, down to 8.13% for 10+ years.
4. Employees who left earned an average of 4,787 a month, compared with 6,833 for those who stayed, about 30% less.
5. Employees with low job satisfaction have a 22.84% attrition rate (about 1 in 4), while those with very high job satisfaction have the lowest rate (11.33%).

Sales has the highest attrition rate by department (20.63%), followed by Human Resources (19.05%) and Research & Development (13.84%).

## What this could mean for the company

- Overtime looks like the biggest factor that the company can control.
- The first year is when employees are most likely to leave, so new employees may need more support.

## Charts

![Attrition by overtime](charts/attrition_by_overtime.png)

![Attrition by tenure](charts/attrition_by_tenure.png)

![Attrition by job satisfaction](charts/attrition_by_job_satisfaction.png)

## Data and tools

- Data: [Kaggle – IBM HR Analytics Employee Attrition](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)
- MySQL for the analysis. All queries are in [hr_attrition_analysis.sql](hr_attrition_analysis.sql)
- Excel for the charts

## About me

I work as a financial analyst in insurance loss adjusting and forensic accounting, and I'm building my skills in SQL and data analysis.