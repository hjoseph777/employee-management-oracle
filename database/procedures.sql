-- To run this file directly from anywhere, use:
@c:/Users/Owner/employee-management-oracle/database/procedures.sql
-- Add new employee
CREATE OR REPLACE PROCEDURE add_employee (
    p_first_name IN VARCHAR2,
    p_last_name  IN VARCHAR2,
    p_email      IN VARCHAR2,
    p_phone      IN VARCHAR2,
    p_salary     IN NUMBER,
    p_dept_id    IN NUMBER
) AS
BEGIN
    INSERT INTO EMPLOYEES (first_name, last_name, email, phone, salary, dept_id)
    VALUES (p_first_name, p_last_name, p_email, p_phone, p_salary, p_dept_id);
    COMMIT;
END;
/

-- Update salary and log in history
CREATE OR REPLACE PROCEDURE update_employee_salary (
    p_emp_id     IN NUMBER,
    p_new_salary IN NUMBER,
    p_reason     IN VARCHAR2
) AS
    v_old_salary NUMBER;
BEGIN
    SELECT salary INTO v_old_salary FROM EMPLOYEES WHERE emp_id = p_emp_id;

    UPDATE EMPLOYEES SET salary = p_new_salary WHERE emp_id = p_emp_id;

    INSERT INTO SALARY_HISTORY (emp_id, old_salary, new_salary, reason)
    VALUES (p_emp_id, v_old_salary, p_new_salary, p_reason);

    COMMIT;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Employee not found');
END;
/