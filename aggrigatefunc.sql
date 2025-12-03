-- aggregate functions 
-- max() ,min(),avg(),sum(), count()
-- 1 it performs the calculations on  a set of values and returns a single values
-- 2 they are commenly used with groupby claue and groupby and are essedntial in data summarizationn ,reportting and annalysis
-- 3 agg func ignores null values except count func 

-- DISTINCT KEYWORD
-- SET sql_safe_update=0;
-- use students;
-- select * from 50_startups;
-- delete from 50_startups;
-- select * from 50_startups;


-- delete and truncate 
-- we can restore data after delete but we cant restore data by inplemention truncate operation
-- delete from 50_startups where state in('new york','california');