-- joins 
-- joins are used for combining rows of 2 or more tables based on related cols between them 
 
-- inner jjoin :-  it returns record that have matching values in both tables 
-- left outer join :-all record form left table and match record from right table or null if no match 
-- right outer join :-all recird from right table aand match from left table or null if no match 
-- outer join \ full outer join :- we have to use union key word for implement this and it returns all record when there is a match 
-- in either left or right table 
-- cross join :-3*3=9 every row of table A gets paired with every row of table B.It returns the cartesian product of both tables every 
-- row in the 1st table is join with every row of 2nd table 
-- self join:-  table get attached with it self.

-- use case of joins /real world application for emp and dept tables;
-- inner join :to get list of emp along with there dept nema
-- left join: it show all emp including those not yet assigned to any dept 
-- right join it shows list of all departments including those with no emp yet
-- full join : to get the full record of emp amd dept including unmatched records or values 
-- cross join : it generates all possiable combination of cources and instructors for scheduling
-- self join : to show emp ,manager hierarchy in an ork  chart

create table joinemp(empid int ,empname varchar(50),depid int);
insert into joinemp values(1,'Kiran', 10),
(2,'Gaurav', 20),
(3,'Yash', 30),
(4,'Sai', 40),
(5,'Yuvraj', null),
(6,'Sakshi', 50); 
select * from joinemp;

create table joindept(deptid int , deptname varchar (50));
insert into joindept values(10,"HR"),(20,"IT"),(30,"Marketing"),(40,"Finance"),(50,"MR");
select * from joindept;

-- inner join
select e.empname , d.deptname from joinemp e   -- e basically as temp alises to target a perticular table 
inner join 
joindept d
on e.depid = d.deptid;   
-- youraj is skipped bz not matched 

-- left joinn
-- select e.empname ,d.deptname from 
-- joinemp e left join joindept d 
-- on e.depid=d.deptid;

select e.depid ,e.empname, d.deptid ,d.deptname from 
joinemp e left join joindept d 
on e.depid=d.deptid;

-- right join 

select e.depid,e.empname ,d.deptid,d.deptname from 
joinemp e right join joindept d 
on e.depid=d.deptid;

-- full outer join 
select e.depid ,e.empname, d.deptid ,d.deptname from 
joinemp e left join joindept d 
on e.depid=d.deptid 

union

select e.depid,e.empname ,d.deptid,d.deptname from 
joinemp e right join joindept d 
on e.depid=d.deptid;

-- cross join 
select e.empname,d.deptname from joinemp e cross join  
joindept d ;


-- self join
alter table joinemp add column managerid int ;
SET SQL_SAFE_UPDATES=0; 
update joinemp set managerid=1 where empid=1;
update joinemp set managerid=1 where empid=2;
update joinemp set managerid=2 where empid=3;
update joinemp set managerid=2 where empid=4;
update joinemp set managerid=2 where empid=5;
update joinemp set managerid=1 where empid=6;
select * from joinemp;

select  a.empname as EMPNAME ,b.empname as MANAGER from joinemp a 
join 
joinemp b
on a.depid=b.managerid;
















