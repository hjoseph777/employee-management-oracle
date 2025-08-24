-- To run this file directly from anywhere, use:
@c:/Users/Owner/employee-management-oracle/database/triggers.sql
-- Automatically log salary changes
CREATE OR REPLACE TRIGGER trg_salary_update
    AFTER UPDATE OF salary ON EMPLOYEES
    FOR EACH ROW
BEGIN
    INSERT INTO SALARY_HISTORY (emp_id, old_salary, new_salary, reason)
    VALUES (:OLD.emp_id, :OLD.salary, :NEW.salary, 'Automatic update via trigger');
END;
/