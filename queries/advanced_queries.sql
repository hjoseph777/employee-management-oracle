-- run this file directly from anywhere

@c:/Users/Owner/employee-management-oracle/queries/advanced_queries.sql

SELECT
    e.first_name,
    e.last_name,
    e.salary,
    d.dept_name,
    rank_in_dept
FROM (
    SELECT
        e.first_name,
        e.last_name,
        e.salary,
        d.dept_name,
        ROW_NUMBER() OVER (PARTITION BY d.dept_id ORDER BY e.salary DESC) AS rank_in_dept
    FROM EMPLOYEES e
    JOIN DEPARTMENTS d ON e.dept_id = d.dept_id
) sub
WHERE rank_in_dept <= 3;

-- Monthly attendance summary
SELECT 
    TO_CHAR(attendance_date, 'YYYY-MM') AS month,
    COUNT(*) AS days_present
FROM ATTENDANCE
WHERE status = 'present'
GROUP BY TO_CHAR(attendance_date, 'YYYY-MM');