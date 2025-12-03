-- commit , rollback ,savepoint tcl queries
create table bankacc (id int ,cname varchar(50),balance int);
insert into bankacc values(101,'Kiran',1000),(102,'Gaurav',2000),(103,'yash',3000),(104,'Sai',4000); 

SET SQL_SAFE_UPDATES=0; 

start transaction;
update bankacc set balance=balance-500 where id=101;
savepoint abc;
update bankacc set balance=balance+500 where id=102;

rollback to abc;

commit;
 
select * from bankacc; 

