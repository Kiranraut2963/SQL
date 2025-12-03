
create database admin;
create database user;
create database product;
use admin;
create table employee (id int, name varchar(50),salary int,dob date,email varchar(50));
create  table orders(id int ,itemname varchar(20),orderdate date , cost int , status varchar(20) );
create table studinfo (id int ,firstname varchar(50), lastname varchar(50),email varchar(50), fees int,cource varchar(50) );
show tables;
insert into employee values(1, 'Kiran', 100000 , "2003-06-29" , 'k@gmail.com');
insert into employee values(2, 'Gaurav', 500000 , "2002-02-02" , 'g@gmail.com'),(3, 'Yash', 300600 , "2006-06-06" , 'y@gmail.com');
insert into employee values(4, 'Sai', 32070 , "2009-06-09" , 's@gmail.com'),(5, 'Yuvraj', 59060 , "2011-03-19" , 'y@gmail.com');
select * from employee;

-- increase the salary by 10 percent 
SET SQL_SAFE_UPDATES=0; 
update employee set salary = salary*1.10 where id=1;
insert into studinfo values(1,'Kiran','Raut','k@gmail.com',150000,'DA'),
(2,'Gaurav','Raut','g@gmail.com',1300000,'MBA'),
(3,'Yash','Raut','y@gmail.com',10000,'math'),
(4,'Sai','Raut','s@gmail.com',17000,'sql'),
(5,'Yuvraj','Raut','y@gmail.com',30000,'Cpp'),
(6,'Sakshi','Raut','sak@gmail.com',20000,'Java'),
(7,'Kiru','Raut','kiru@gmail.com',4500,'python');


insert into orders values(1,'mouse','2025-01-01',200,'delivered'),
(2,'board','2025-01-09',50,'delivered'),
(3,'cpu','2025-02-12',10000,'delivered'),
(4,'headphone','2025-03-03',2250,'delivered'),
(5,'cable','2025-06-29',205,'pending'),
(6,'wire','2025-07-01',200,'pending'),
(7,'pc','2025-7-05',500,'pending');

select * from orders;
delete from studinfo where id=1;
select * from studinfo;
-- truncate table studinfo;
select * from employee;
delete from employee where id=2;
-- truncate table employee;

select * from employee order by  salary DESC limit 2,1;
-- order by it is used to sort the result set of query by 1 or more cols 
-- if you want to find out higgest paid enp or there is a need to sort the emp based on there 
-- joining date from new to old emp


-- VERYYYYYYYYYY IMP IT WILL DESCIBE THE TABLE
desc employee;  

-- alises 
-- to add temporary col name of output

select *  from studinfo;
select cource as Domain from studinfo;
-- concat
select  concat(firstname,' ',lastname) as fullname from studinfo; 

-- task 3 start-- 
use admin;
select count(id)  as Total_emp from employee;
select avg(salary) as Avg_Salary from employee;
select sum(cost) as total_Sell from orders;
select max(cost) as maximum_cost_item from orders;
alter table studinfo add Marks int;
SET SQL_SAFE_UPDATES=0; 
update studinfo set marks =100;
select * from studinfo;
update studinfo set marks =90 where id=2;
update studinfo set marks = 105 where id=3;
update studinfo set marks =120 where id=4;
update studinfo set marks =50 where id =5;
update studinfo set marks =75 where id =6;
update studinfo set marks =99 where id =7;
select min(marks) as  Mini_Marks from studinfo;
delete from studinfo where marks <60;

select * from employee;
update employee set salary = (salary + (salary *10 / 100)) ;
update orders set cost = (cost + (cost*10/100));
select * from orders;
update orders set status= "processing " where status='pending';
alter table  studinfo rename column id to studind;
alter table studinfo drop column lastname;

select * from employee order by salary DESC limit 1,1;
select * from orders order by cost DESC limit 2;






