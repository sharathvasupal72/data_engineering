drop table customer
--Create customer table
CREATE TABLE customer(
customer_id INT,
customer_name VARCHAR(50),
customer_location VARCHAR(50),
customer_gender VARCHAR(10),
customer_sales MONEY
)
--Read data from table
SELECT * FROM customer

/*
DML: It is Data Manipulation language to apply DML operations. The following are the 
DML operations
1. INSERT: It is used to feed the data into table
2. UPDATE: It is used to update the data in the table
3. DELETE: It is used to remove data from the table
*/
SELECT * FROM customer
--Feed a single record into customer table for all columns
INSERT INTO customer VALUES(101, 'Bhaskar', 'Hyderabad', 'Male', 2000)
--Add a new column(age) to customer table 
ALTER TABLE customer add customer_age INT
SELECT * FROM customer
--Feed a single record into customer table for all columns
INSERT INTO customer VALUES(102, 'Raja', 'Chennai', 'Male', 1000,30)
INSERT INTO customer VALUES(103, 'Kumar', NULL, NULL, 3000, NULL)
--Write a insert statement to feed data for required columns
INSERT INTO customer(customer_id, customer_sales, customer_name) VALUES (104, 4000,
'Siri')
--Feeding multiple rows into the table
INSERT INTO customer(customer_id, customer_sales, customer_name) VALUES
(105, 1000, 'Somu'),
(106, 2000, 'Sandy')
 SELECT * FROM customer

 --Creating customerdata as like customer table

  --Creating customerdata as like customer table
CREATE TABLE customerdata(
customer_id INT,
customer_name VARCHAR(50),
customer_location VARCHAR(50),
customer_gender VARCHAR(10),
customer_sales MONEY,
customer_age INT

)
SELECT * FROM customerdata
SELECT * FROM customer
--Feeding data into customerdata from customer table
--How can you feed data from one table to another table
--Ans: By using INSERT INTO statement, we can feed data from one table to another table
delete from customerdata
INSERT INTO customerdata(
customer_id,
customer_name,
customer_location,
customer_gender,
customer_sales,
customer_age
)
SELECT
customer_id,
customer_name,
customer_location,
customer_gender,
customer_sales,
customer_age
FROM customer
SELECT * FROM customerdata
--Updating a single column in a single row:
UPDATE customerdata SET customer_age=100
WHERE customer_id=101
--Updating a multiple columns in a single row:
UPDATE customerdata SET customer_age=36, customer_sales=5000
WHERE customer_id=102
SELECT * FROM customerdata
--Updating a Single Column for multiple rows without condition:
UPDATE customerdata SET customer_age=NULL
SELECT * FROM customerdata
--Write a SQL statement to remove single record - 101
BEGIN TRANSACTION
SELECT * FROM customerdata
DELETE FROM customerdata
WHERE customer_id=101
ROLLBACK TRANSACTION
COMMIT TRANSACTION

SELECT * FROM customer
SELECT * FROM customerdata
TRUNCATE TABLE customer
--Deleting all the rows from table
DELETE FROM customerdata
SELECT * FROM customerdata
--Delete: It is used to remove data from table with condition or without condition
 --It removes row by row so it degrades performance.
--If requirment demands to remove based on condition, then use DELETE
--If table is having IDENTITY column, then value will not set to zero
--Truncate: It is used to remove data from the table without condition
 --It removes all data at one short so it improves performance.
 --It will be used when you implement Full Loading in ETL's
 --If table is having IDENTITY column, then value will set to zero

 --Execute the following commands to have employee table and department table for 
practice
DROP TABLE IF EXISTS department
DROP TABLE IF EXISTS employee
--Creating employee table
CREATE TABLE employee(
EmployeeNo int,
Ename varchar(20),
Job varchar(20),
Hiredate date,
Salary money,
Commission money,
DepartmentNo int
)
INSERT INTO employee VALUES
(7369, 'SMITH','CLERK', '17-DEC-2022', 800, NULL, 20),
(7499, 'ALLEN', 'SALESMAN', '20-FEB-2022', 1600, 300, 30),
(7521, 'WARD', 'SALESMAN', '22-FEB-2023', 1250, 500, 30),
(7566, 'JONES', 'MANAGER', '02-APR-2023', 2975, NULL, 20),
(7654, 'MARTIN', 'SALESMAN', '28-SEP-2023', 1250, 1400, 30),
(7698, 'BLAKE', 'MANAGER', '01-MAY-2023', 2850, NULL, 30),
(7782, 'clark', 'MANAGER', '09-SEP-2023', 1250, NULL, 10),
(7788, 'SCOTT', 'ANALYST', '19-APR-2022', 3000, NULL, 20),
(7839, 'KING', 'PRESIDENT', '17-NOV-2021', 5000, NULL, 10),
(7844, 'TURNER', 'SALESMAN', '08-SEP-2021', 1500, 0, 30),
(7876, 'ADAMS', 'CLERK', '23-MAY-2021', 1100, NULL, 20),
(7900, 'james', 'CLERK', '03-DEC-2023', 950, NULL, 30)
--=====================================================================

CREATE TABLE department(
DepartmentNo INT,
Dname VARCHAR(20),
Location VARCHAR(30)
)
INSERT INTO department VALUES (10, 'ACCOUNTING', 'NEW YORK'),
(20, 'RESEARCH', 'DALLAS'),
(30, 'SALES', 'CHICAGO'),
(40, 'OPERATIONS', 'BOSTON')
SELECT * FROM employee
SELECT * FROM department

--DQL(Data Querying Language)
----------------- -------------
--It is used to read data from table(s)
--syn:
SELECT
*/<list Of Columns>
FROM <tableName>
WHERE <condition>
GROUP BY <list Of Columns>
HAVING <condition>
ORDER BY <list Of Columns>
--Write a SQL stattemet to read data from table for all columns

select * from employee

--Write a SQL code to read data form table with specific columns

select EmployeeNo, Ename, Hiredate, Salary, Commission, DepartmentNo from employee

--Write a SQL statement to read data from employee if the employees are woring in department number 10
--WHERE: It is used to restrict the data based on on condition
--Condition always returns TRUE or FALSE
--We can frame the condition by using the following syntax
 --syn: columnName<operator>value

 Select * from employee where DNo = 10

 --Write a SQL Statement to read data from employee, if the employees are getting more than 2000 salary

 Select * from employee where Salary >2000

 --Write a SQL Statement to read data from employee, if the employees are getting less than 2000 salary
  Select * from employee where Salary <2000

  --Wriate SQL Statement to get employee details, if the employees working in Department 10 or Department 20
  Select * from employee where DepartmentNo = 10 or DepartmentNo=20


/*
To join multiple conditions, then we have to use Logical OR operator or Logical AND 
operator
Syn: Condition-1 OR/AND Condition-2
Logical OR: If business requirement demands to satisfy either one of the condition, 
then we can use Logical OR operator
Logical AND: If business requirement demands to satisfy both of the conditions, then 
we can use Logical AND operator
*/
--Write a SQL statement to get employee details, if the employee are working as Salesman or working in department 20
--Note: Strings will be enclosed in single(') quotes

Select * from employee where Job = 'Salesman' or DepartmentNo = 20

--Write a SQL Statement to get employee details, if the employee are getting less than 2000 in the department 20

select * from employee where Salary < 2000 or DepartmentNo = 20

--Write a SQL Statement to get employee details if the employees are getting Salary from 2000 to 3000

Select * from employee where Salary >= 2000 and Salary <=3000

select * from employee where Salary between 2000 and 3000

--Write SQL Statement to bring data from employee, if the employees are join in 2023-04-02 date

select * from employee where Hiredate = '2023-04-02'

--Write a SQL statement to bring data from employee, if the employees are joined in the year of 2023
select * from employee where year(Hiredate) = '2023' 

select * from employee where hiredate > '2022-12-31' and hiredate < '2024-01-01'

--Write a SQL Statement to bring data employee if the employees are joined in the month of September 2023

select * from employee where Hiredate > '2023-07-31' and Hiredate < '2023-10-01'

-Write a SQL Statement to bring employee data if the employees are not joined in the month of September 2023

select * from employee where not(Hiredate > '2023-07-31' and Hiredate < '2023-10-01')

--Write a SQL Statement to bring employee details if the employees are not eligible for commission

select * from employee 
--where commission is not null
