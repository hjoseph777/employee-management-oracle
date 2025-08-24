-- To run this file directly from anywhere, use:
@c:/Users/Owner/employee-management-oracle/queries/reports.sql
-- Salary Analysis Report
SELECT 
    d.dept_name,
    COUNT(e.emp_id) AS employee_count,
    AVG(e.salary) AS avg_salary,
    MIN(e.salary) AS min_salary,
    MAX(e.salary) AS max_salary
FROM DEPARTMENTS d
LEFT JOIN EMPLOYEES e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Employee Turnover (none yet, but structure for future)
-- Placeholder: Could track hire/termination dates later