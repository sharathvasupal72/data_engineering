create table employee(
    employee_no INT,
    employee_name VARCHAR(100),
    employee_salary MONEY
    )


INSERT INTO employee values(101, 'Sharath',1000)
INSERT INTO employee values(102, 'Deepa',1000)
INSERT INTO employee values(103, 'Disha',1000)
INSERT INTO employee values(104, 'Ishan',1000)

Create table department(
    department_no INT,
    department_name VARCHAR(100),
    department_location VARCHAR(100)
)

INSERT INTO department values(10, 'Sales','Hyderabad')

--create customer table and insert values

Create table customer(
    customer_no INT,
    customer_name VARCHAR(100),
    customer_sales MONEY
)

INSERT INTO customer values(101, 'Raja', 2000)

--create metadata table
create table control_table(
    control_no INT,
    table_name VARCHAR(100)
)

INSERT INTO control_table values(1, 'employee')
INSERT INTO control_table values(2, 'department')
INSERT INTO control_table values(3, 'customer')

select * from employee
select count(*) cnt from employee

select * from department
select count(*) cnt from department
select * from customer
select count(*) cnt from customer
select * from control_table

TRUNCATE TABLE customer