-- To run this file directly from anywhere, use:
@c:/Users/Owner/employee-management-oracle/database/sample_data.sql
-- Insert departments
INSERT INTO DEPARTMENTS (dept_name, location) VALUES ('HR', 'New York');
INSERT INTO DEPARTMENTS (dept_name, location) VALUES ('Engineering', 'San Francisco');
INSERT INTO DEPARTMENTS (dept_name, location) VALUES ('Sales', 'Chicago');

-- Insert employees
INSERT INTO EMPLOYEES (first_name, last_name, email, phone, salary, dept_id)
VALUES ('Alice', 'Johnson', 'alice@company.com', '555-0101', 70000, 1);

INSERT INTO EMPLOYEES (first_name, last_name, email, phone, salary, dept_id)
VALUES ('Bob', 'Smith', 'bob@company.com', '555-0102', 85000, 2);

INSERT INTO EMPLOYEES (first_name, last_name, email, phone, salary, dept_id)
VALUES ('Carol', 'Taylor', 'carol@company.com', '555-0103', 65000, 3);

-- Update manager in departments
UPDATE DEPARTMENTS SET manager_id = 1 WHERE dept_id = 1;
UPDATE DEPARTMENTS SET manager_id = 2 WHERE dept_id = 2;

-- Salary history
INSERT INTO SALARY_HISTORY (emp_id, old_salary, new_salary, reason)
VALUES (1, 60000, 70000, 'Promotion');

-- Performance reviews
INSERT INTO PERFORMANCE_REVIEWS (emp_id, rating, comments, reviewer_id)
VALUES (1, 4.5, 'Excellent work this quarter.', 2);

-- Attendance
INSERT INTO ATTENDANCE (emp_id, attendance_date, time_in, time_out, status)
VALUES (1, DATE '2025-04-01', TIMESTAMP '2025-04-01 09:00:00', TIMESTAMP '2025-04-01 17:30:00', 'present');

COMMIT;