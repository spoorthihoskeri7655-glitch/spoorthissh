SELECT *
FROM employees
WHERE salary BETWEEN 5000 AND 10000;
SELECT *
FROM employees
WHERE department_id = 90;
SELECT *
FROM employees
WHERE hire_date BETWEEN '2005-01-01' AND '2007-12-31';
SELECT *
FROM employees
WHERE commission_pct BETWEEN 0.10 AND 0.30;
SELECT *
FROM employees
WHERE last_name LIKE '%n';
SELECT *
FROM employees
WHERE email LIKE '%A%';
SELECT *
FROM jobs
SELECT department_id, COUNT(*) AS employee_count
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 5;
SELECT job_id, MAX(salary) AS max_salary
FROM employees
GROUP BY job_id;
SELECT department_id, SUM(salary) AS total_salary
FROM employees
GROUP BY department_id;
SELECT department_id, AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 10000;
SELECT job_id, COUNT(*) AS employee_count
FROM employees
GROUP BY job_id
HAVING COUNT(*) > 3;
SELECT *
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);
SELECT *
FROM employees e
WHERE EXISTS (
    SELECT 1
    FROM departments d
    WHERE d.department_id = e.department_id
);
SELECT *
FROM jobs j
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.job_id = j.job_id
);
SELECT *
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);SELECT *
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);SELECT *
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);SELECT *
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);SELECT *
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.department_id
);
SELECT *
FROM jobs j
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.job_id = j.job_id
);
SELECT *
FROM jobs j
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.job_id = j.job_id
);
SELECT *
FROM employees
WHERE salary > ANY (
    SELECT salary
    FROM employees
    WHERE department_id = 60
);
SELECT *
FROM employees
WHERE salary < ALL (
    SELECT salary
    FROM employees
    WHERE department_id = 90
);
SELECT *
FROM employees
WHERE salary > ANY (
    SELECT salary
    FROM employees
    WHERE job_id = 'IT_PROG'
);
SELECT *
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE job_id = 'SA_REP'
);
SELECT *
FROM employees
WHERE salary = ANY (
    SELECT salary
    FROM employees
    WHERE employee_id IN (
        SELECT DISTINCT manager_id
        FROM employees
        WHERE manager_id IS NOT NULL
    )
);
SELECT *
FROM employees e
WHERE salary >
(
    SELECT AVG(salary)
    FROM employees
    WHERE department_id = e.department_id
);
SELECT department_id,
       COUNT(*) AS employee_count
FROM employees
GROUP BY department_id
HAVING AVG(salary) BETWEEN 5000 AND 15000;
SELECT *
FROM employees e
WHERE salary =
(
    SELECT MAX(salary)
    FROM employees
    WHERE department_id = e.department_id
);
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary <
(
    SELECT MAX(salary)
    FROM employees
);
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 5;
SELECT first_name,
       COUNT(*) AS occurrences
FROM employees
GROUP BY first_name
HAVING COUNT(*) > 1;
SELECT YEAR(hire_date) AS hire_year,
       COUNT(*) AS employee_count
FROM employees
GROUP BY YEAR(hire_date)
HAVING COUNT(*) > 1;
SELECT manager_id,
       COUNT(*) AS employee_count
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY manager_id
HAVING COUNT(*) > 3;
SELECT location_id,
       COUNT(*) AS department_count
FROM departments
GROUP BY location_id;
SELECT department_id,
       SUM(salary) AS total_salary
FROM employees
GROUP BY department_id
HAVING SUM(salary) =
(
    SELECT MAX(total_salary)
    FROM (
        SELECT SUM(salary) AS total_salary
        FROM employees
        GROUP BY department_id
    ) t
);
SELECT *
FROM employees e
WHERE NOT EXISTS (
    SELECT 1
    FROM job_history j
    WHERE j.employee_id = e.employee_id
);
SELECT CONCAT(e.first_name,' ',e.last_name) AS employee_name,
       CONCAT(m.first_name,' ',m.last_name) AS manager_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;
SELECT c.country_name,
       COUNT(e.employee_id) AS employee_count
FROM countries c
JOIN locations l
ON c.country_id = l.country_id
JOIN departments d
ON l.location_id = d.location_id
JOIN employees e
ON d.department_id = e.department_id
GROUP BY c.country_name;
