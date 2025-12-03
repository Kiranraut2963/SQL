-- its extention of sql 
-- we can write like multiline code
-- it is a procedural language extention to sql and it is used for data manupulation 
-- it allows us to use procedural features of programming langueage like loops ,conditions,functions,variables
-- it allows you to write code blocks ,procedures and functions to perform complex operations in database
-- **** key components of plsql
-- 1: ** variables ;it stores data temporary 
-- 2:it is having control structure like loop ,for,while,if ,case
-- 3:it is having cursor which processes multiple roles writen by a query
-- 4:we can use procedures and functioons which is used to encapsulate resuable code 
-- 5:it is having triggers which automatically executes the code on table events like isnert update 
--  6: it is having packages which can group logically related procedures or functions
-- 7: we can do exception handling as it can catch and handle run time errors 

-- ** functions;
-- a function in plsql is resuable sql code block design to perform a specific task and return a single values
-- func can simplfy complex queries ,improve code resuablity and been used in varioues sql statements like select ,where ,and others 
-- this funcs are stored procedure and the  main diff betwen procedure and function is that the function must returnt the value and 
-- on other hand procedure may or may not return the values
-- 
--
-- SYNTAX
-- create definer ='root'@'localhost' function `fun_name`()
-- returns
-- reads sql data
-- deterministic
-- begin
-- 	queries
-- end

-- reads sql data:  this attribute indicated that the funnciton reads thedata from sql tables but doest modify any data
-- deterministic:  thuis attribute indicated that func always produces a same output for a same set  of input parameters,2;This property is
-- usefull for mysql optimizers to make certain optimizations based on the assumptions that the func result is prdictable and wont be 
-- change during the execution of queries

-- SYNTAX TO CAL FUNNCITONN
-- SELECT FUNCTIONNAME() AS ALIASNAME ;

create table plsql (id int ,name varchar(20),age int ,salary int);
insert into plsql values(1,'kiran',22,7000),(2,'gaurav',23,5000),(3,'yash',20,3000),(4,'sai',18,4000);
select * from plsql;

create table triggeremp(id  int,name varchar(40) not null,occupation varchar(50) not null, workingdate  date ,workinghours int);
insert into triggeremp values(1,'kiran','scientish','2024-10-04',4),(2,'gaurav','business','2024-10-04',5),
(3,'yash','programmer','2024-10-04',6),(4,'sai','doctor','2024-10-04',9),
(5,'yuvraj','singer','2024-10-04',10),(6,'sakshi','engineer','2024-10-04',6);
select * from triggeremp;

-- creating functions
delimiter //
create definer = `root`@`localhost` function  `avgsalaryfunction`()  returns float 
reads sql data
deterministic 
	begin 
    declare  avgsalary float;
    select avg(salary) into avgsalary from plsql;
    return avgsalary;
    end //
delimiter ; 

select avgsalaryfunction() as AVGSALARY;  --  call function 


-- function with parameter 
delimiter //
create definer = `root`@`localhost` function  `empaboveavgsalary`(threshold int )  returns float 
reads sql data
deterministic 
	begin 
    declare  empcount int;
    select count(*)  into empcount from plsql where salary>threshold;
    return empcount;
    end //
delimiter ;

select empaboveavgsalary(5000) as EMPABOVEAVG;



-- triggers-before and after
select * from triggeremp;

-- before trigger
delimiter //
create trigger beforeinserthrs
before insert on triggeremp
for each row
begin
	if new.workinghours < 0 then 
    set new.workinghours = 0;
    end if;
end; // delimiter ;

insert into triggeremp values(7,'om','programmer','2024-10-04',-1);
select * from triggeremp;  

-- after trigger
select count(*) from triggeremp; 
create table empcount(totalemp int default 7);
insert into empcount values(7);
select * from empcount;

delimiter //
create trigger afterinsertemp
after insert on triggeremp
for each row
begin
	update empcount set totalemp= totalemp+1;
end; // delimiter ;

SET SQL_SAFE_UPDATES=0; 
insert into triggeremp values(8,'kk','programmer','2024-10-04',11);
insert into triggeremp values(9,'gg','python','2024-10-04',12);

show triggers;
drop trigger students.afterinsertemp;





