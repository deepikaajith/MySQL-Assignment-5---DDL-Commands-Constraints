create database Departments_Info;
use Departments_Info;
create database Locations;
use locations;
create database employees;
use employees;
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
drop database Departments_Info;
Drop table Locations;
drop database Locations;
drop database departments;
drop database Location;
create database Departments;
use departments;
create table Departments(
department_id int primary key,
department_name varchar(100) not null unique);
insert into departments (department_id,department_name)
values(1,'HR'),
(2,'Finance');
select* from Departments;
create database Location;
use Location;
create table Location(
Location_id int primary key,
Location varchar(30));
insert into Location(Location_id,Location)
values
(1,'Kollam'),
(2,'Kochi');
select * from Location;
create database Employees;
use employees;
create table employees(
employee_id int primary key,
employee_name varchar(50) not null,
gender enum('M','F') check(gender ='M' or 'F'),
age int check(age>=18),
hire_date date default (CURRENT_DATE),
Designation varchar(200),
Department_id int,
salary decimal(10,2),
Foreign key(department_id) references Departments(Department_id),
Location_id int,
Foreign key(Location_id) references Location(Location_id));
select* from employees;
/*create table Location(
Location_id int auto_increment primary key,
Location varchar(30));
select* from location;
insert into Location(Location) value
('Kollam'),
('Kochi'),
('Kottayam');*/
/*create table Location(
Location_id int auto_increment primary key,
Location varchar(30) not null unique);*/
insert into employees(
employee_id,
employee_name,
gender,
age,
Designation,
Salary,
Department_id,
Location_id)
values
(1,'Maya','F',32,'Manager',45000,1,1),
(2,'Jeena','F',24,'Staff',55555,2,2);

Delete from employees
where employee_id IN(1,2,3,4,5,6);
UPDATE employees
SET hire_date = CURRENT_DATE
WHERE hire_date IS NULL;
set sql_safe_updates = 0;

