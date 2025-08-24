-- To run this file directly from anywhere, use:
@c:/Users/Owner/employee-management-oracle/queries/basic_queries.sql
-- List all employees
SELECT * FROM EMPLOYEES;

-- Employees in Engineering
SELECT * FROM employee_details_view WHERE dept_name = 'Engineering';