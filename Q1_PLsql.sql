--Answer Q1 sql homework
--calculation today and day 
DECLARE 
    TODAY DATE := SYSDATE;
    TOMORROW TODAY%TYPE;
BEGIN
    TOMORROW := TODAY + 1;
    DBMS_OUTPUT.PUT_LINE('Hello World');
    DBMS_OUTPUT.PUT_LINE('Today: ' || TODAY);
    DBMS_OUTPUT.PUT_LINE('Tomorrow: ' || TOMORROW);
END;
--Format the date to the last day of the month
DECLARE
    my_date DATE := SYSDATE;
    v_last_day DATE;
BEGIN
    v_last_day := LAST_DAY(my_date);
    DBMS_OUTPUT.PUT_LINE('Today: ' || TO_CHAR(my_date, 'Month DD, YYYY'));
    DBMS_OUTPUT.PUT_LINE('Last day of month: ' || v_last_day);
END;
--Add one day at a time to reach 45 days and calculate the difference between the months.
DECLARE
    my_date DATE := SYSDATE;
    future_date DATE;
    months_between_num NUMBER;
BEGIN
    future_date := my_date + 45;
    months_between_num := MONTHS_BETWEEN(future_date, my_date);
    DBMS_OUTPUT.PUT_LINE('Future date (45): ' || future_date);
    DBMS_OUTPUT.PUT_LINE('Months between: ' || months_between_num);
END;

--Answer Q2 sql homework 
CREATE TABLE countries (
    country_name VARCHAR2(50),
    median_age NUMBER(6,2)
);
--insert data from table .
INSERT INTO countries VALUES ('Japan', 48.6);
INSERT INTO countries VALUES ('Jordan', 23.5);
INSERT INTO countries VALUES ('USA', 38.5);
--using carsor to calculate age .
DECLARE
    v_country countries.country_name%TYPE;
    v_age countries.median_age%TYPE;
    CURSOR c IS
        SELECT country_name, median_age 
        FROM countries 
        WHERE country_name = 'Japan';
BEGIN
    OPEN c;
    FETCH c INTO v_country, v_age;
    DBMS_OUTPUT.PUT_LINE('The median age in ' || v_country || ' is ' || v_age || '.');
    CLOSE c;
END;

-- Answer Q3 sql homework 
CREATE TABLE employees (
    emp_id NUMBER(5),
    emp_name VARCHAR2(50),
    salary NUMBER(8,2)
);
--enter and insert the data.
INSERT INTO employees VALUES (1, 'Ali', 1200);
INSERT INTO employees VALUES (2, 'Sara', 1800);
INSERT INTO employees VALUES (3, 'Omar', 2500);
INSERT INTO employees VALUES (4, 'Lina', 900);
--carsor to fetch salart employs > 1500 
DECLARE
    v_id employees.emp_id%TYPE;
    v_name employees.emp_name%TYPE;
    v_salary employees.salary%TYPE;
    CURSOR c IS
        SELECT emp_id, emp_name, salary 
        FROM employees 
        WHERE salary > 1500;
BEGIN
    OPEN c;
    LOOP
        FETCH c INTO v_id, v_name, v_salary;
        EXIT WHEN c%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Employee: ' || v_name || ', Salary: ' || v_salary);
    END LOOP;
    CLOSE c;
END;
-- Answer Q4 homework 
CREATE TABLE departments (
    dept_id NUMBER(5),
    dept_name VARCHAR2(50)
);
--insert the data from department.
INSERT INTO departments VALUES (10, 'IT');
INSERT INTO departments VALUES (20, 'HR');
INSERT INTO departments VALUES (30, 'Finance');
INSERT INTO departments VALUES (40, 'Marketing');
--cursor and fetch 
DECLARE
    v_id departments.dept_id%TYPE;
    v_name departments.dept_name%TYPE;
    CURSOR c IS
        SELECT dept_id, dept_name 
        FROM departments;
BEGIN
    OPEN c;
    LOOP
        FETCH c INTO v_id, v_name;
        EXIT WHEN c%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Department ID: ' || v_id || ', Name: ' || v_name);
    END LOOP;
    CLOSE c;
END;






