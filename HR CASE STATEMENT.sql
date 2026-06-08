SELECT first_name,     name, salary,
CASE
    WHEN salary > 15000 THEN 'High Salary'
    WHEN salary BETWEEN 8000 AND 15000 THEN 'Medium Salary'
    ELSE 'Low Salary'
END AS salary_category
FROM employees;
SELECT first_name, last_name, salary,
CASE
    WHEN salary > 20000 THEN 'A'
    WHEN salary BETWEEN 15000 AND 20000 THEN 'B'
    WHEN salary BETWEEN 10000 AND 14999 THEN 'C'
    ELSE 'D'
END AS grade
FROM employees;
SELECT first_name, last_name, salary,
CASE
    WHEN salary < 10000 THEN 'Eligible for Bonus'
    ELSE 'Not Eligible'
END AS bonus_status
FROM employees;

SELECT first_name, last_name,
CASE
    WHEN commission_pct IS NULL THEN 'No Commission'
    ELSE 'Receives Commission'
END AS commission_status
FROM employees;
SELECT e.employee_id,
       e.first_name,
       e.last_name,
CASE
    WHEN EXISTS (
        SELECT 1
        FROM employees x
        WHERE x.manager_id = e.employee_id
    ) THEN 'Manager'
    ELSE 'Non-Manager'
END AS manager_status
FROM employees e;
SELECT first_name, last_name, hire_date,
CASE
    WHEN TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) > 10
         THEN 'Senior Employee'
    WHEN TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) BETWEEN 5 AND 10
         THEN 'Mid-Level'
    ELSE 'Junior Employee'
END AS experience_level
FROM employees;
SELECT first_name, last_name, salary,
CASE
    WHEN salary < 5000 THEN salary * 1.20
    WHEN salary BETWEEN 5000 AND 10000 THEN salary * 1.10
    ELSE salary * 1.05
END AS revised_salary
FROM employees;
SELECT department_id,
CASE
    WHEN COUNT(*) > 20 THEN 'Large Department'
    WHEN COUNT(*) BETWEEN 10 AND 20 THEN 'Medium Department'
    ELSE 'Small Department'
END AS dept_size
FROM employees
GROUP BY department_id;
SELECT job_id,
CASE
    WHEN job_id LIKE '%VP%' THEN 'Executive'
    WHEN job_id LIKE '%MAN%' THEN 'Manager'
    ELSE 'Staff'
END AS job_level
FROM jobs;
SELECT first_name, last_name,
CASE
    WHEN email IS NULL OR email = ''
         THEN 'Missing Email'
    ELSE 'Valid Email'
END AS email_status
FROM employees;
SELECT first_name, last_name,
CASE
    WHEN salary*12 > 180000 THEN 'Premium Earner'
    WHEN salary*12 BETWEEN 100000 AND 180000 THEN 'Average Earner'
    ELSE 'Basic Earner'
END AS annual_category
FROM employees;
SELECT first_name, last_name, hire_date,
CASE
    WHEN YEAR(hire_date) < 2000 THEN 'Before 2000'
    WHEN YEAR(hire_date) BETWEEN 2000 AND 2010 THEN '2000-2010'
    ELSE 'After 2010'
END AS hiring_period
FROM employees;
SELECT department_id,
CASE
    WHEN AVG(salary) > 15000 THEN 'High Paying Department'
    WHEN AVG(salary) BETWEEN 8000 AND 15000 THEN 'Medium Paying Department'
    ELSE 'Low Paying Department'
END AS salary_range
FROM employees
GROUP BY department_id;
SELECT city,
CASE
    WHEN city IN ('Mumbai','Delhi','Bangalore','Chennai')
         THEN 'Metro City'
    WHEN city IN ('Pune','Hyderabad','Kolkata')
         THEN 'Urban City'
    ELSE 'Other City'
END AS city_type
FROM locations;
SELECT e.first_name,
       e.last_name,
CASE
    WHEN e.salary >
         (SELECT AVG(salary)
          FROM employees
          WHERE department_id = e.department_id)
    THEN 'Top Performer'
    ELSE 'Regular Performer'
END AS ranking
FROM employees e;
SELECT e.first_name,
       e.last_name,
CASE
    WHEN EXISTS (
         SELECT 1
         FROM job_history j
         WHERE j.employee_id = e.employee_id
    )
    THEN 'Changed Job'
    ELSE 'Never Changed Job'
END AS history_status
FROM employees e;
SELECT country_name,
CASE
    WHEN country_name IN ('India','China','Japan')
         THEN 'Asia'
    WHEN country_name IN ('Germany','France','Italy')
         THEN 'Europe'
    WHEN country_name IN ('United States','Canada','Mexico')
         THEN 'Americas'
    ELSE 'Others'
END AS continent
FROM countries;
SELECT department_id,
CASE
    WHEN SUM(salary) > 200000
         THEN 'Over Budget'
    ELSE 'Within Budget'
END AS budget_status
FROM employees
GROUP BY department_id;
SELECT e.first_name,
       e.last_name,
CASE
    WHEN TIMESTAMPDIFF(YEAR,e.hire_date,CURDATE()) > 5
     AND e.salary <
         (SELECT AVG(salary)
          FROM employees
          WHERE department_id=e.department_id)
    THEN 'Yes'
    ELSE 'No'
END AS promotion_recommended
FROM employees e;
SELECT first_name, last_name, salary,
CASE
    WHEN salary > 15000 THEN '30% Tax'
    WHEN salary BETWEEN 8000 AND 15000 THEN '20% Tax'
    ELSE '10% Tax'
END AS tax_slab
FROM employees;
SELECT first_name, last_name,
CASE
    WHEN TIMESTAMPDIFF(YEAR,dob,CURDATE()) < 25 THEN 'Young'
    WHEN TIMESTAMPDIFF(YEAR,dob,CURDATE()) BETWEEN 25 AND 50
         THEN 'Adult'
    ELSE 'Senior'
END AS age_group
FROM employees;
SELECT e.first_name,
       e.last_name,
CASE
    WHEN e.salary > m.salary
         THEN 'Earns More Than Manager'
    ELSE 'Earns Less Than Manager'
END AS comparison
FROM employees e
JOIN employees m
ON e.manager_id = m.employee_id;
SELECT department_id,
CASE
    WHEN COUNT(*) > 20 THEN 'Crowded'
    WHEN COUNT(*) BETWEEN 10 AND 20 THEN 'Normal'
    ELSE 'Understaffed'
END AS dept_status
FROM employees
GROUP BY department_id;
SELECT e.first_name,
       e.last_name,
CASE
    WHEN e.salary > j.max_salary THEN 'Above Range'
    WHEN e.salary < j.min_salary THEN 'Below Range'
    ELSE 'Within Range'
END AS salary_status
FROM employees e
JOIN jobs j
ON e.job_id = j.job_id;
SELECT first_name,
       last_name,
CASE
    WHEN MONTH(hire_date) = MONTH(CURDATE())
         THEN 'Anniversary This Month'
    ELSE 'No Anniversary'
END AS anniversary_status
FROM employees;
SELECT first_name,
       last_name,
CASE
    WHEN TIMESTAMPDIFF(YEAR,hire_date,CURDATE()) > 15
         THEN 'Gold Award'
    WHEN TIMESTAMPDIFF(YEAR,hire_date,CURDATE()) BETWEEN 10 AND 15
         THEN 'Silver Award'
    WHEN TIMESTAMPDIFF(YEAR,hire_date,CURDATE()) BETWEEN 5 AND 9
         THEN 'Bronze Award'
    ELSE 'New Employee'
END AS award
FROM employees;
SELECT e.first_name,
       e.last_name,
CASE
    WHEN e.salary =
         (SELECT MAX(salary)
          FROM employees
          WHERE department_id = e.department_id)
    THEN 'Highest Paid in Department'
    ELSE 'Not Highest Paid'
END AS status
FROM employees e;
SELECT region_name,
CASE
    WHEN region_name IN ('Europe','Americas')
         THEN 'Developed Region'
    ELSE 'Developing Region'
END AS region_type
FROM regions;
SELECT e.first_name,
       e.last_name,
CASE
    WHEN e.employee_id IN (
         SELECT manager_id
         FROM departments
         WHERE manager_id IS NOT NULL
    )
    THEN 'Department Head'
    ELSE 'Employee'
END AS role_status
FROM employees e;
SELECT e.first_name,
       e.last_name,
CASE
    WHEN e.salary <
         (SELECT AVG(salary)
          FROM employees
          WHERE department_id=e.department_id)
         AND TIMESTAMPDIFF(YEAR,e.hire_date,CURDATE()) > 5
    THEN 'High Risk'

    WHEN e.salary <
         (SELECT AVG(salary)
          FROM employees
          WHERE department_id=e.department_id)
    THEN 'Medium Risk'

    ELSE 'Low Risk'
END AS retention_risk
FROM employees e;