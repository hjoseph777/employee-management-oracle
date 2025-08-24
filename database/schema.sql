-- To run this file directly from anywhere, use:
@c:/Users/Owner/employee-management-oracle/database/schema.sql
-- Drop tables if they exist (safe for first run)
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE ATTENDANCE';
    EXCEPTION WHEN OTHERS THEN NULL;
END;
/

-- Repeat for all tables...
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE PERFORMANCE_REVIEWS';
    EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE SALARY_HISTORY';
    EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE EMPLOYEES';
    EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE DEPARTMENTS';
    EXCEPTION WHEN OTHERS THEN NULL;
END;
/

-- Now create tables
CREATE TABLE DEPARTMENTS (
    dept_id     NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dept_name   VARCHAR2(100) NOT NULL UNIQUE,
    manager_id  NUMBER,
    location    VARCHAR2(100)
);

CREATE TABLE EMPLOYEES (
    emp_id      NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name  VARCHAR2(50) NOT NULL,
    last_name   VARCHAR2(50) NOT NULL,
    email       VARCHAR2(100) NOT NULL UNIQUE,
    phone       VARCHAR2(20),
    hire_date   DATE DEFAULT SYSDATE,
    salary      NUMBER(10,2) CHECK (salary > 0),
    dept_id     NUMBER,
    FOREIGN KEY (dept_id) REFERENCES DEPARTMENTS(dept_id)
);

CREATE TABLE SALARY_HISTORY (
    history_id  NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    emp_id      NUMBER NOT NULL,
    old_salary  NUMBER(10,2),
    new_salary  NUMBER(10,2),
    change_date DATE DEFAULT SYSDATE,
    reason      VARCHAR2(200),
    FOREIGN KEY (emp_id) REFERENCES EMPLOYEES(emp_id)
);

CREATE TABLE PERFORMANCE_REVIEWS (
    review_id   NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    emp_id      NUMBER NOT NULL,
    review_date DATE DEFAULT SYSDATE,
    rating      NUMBER(2,1) CHECK (rating BETWEEN 1.0 AND 5.0),
    comments    VARCHAR2(1000),
    reviewer_id NUMBER,
    FOREIGN KEY (emp_id) REFERENCES EMPLOYEES(emp_id),
    FOREIGN KEY (reviewer_id) REFERENCES EMPLOYEES(emp_id)
);

CREATE TABLE ATTENDANCE (
    attendance_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    emp_id        NUMBER NOT NULL,
    attendance_date DATE NOT NULL,
    time_in       TIMESTAMP,
    time_out      TIMESTAMP,
    status        VARCHAR2(20) DEFAULT 'present',
    CHECK (status IN ('present', 'absent', 'late', 'on leave')),
    FOREIGN KEY (emp_id) REFERENCES EMPLOYEES(emp_id),
    CONSTRAINT unique_daily_attendance UNIQUE (emp_id, attendance_date)
);

-- Add index for performance
CREATE INDEX idx_employees_dept ON EMPLOYEES(dept_id);
CREATE INDEX idx_salary_emp ON SALARY_HISTORY(emp_id);
CREATE INDEX idx_attendance_date ON ATTENDANCE(attendance_date);