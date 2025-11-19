CREATE DATABASE CompanyDB;
USE CompanyDB;
# --- To read data----
select * from hrdata;

#----TO COUNT THE NUMBER OF EMPLOYEES IN EACH DEPARTMENT ---------
SELECT department, COUNT(*) AS employee_count
FROM hrdata
GROUP BY department;

#----Calculate the average age for each department ---
SELECT department, AVG(age) AS average_age
FROM hrdata
GROUP BY department;

#---- Identify the most common job roles in each department ---
SELECT department, job_role, COUNT(*) AS role_count
FROM hrdata
GROUP BY department, job_role
ORDER BY department, role_count DESC;

#----Calculate the average job satisfaction for each education level ---
SELECT education, AVG(job_satisfaction) AS average_satisfaction
FROM hrdata
GROUP BY education;

#----.Determine the average age for employees with different levels of job satisfaction ---
SELECT job_satisfaction, AVG(age) AS average_age
FROM hrdata
GROUP BY job_satisfaction;

#-----Calculate the attrition rate for each age band --
SELECT age_band, SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100 AS attrition_rate
FROM hrdata
GROUP BY age_band;

#---- Identify the departments with the highest and lowest average job satisfaction ---
SELECT department, AVG(job_satisfaction) AS average_satisfaction
FROM hrdata
GROUP BY department
ORDER BY average_satisfaction DESC, department
LIMIT 1;

#---- Find the age band with the highest attrition rate among employees with a specific education level---
SELECT education, age_band, SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100 AS attrition_rate
FROM hrdata
GROUP BY education, age_band
ORDER BY attrition_rate DESC
LIMIT 1;

#---Find the education level with the highest average job satisfaction among employees who travel frequently ---
SELECT education, AVG(job_satisfaction) AS average_satisfaction
FROM hrdata
WHERE business_travel = 'Travel_Frequently'
GROUP BY education
ORDER BY average_satisfaction DESC
LIMIT 3;


#----Identify the age band with the highest average job satisfaction among married employees ----
SELECT 
    age_band, 
    AVG(job_satisfaction) AS average_satisfaction
FROM hrdata
WHERE marital_status = 'Married'
GROUP BY age_band
ORDER BY average_satisfaction DESC
LIMIT 1;

#----Find the gender distribution of employees with job satisfaction of 4 (highest rating).---
SELECT 
    gender,
    COUNT(*) AS count_employees
FROM hrdata
WHERE job_satisfaction = 4
GROUP BY gender
ORDER BY count_employees DESC;

#---Which gender has the highest job satisfaction on average----
SELECT 
    gender,
    AVG(job_satisfaction) AS avg_satisfaction
FROM hrdata
GROUP BY gender
ORDER BY avg_satisfaction DESC;

#---Compare attrition between technical (R&D) vs non-technical departments.----
SELECT 
    department,
    ROUND(SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
FROM hrdata
WHERE department IN ('R&D', 'Sales', 'HR')
GROUP BY department;

#---Compare attrition between employees below 30 and above 40.
SELECT 
    CASE 
        WHEN age < 30 THEN 'Below 30'
        WHEN age > 40 THEN 'Above 40'
        ELSE '30-40'
    END AS age_group,
    ROUND(SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
FROM hrdata
GROUP BY age_group
ORDER BY attrition_rate DESC;

#--What is the average age of employees who left vs stayed---
SELECT 
    attrition,
    AVG(age) AS avg_age
FROM hrdata
GROUP BY attrition;

#----Which job role has the highest average job satisfaction among current employees---

SELECT 
    job_role,
    AVG(job_satisfaction) AS avg_satisfaction
FROM hrdata
WHERE attrition = 'No'
GROUP BY job_role
ORDER BY avg_satisfaction DESC
LIMIT 1;








