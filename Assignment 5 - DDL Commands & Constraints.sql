
create database employee;
use employee;
create table Departments(
Department_id int,
Department_Name varchar(100));
select* from Departments_Info;
create table Location(
Location_id int,
Location Varchar(30));
select* from Location;
create table employees(
Employee_id int,
Employee_name varchar(50),
Gender varchar(10),
age int,
Hire_Date date,
Designation varchar(100),
Department_id int,
Location_id int,
Salary decimal(10,2));
select* from employees;
Alter table employees
Add column email varchar(30);
Alter table employees
drop age;
Alter table employees
rename column Hire_Date to Date_of_Joining;
Rename Table Departments to Departments_Info;
Rename Table Location to Locations;
select * from Locations;
Insert into employees(
Employee_id,
Employee_name,
Gender,
Date_of_Joining,
Designation,
Department_id,
Location_id,
Salary,
email) values(
1,'Radha R','F','2026-08-22','Kollam',101,1111,30000,'radha.r@gmail.com');
Truncate table Employees;
Drop table employees;
drop database employees;
Drop table Departments_Info;
Drop table Locations;

create table departments(
department_id int primary key,
department_name varchar(100) not null unique);

create table location (
location_id int primary key auto_increment,
location varchar(30) not null unique);

create table employees (
employee_id int primary key,
employee_name varchar(50) not null,
gender enum('M','F') check(gender = 'M' or 'F'),
age int check(age >= 18),
hire_date DATE DEFAULT (CURRENT_DATE),
designation VARCHAR(100),
department_id INT,
location_id INT,
salary DECIMAL(10,2),
FOREIGN KEY (department_id) REFERENCES departments(department_id),
FOREIGN KEY (location_id) REFERENCES location(location_id)
);

select * from departments;
select * from employees;
select * from location;

