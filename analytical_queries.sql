
-- Database: Company Employee Analysis

USE company_demo;

-- QUERY 1: Department-wise Analysis
SELECT 
    department,
    COUNT(*) as total_employees,
    ROUND(AVG(salary), 2) as average_salary,
    ROUND(MAX(salary), 2) as highest_salary,
    ROUND(MIN(salary), 2) as lowest_salary,
    ROUND(SUM(salary), 2) as total_budget
FROM employees
GROUP BY department
ORDER BY average_salary DESC;

-- QUERY 2: Employee Salary Summary
SELECT 
    name,
    department,
    salary,
    CASE 
        WHEN salary >= 80000 THEN 'High'
        WHEN salary >= 65000 THEN 'Medium'
        ELSE 'Low'
    END as salary_band,
    ROUND((salary / (SELECT AVG(salary) FROM employees) - 1) * 100, 2) as percent_above_avg
FROM employees
ORDER BY salary DESC;


-- QUERY 3: High Salary Employees 
SELECT 
    name,
    department,
    salary,
    hire_date,
    DATEDIFF(CURDATE(), hire_date) as days_employed,
    ROUND((salary / (SELECT AVG(salary) FROM employees) - 1) * 100, 2) as percent_above_avg
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary DESC;

-- QUERY 4: Employee Hire Timeline
SELECT 
    name,
    department,
    salary,
    hire_date,
    YEAR(hire_date) as hire_year,
    MONTHNAME(hire_date) as hire_month,
    CASE 
        WHEN hire_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR) THEN 'Recent (0-1 year)'
        WHEN hire_date >= DATE_SUB(CURDATE(), INTERVAL 3 YEAR) THEN 'Mid (1-3 years)'
        ELSE 'Long-term (3+ years)'
    END as employment_period
FROM employees
ORDER BY hire_date DESC;

-- QUERY 5: City-wise Employee Distribution
SELECT 
    city,
    COUNT(*) as employee_count,
    ROUND(AVG(salary), 2) as average_salary
FROM employees
GROUP BY city
ORDER BY employee_count DESC;


