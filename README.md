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
- Grouping and Filtering (GROUP BY, ORDER BY)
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


__13) What is the average job satisfaction score by department?__

SELECT 
   Department,
   ROUND(AVG(Job_Satisfaction),2) AS Avg_Job_Satisfaction
FROM [HR Analytics]
GROUP BY Department
ORDER BY Avg_Job_Satisfaction DESC;

<img width="373" height="267" alt="image" src="https://github.com/user-attachments/assets/561b7085-680e-4156-9002-b7a56d245671" />

Identifies departments with happier employees. 


__14) Which top 10 employees have worked for more than 10 years?__

SELECT TOP 10
  Employee_ID,
  Employee_Name,
  Years_at_Company
FROM [HR Analytics]
WHERE Years_at_Company > 10;

<img width="507" height="367" alt="image" src="https://github.com/user-attachments/assets/2430e0de-d37b-4c3b-bde7-a1144ce15061" />

Highlights longest serving employees.


__15) Which locations have the most employees?__

SELECT 
  Work_Location,
  COUNT(*) AS Employee_Count
FROM [HR Analytics]
GROUP BY Work_Location
ORDER BY Employee_Count DESC;

<img width="395" height="247" alt="image" src="https://github.com/user-attachments/assets/610f0bb2-492a-407b-89cc-e59eea9b5c2b" />

Shows workforce distribution across locations.


__16) How many employees were hired each year?__

SELECT 
   YEAR(Joining_Date) AS Hire_Year,
       COUNT(*) AS Employees_Hired
FROM [HR Analytics]
GROUP BY YEAR(Joining_Date)
ORDER BY Hire_Year;

<img width="372" height="251" alt="image" src="https://github.com/user-attachments/assets/52e05220-6769-4b94-92f9-5617fd0813d7" />
<img width="367" height="382" alt="image" src="https://github.com/user-attachments/assets/d92b8863-6b31-44a7-beab-0e4c722983ab" />

Helps identify recruitment trends over time. 


__17) Which top 10 employees receive salaries above the company average?__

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

<img width="482" height="373" alt="image" src="https://github.com/user-attachments/assets/93201c56-830d-48cb-b1c4-98b9cce4fbff" />

Identifies employees earning above the organizational average.


__18) Rank employees by salary Top 10__

SELECT TOP 10
       Employee_Name,
       Department,
       Salary_Pounds,
       RANK() OVER(ORDER BY Salary_Pounds DESC) AS Salary_Rank
FROM [HR Analytics];

<img width="579" height="379" alt="image" src="https://github.com/user-attachments/assets/a287ad8c-62d9-494a-810f-7c75108132ad" />

Provide salary rankings across the organization. 


__19) Which department invests the most in employee training?__

SELECT 
    Department,
    SUM(Training_Hours) AS Total_Training_Hours
FROM [HR Analytics]
GROUP BY Department
ORDER BY Total_Training_Hours DESC;

<img width="395" height="281" alt="image" src="https://github.com/user-attachments/assets/f257d5c2-98a3-4dc1-a722-3b6cfb755c06" />

Identifies departments with the highest focus on employee development.


__20) What is the retention rate by department?__

SELECT
    Department,
    COUNT(CASE WHEN Employment_Status = 'Active' THEN 1 END) AS Retained_Employees,
    COUNT(*) AS Total_Employees,
    ROUND(COUNT(CASE WHEN Employment_Status = 'Active' THEN 1 END) * 100.0 / COUNT(*),2) AS Retention_Rate_Percentage
FROM [HR Analytics]
GROUP BY Department
ORDER BY Retention_Rate_Percentage DESC;

<img width="831" height="270" alt="image" src="https://github.com/user-attachments/assets/d9c5097e-c2a4-4a16-b577-f97d4c7bb517" />

Measures the percentage of employees retained within each department, helping identify areas with strong employee stability and potential retention challenges.



## 5. Key Business Insights & Recommendation

Based on the analysis, the following business insights were identified:
1.	Employee distribution is relatively balanced across departments, with HR having the highest employee count (174) and Marketing the lowest (150). The small variation between departments suggests an evenly allocated workforce structure.
2.	The organization maintains a nearly equal gender distribution, with males representing 50.3% of employees and females 49.7%, reflecting a well-balanced workforce.
3.	Average salaries are relatively consistent across departments, ranging from £77,933 in Operations to £81,906 in HR, suggesting a balanced and equitable compensation structure throughout the organization.
4.	HR recorded the highest average performance rating (3), while all other departments averaged 2, indicating generally consistent performance across the organization with HR leading overall.
5.	Employee attrition was highest in HR and Operations (17 employees each) and lowest in Sales (11 employees), highlighting potential retention challenges in certain departments while Sales demonstrated the strongest employee retention.
6.	Marketing, IT, Finance, and Operations achieved the highest average job satisfaction rating (3), while HR and Sales scored lower (2), indicating potential opportunities to improve employee satisfaction in those departments.
7.	The company has a strong core of experienced employees, with the longest-serving staff members having 16 years of tenure and many others exceeding 10 years, indicating effective long-term employee retention.
8.	Finance invested the most in employee development with 6,214 training hours, while Sales recorded the lowest at 5,493 hours. Overall, training hours are relatively balanced across departments, reflecting a company-wide commitment to workforce development.
10.	Hiring trends remained relatively stable over the years, peaking in 2013 (78 hires) and 2019 (73 hires). The company demonstrates consistent recruitment efforts, with most years recording between 50 and 70 new hires, supporting steady workforce expansion.


### Business Recommendations

1.	Investigate the causes of attrition in HR and Operations by conducting exit interviews, employee surveys, and one-on-one feedback sessions to identify common concerns.
2.	Increase training opportunities in Sales and Marketing, where total training hours are lower, to ensure employees receive adequate skill development and learning support.
3.	Establish clear career progression paths and mentorship programs to improve employee engagement and retention.
4.	Conduct employee satisfaction surveys and feedback sessions in HR and Sales to identify specific concerns affecting employee morale and engagement.
5.	Analyze the practices of top-performing departments and replicate successful strategies across the organization.
6.	Develop employee recognition and reward programs to retain top talent and encourage strong performance.


## 6. Project Conclusion

The HR Analytics project revealed valuable insights into workforce composition, employee performance, salary, gender diversity, training, retention and attrition. The analysis highlights the importance of employee development, workload management, and job satisfaction in driving organizational success. By leveraging these insights, management can make data-driven decisions to improve employee engagement, reduce turnover, and optimize overall workforce performance.
