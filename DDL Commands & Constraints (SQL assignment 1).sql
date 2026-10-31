create database employee;
use employee;

create table departments(department_id int primary key,
             department_name varchar(100));
 
 create table location(location_id int primary key,
              location varchar(20));
              
create table employees(employee_id int primary key,
             employee_name varchar(50),
             gender enum("m","f"),
             age int,
             hire_date date,
             designation varchar(100),
             department_id int,
             location_id int,
             salary decimal(10,2),
             foreign key(department_id)
             references 
             departments(department_id),
             foreign key(location_id)
             references
             location(location_id));
             
             show tables;
             alter table employees
             add column email varchar(255);
             alter table employees
             modify column designation
             varchar(255);
             alter table employees
             drop column age;
             use employee;
             alter table employees
             drop column age;
             alter table employees 
             rename column hire_date to 
             date_of_joining;
             
             rename table departments to department_info;
             rename table location to locations;
             
             truncate table employees;
             drop table employees;
             drop database employee;
              drop database if exists employee;
             create database employee;
              use employee;
	
             create table departments (department_id int primary key,
             department_name varchar(100) not null unique);
             create table location(location_id int primary key
             auto_increment,
             location varchar(100) not null unique);
             create table employees(employee_id int primary key,
             employee_name varchar(50),
             gender enum("m","f"),
             age int,
             hire_date date,
             designation varchar(100),
             department_id int,
             location_id int,
             salary decimal(10,2),
             foreign key(department_id)
             references
             departments(department_id),
             foreign key(location_id)
             references location(location_id));
             
             show tables;
             alter table departments
             add primary key(department_id);
             alter table departments
             modify department_name varchar(100)
             not null unique;
             show tables;
             desc location;
             
             alter table location
             modify location_id int not null 
             auto_increment;
             alter table location 
             modify location varchar(100) not null unique;
             desc location;
             
             use employee;
             alter table employees
             add primary key(employee_id);
             alter table employees
             modify employee_name varchar(50) not null;
             alter table employees
             modify gender enum("m","f") not null;
             alter table employees
             add constraint check_employee_age
             check(age>=18);
             alter table employees
             alter column hire_date set default
             (current_date);
             
             alter table employees
             add constraint fk_employee_department
             foreign key(department_id)
             references
             departments(department_id);
             
             alter table employees
             add constraint fk_employee_location
             foreign key(location_id)
             references location(location_id);
             
             desc employees;
             show create table employees;
             
             alter table employees
             modify employee_name varchar(50) not null;
             
             alter table employees
             modify gender enum("m","f") not null;
             desc employees;
             
             
             