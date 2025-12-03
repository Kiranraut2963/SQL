--  alter table 
--  tod o modification in existing table for example rename ,add ,del cols
-- this cammmadn is used do modify structur of an existing table to add a col,del a col. rename a col or table ,
-- change cols datataype or add constraints

-- use customer;
-- select * from customerinfo;

-- to add single col
-- alter table customerinfo add joiningdate date;

-- to add multiple cols
-- alter table customerinfo add(Cource varchar(50),Duration int);

-- alter table customerinfo rename column location to loc;

-- rename table 
-- rename table customerinfo to Studinfo;

-- add col to perticular position i.s not in last
-- alter table Studinfo add  emailid varchar(50) after name;
-- alter table Studinfo add fee int first;

-- droop col
-- alter table Studinfo drop column fee;

-- modify col datatype
-- alter table Studinfo modify Duration decimal (10,2); 

-- update -set

select * from Studinfo; 
-- WE have to change safe mode to 0 from 1 ;1 is defalut values
SET SQL_SAFE_UPDATES=0; 
-- WHERE condition is must bz if not it will updarte all records
-- 










