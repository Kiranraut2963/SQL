-- update -set

select * from Studinfo; 
-- WE have to change safe mode to 0 from 1 ;1 is defalut values
SET SQL_SAFE_UPDATES=0; 
-- WHERE condition is must bz if not it will updarte all records
--  update statement is used to changfe existing data in  a table it allows you to modify one or more col values 
--  next apply conditional changes using where claus 
-- use functions and expressions for dynamic updates ,etc.  
	
update Studinfo set joiningdate =' 2025-05-03';
select * from Studinfo;
update Studinfo set Duration=6,cource='DA' where name='Kiran';

select * from Studinfo;

-- limit clause
select * from Studinfo limit 3;

-- intervies question TCS

select * from Studinfo limit 1,1; 
alter table Studinfo add  fees varchar(50);
select * from Studinfo;

update Studinfo set fees=50000;

update Studinfo set fees=50000 where name ='Kiran';
update Studinfo set fees=40000 where name ='Gaurav';
update Studinfo set fees=80000 where name ='Yash';
update Studinfo set fees=70000 where name ='Sai';
update Studinfo set fees=10000 where name ='Viz';


select *  from Studinfo order by fees DESC limit 1,1 ;

-- select * from Studinfo where fees= max(fees); this is wrong

select max(fees)  as MAXFEES from Studinfo ;



