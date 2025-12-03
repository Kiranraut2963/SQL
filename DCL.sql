--  by using dcl we can control acces and privilages to database  objects like tables ,views ,procedures,for users and roles
--  we can giev the privilage of select -> it can allow reading data from table or view
-- insert-> it can allow adddinf new rows to table
-- update-> it allow changing existing data 
-- delete-> it can allow removing rows from a table 
-- all privilages -> it can grand all the above once 
-- execute-> it can allow executing stired procedures ir fubctions
-- alter -> it can allow alterunng table structure 
-- create --> it can allow creating a new table ,views or ither db objects
-- drop -> it can allow drioing tables or other objects 
-- index-> it can allow creating or droping indexes
-- grand option -> it can allow the user to grand privilages to other users 
-- referances-> it can allow creating foreign referencing a table 


-- IMPORTANT LOCALHOST INSTANCE IS MAIN USER AND WE CREATED NEW USER AS newuser1 and we gave permissions to that new user form the main 
--  main user 
create table dcldata( id int ,name varchar(20),salary decimal(10,2));
insert into dcldata values(1,'kiran',2000),(2,'gaurav',3000),(3,'yash',3000);
select * from dcldata;


grant create user on *.* to 'root'@'localhost' with grant option; -- to create user we run this 

CREATE user 'newuser1'@'localhost' identified by 'newuser1'; -- we created user here 
grant select,insert on students.dcldata to 'newuser1'@'localhost'; -- here we grand acces now we will be able to see the students database
-- of this main user in newuser1 which is new user created and now we can do select and insert queries 
--  we inserted and run good in newuser1 now see next

revoke insert on students.dcldata from 'newuser1'@'localhost'  -- here we now remove the insert right now if we try to insetr in newuser1 
-- it will give errer



