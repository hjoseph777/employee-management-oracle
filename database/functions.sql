-- To run this file directly from anywhere, use:
@c:/Users/Owner/employee-management-oracle/database/functions.sql
-- Calculate average rating for an employee
CREATE OR REPLACE FUNCTION get_avg_performance_rating(p_emp_id IN NUMBER)
RETURN NUMBER IS
    v_avg_rating NUMBER;
BEGIN
    SELECT AVG(rating) INTO v_avg_rating
    FROM PERFORMANCE_REVIEWS
    WHERE emp_id = p_emp_id;

    RETURN COALESCE(v_avg_rating, 0);
END;
/