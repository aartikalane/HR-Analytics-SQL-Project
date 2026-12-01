SELECT * FROM [HR Analytics];


-- What is the total number of employees?
SELECT
    COUNT(*) As Total_Employees
FROM [HR Analytics];
    

-- What is the gender distribution of employees?
SELECT 
   Gender,
   COUNT(*) AS Employee_Count,
   ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS Percentage
FROM [HR Analytics]
GROUP BY Gender;


--Which departments have the most employees?
SELECT 
   Department,
   COUNT(*) AS Employee_Count
FROM [HR Analytics]
GROUP BY Department
ORDER BY Employee_Count DESC;


--What is the average salary by department?
SELECT 
    Department,
    ROUND(AVG(Salary_Pounds),2) AS Average_Salary
FROM [HR Analytics]
GROUP BY Department
ORDER BY Average_Salary DESC;


--Who are the top 5 highest-paid employees?
SELECT TOP 5 Employee_Name,
       Department,
       Salary_Pounds
FROM [HR Analytics]
ORDER BY Salary_Pounds DESC;


--What is the average employee age?
SELECT 
   ROUND(AVG(Age),2) AS Average_Age
FROM [HR Analytics];


--What is the salary distribution across job roles?
SELECT 
    Job_Role,
    COUNT(*) AS Employee_Count,
    MIN(Salary_Pounds) AS Minimum_Salary,
    MAX(Salary_Pounds) AS Maximum_Salary,
    ROUND(AVG(Salary_Pounds), 2) AS Average_Salary
FROM [HR Analytics]
GROUP BY Job_Role
ORDER BY Average_Salary DESC;



--Which age groups have the most employees?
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


--What is the average performance rating by department?
SELECT 
     Department,
     ROUND(AVG(Performance_Rating),2) AS Avg_Performance
FROM [HR Analytics]
GROUP BY Department
ORDER BY Avg_Performance DESC;


--Who are the 10 employees whose performance rating is 5?
SELECT TOP 10
   Employee_Name,
   Department,
   Performance_Rating
FROM [HR Analytics]
WHERE Performance_Rating = 5;


--What is the employee attrition rate?
SELECT
  ROUND(SUM(CASE WHEN Employment_Status='Terminated' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS Attrition_Rate
FROM [HR Analytics];


--Which department has the highest attrition?
SELECT 
   Department,
   COUNT(*) AS Employees_Left
FROM [HR Analytics]
WHERE Employment_Status='Terminated'
GROUP BY Department
ORDER BY Employees_Left DESC;



--What is the average job satisfaction score by department?
SELECT 
   Department,
   ROUND(AVG(Job_Satisfaction),2) AS Avg_Job_Satisfaction
FROM [HR Analytics]
GROUP BY Department
ORDER BY Avg_Job_Satisfaction DESC;


--Which top 10 employees have worked for more than 10 years?
SELECT TOP 10
  Employee_ID,
  Employee_Name,
  Years_at_Company
FROM [HR Analytics]
WHERE Years_at_Company > 10;


--Which locations have the most employees?
SELECT 
  Work_Location,
  COUNT(*) AS Employee_Count
FROM [HR Analytics]
GROUP BY Work_Location
ORDER BY Employee_Count DESC;


--How many employees were hired each year?
SELECT 
   YEAR(Joining_Date) AS Hire_Year,
       COUNT(*) AS Employees_Hired
FROM [HR Analytics]
GROUP BY YEAR(Joining_Date)
ORDER BY Hire_Year;


--Which top 10 employees receive salaries above the company average?
SELECT TOP 10
       Employee_Name,
       Department,
       Salary_Pounds
FROM [HR Analytics]
WHERE Salary_Pounds >
(
    SELECT AVG(Salary_Pounds)
    FROM [HR Analytics]
);


--Rank employees by salary Top 10
SELECT TOP 10
       Employee_Name,
       Department,
       Salary_Pounds,
       RANK() OVER(ORDER BY Salary_Pounds DESC) AS Salary_Rank
FROM [HR Analytics];

--Which department invests the most in employee training?
SELECT 
    Department,
    SUM(Training_Hours) AS Total_Training_Hours
FROM [HR Analytics]
GROUP BY Department
ORDER BY Total_Training_Hours DESC;


--What is the retention rate by department?
SELECT
    Department,
    COUNT(CASE WHEN Employment_Status = 'Active' THEN 1 END) AS Retained_Employees,
    COUNT(*) AS Total_Employees,
    ROUND(COUNT(CASE WHEN Employment_Status = 'Active' THEN 1 END) * 100.0 / COUNT(*),2) AS Retention_Rate_Percentage
FROM [HR Analytics]
GROUP BY Department
ORDER BY Retention_Rate_Percentage DESC;