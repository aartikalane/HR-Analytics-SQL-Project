# HR Analytics: Employee Performance, Retention, and Workforce Analysis Using SQL

This project analyzes employee data to uncover insights about workforce demographics, employee performance, attrition, salary distribution, recruitment trends, and employee retention. SQL is used to clean, transform, and analyze HR data, helping management make data-driven decisions regarding workforce planning and employee engagement.


## 1. Project Objectives

To analyze HR analytics dataset and uncover key insights that can help drive strategic decisions such as:

- Analyze employee demographics. 
- Identify factors affecting employee attrition.
- Examine salary distribution across departments.
- Evaluate employee performance trends.
- Monitor hiring and termination patterns.
- Measure workforce diversity.
- Identify high-performing employees and departments.


## 2. Dataset Overview

The HR dataset contains employee demographic, employment, performance, compensation, training, and satisfaction information, enabling analysis of workforce trends, retention, productivity, and employee engagement. It is designed to help analysts explore and uncover insights that support better business decision-making.


## 3. Skills Demonstrated

- SQL Queries
- Data Aggregation (SUM, AVG, COUNT) 
- Grouping and Filtering (GROUP BY, HAVING)
- Sorting and Ranking 
- Subqueries and CTEs
- Window Functions


## 4. Execution

Using SQL, this dataset can answer questions such as:

__1) What is the total number of employees?__

SELECT
    COUNT(*) As Total_Employees
FROM [HR Analytics];

<img width="364" height="142" alt="image" src="https://github.com/user-attachments/assets/d9b9bfcb-78c5-4a5f-a808-08d6e383343f" />

Returns the total workforce size of the organization.     


__2) What is the gender distribution of employees?__

SELECT 
   Gender,
   COUNT(*) AS Employee_Count,
   ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS Percentage
FROM [HR Analytics]
GROUP BY Gender;

<img width="509" height="167" alt="image" src="https://github.com/user-attachments/assets/946d711e-3526-49fe-aad5-e878bea6d4fd" />

Shows workforce diversity and the percentage of male and female employees.


__3) Which departments have the most employees?__

SELECT 
   Department,
   COUNT(*) AS Employee_Count
FROM [HR Analytics]
GROUP BY Department
ORDER BY Employee_Count DESC;

<img width="388" height="260" alt="image" src="https://github.com/user-attachments/assets/d9015793-0322-4f90-9c15-c72f926d2667" />

Identifies department with largest workforce.


__4) What is the average salary by department?__

SELECT 
    Department,
    ROUND(AVG(Salary_Pounds),2) AS Average_Salary
FROM [HR Analytics]
GROUP BY Department
ORDER BY Average_Salary DESC;

<img width="381" height="279" alt="image" src="https://github.com/user-attachments/assets/c6416666-604d-4d8d-9ffe-f098120ed9aa" />

Highlights departments with higher compensation levels.


__5) Who are the top 5 highest-paid employees?__

SELECT TOP 5 Employee_Name,
       Department,
       Salary_Pounds
FROM [HR Analytics]
ORDER BY Salary_Pounds DESC;

<img width="494" height="239" alt="image" src="https://github.com/user-attachments/assets/a3152155-b191-4c3f-8663-acb9a81ed15b" />

Identifies high earning employees across department.


__6) What is the average employee age?__

SELECT 
   ROUND(AVG(Age),2) AS Average_Age
FROM [HR Analytics];

<img width="356" height="148" alt="image" src="https://github.com/user-attachments/assets/51245e0d-1ae6-406f-9f75-4f91b51da5f6" />

Measures the overall age profile of the workforce.


__7) What is the salary distribution across job roles?__

SELECT 
    Job_Role,
    COUNT(*) AS Employee_Count,
    MIN(Salary_Pounds) AS Minimum_Salary,
    MAX(Salary_Pounds) AS Maximum_Salary,
    ROUND(AVG(Salary_Pounds), 2) AS Average_Salary
FROM [HR Analytics]
GROUP BY Job_Role
ORDER BY Average_Salary DESC;

<img width="851" height="303" alt="image" src="https://github.com/user-attachments/assets/582cce7e-d55e-498f-9e57-a51296a40855" />
<img width="884" height="382" alt="image" src="https://github.com/user-attachments/assets/30487887-4aca-4d3f-8c6e-abdd4ddb04d0" />

Displays how employee salaries vary across different job roles, helping identify compensation patterns and pay disparities within the organization.


__8) Which age groups have the most employees?__

SELECT
CASE
    WHEN Age < 30 THEN 'Under 30'
    WHEN Age BETWEEN 30 AND 40 THEN '30-40'
    WHEN Age BETWEEN 41 AND 50 THEN '41-50'
    ELSE '50+'
END AS Age_Group,
COUNT(*) AS Employee_Count
FROM [HR Analytics]
GROUP BY
CASE
    WHEN Age < 30 THEN 'Under 30'
    WHEN Age BETWEEN 30 AND 40 THEN '30-40'
    WHEN Age BETWEEN 41 AND 50 THEN '41-50'
    ELSE '50+'
END
ORDER BY Employee_Count DESC;

<img width="400" height="217" alt="image" src="https://github.com/user-attachments/assets/3628c3bb-e1b7-41f1-a0d9-e55a179ceca2" />

Reveals workforce age distribution.


__9) What is the average performance rating by department?__

SELECT 
     Department,
     ROUND(AVG(Performance_Rating),2) AS Avg_Performance
FROM [HR Analytics]
GROUP BY Department
ORDER BY Avg_Performance DESC;

<img width="351" height="266" alt="image" src="https://github.com/user-attachments/assets/90931b71-ca5c-43cb-9847-2aca966c481c" />

Shows which department performs best.


__10) Who are the 10 employees whose performance rating is 5?__

SELECT TOP 10
   Employee_Name,
   Department,
   Performance_Rating
FROM [HR Analytics]
WHERE Performance_Rating = 5;

<img width="501" height="364" alt="image" src="https://github.com/user-attachments/assets/002cafd1-b719-403c-8552-777b4b3171eb" />

Identifies employees who consistently achieve excellent performance. 


__11) What is the employee attrition rate?__

SELECT
  ROUND(SUM(CASE WHEN Employment_Status='Terminated' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS Attrition_Rate
FROM [HR Analytics];

<img width="384" height="151" alt="image" src="https://github.com/user-attachments/assets/ff215659-ac6d-408f-b3c2-f37baa0158bb" />

Measures the percentage of employees who left the company.


__12) Which department has the highest attrition?__

SELECT 
   Department,
   COUNT(*) AS Employees_Left
FROM [HR Analytics]
WHERE Employment_Status='Terminated'
GROUP BY Department
ORDER BY Employees_Left DESC;

<img width="376" height="270" alt="image" src="https://github.com/user-attachments/assets/27793c0a-303e-4ee4-8006-a3920653cc6d" />

Identifies departments with the greatest employee turnover.


__13) Does overtime increase attrition?__

SELECT 
   Overtime,
   COUNT(*) AS Employees_Left
FROM [HR Analytics]
WHERE Employment_Status='Terminated'
GROUP BY Overtime;

<img width="382" height="169" alt="image" src="https://github.com/user-attachments/assets/227c5938-33fb-40c0-bcd5-5907b65fb4f0" />

Helps determine whether overtime contributes to employee turnover.
