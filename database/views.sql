-- To run this file directly from anywhere, use:
-- @c:/Users/Owner/employee-management-oracle/database/views.sql
-- Employee with department name
@c:/Users/Owner/employee-management-oracle/database/views.sql
CREATE OR REPLACE VIEW employee_details_view AS
SELECT 
    e.emp_id,
    e.first_name,
    e.last_name,
    e.email,
    e.phone,
    e.salary,
    d.dept_name,
    d.location
FROM EMPLOYEES e
JOIN DEPARTMENTS d ON e.dept_id = d.dept_id;

-- Performance summary view
CREATE OR REPLACE VIEW employee_performance_view AS
SELECT 
    e.emp_id,
    e.first_name,
    e.last_name,
    AVG(pr.rating) AS avg_rating,
    COUNT(pr.review_id) AS review_count
FROM EMPLOYEES e
LEFT JOIN PERFORMANCE_REVIEWS pr ON e.emp_id = pr.emp_id
GROUP BY e.emp_id, e.first_name, e.last_name;