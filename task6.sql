CREATE TABLE departments (
  department_id INT PRIMARY KEY,
  department_name VARCHAR(50)
);

CREATE TABLE employees (
  employee_id INT PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  department_id INT,
  job_title VARCHAR(50),
  salary INT,
  FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO departments VALUES
(1, 'HR'), (2, 'Sales'), (3, 'IT');

INSERT INTO employees VALUES
(101, 'John', 'Doe', 1, 'HR Manager', 50000),
(102, 'Jane', 'Smith', 1, 'HR Executive', 40000),
(103, 'Mark', 'Brown', 2, 'Sales Executive', 35000),
(104, 'Lucy', 'Taylor', 2, 'Sales Executive', 37000),
(105, 'Tom', 'Wilson', 2, 'Sales Executive', 36000);


select * from  departments;
select * from employees;

create view v1 as select  first_name,last_name from employees;
select * from v1;

create view v2 as select * from employees where salary >=50000;
select * from v2;

create view v3 as select max(salary) from employees;
select * from v3;

create view v4 as select count(employee_id) from employees group by job_title ;
select * from v4;


create view v5 as select avg(salary) ,job_title from employees group by job_title;
select * from v5;

select * from employees where first_name like "j%";

select max(salary),job_title from employees group by job_title;




