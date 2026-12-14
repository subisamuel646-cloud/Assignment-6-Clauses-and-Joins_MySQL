create database Employee;
use Employee;

create table Departments (Department_id int primary key auto_increment, 
department_name varchar(100) unique not null);

create table Location (location_id int primary key auto_increment, 
location varchar(30) unique not null);

create table Employees (
employee_id int primary key auto_increment,
employee_name varchar(50) not null,
gender ENUM('M', 'F') not null default 'M',
age int check(age >= 18) ,
hire_date date ,
designation varchar(100) ,
salary decimal(10,2) default 0,
Department_id int , foreign key(Department_id) references 
Departments(Department_id),
location_id int , foreign key(location_id) references 
location(location_id)
);

ALTER TABLE Employees ADD COLUMN email VARCHAR(100) unique;

ALTER TABLE Employees MODIFY COLUMN designation VARCHAR(150);

ALTER TABLE Employees DROP COLUMN age;

ALTER TABLE Employees RENAME COLUMN hire_date TO date_of_joining;

desc Employees;

RENAME TABLE Departments TO Departments_info;

RENAME TABLE Location TO Locations;

TRUNCATE TABLE Employees;

drop table Employees;
drop database Employee;

create database Employee;
use Employee;

create table Departments_Info (Department_id int primary key auto_increment, 
department_name varchar(100) unique not null);

create table Locations (location_id int primary key auto_increment, 
location varchar(30) unique not null);

create table Employees (
employee_id int primary key auto_increment,
employee_name varchar(50) not null,
gender ENUM('M', 'F') not null check (gender IN ('M', 'F')),
age int not null check(age >= 18) ,
email VARCHAR(100) unique ,
hire_date date default (current_date),
designation varchar(150) ,
salary decimal(10,2) default 0,
Department_id int , foreign key(Department_id) references 
Departments_Info(Department_id),
location_id int , foreign key(location_id) references 
locations(location_id)
);

desc Employees;
desc Departments_Info;
desc Locations;




