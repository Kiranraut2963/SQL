-- constrains
-- check (age>20)

create table const1 (userid int AUTO_INCREMENT Primary key , username varchar(50), useremail varchar(50) unique , usermobile int not null ,useradd varchar(50) default 'Pune');
insert into const1 values
(1,'Kiran','k@gmail.com', 1236547899 ,'Nashik'),
('2','Gaurav','g@gmail.com', 1236547898,null ),
('3','Yash','y@gmail.com', 1236547897 ,'Kdk'),
('4','Sai','s@gmail.com', 1236547896 ,'Chandwad'),
('5','Yuvraj','p@gmail.com', 1236547895 ,'Mumbai'),
('6','Sakshi','b@gmail.com', 1236547894 ,null);

select * from const1;  
update const1 set useradd= 'Pune' where userid=2;
update const1 set useradd= 'Pune' where userid=6;
delete from const1 where userid=null; 

-- select count(userid) from const1;
-- create user ,prouduct,order and give p key to user product and same as f key to orders;

-- check contraint
create table eorders( orderid int primary key ,orderplace varchar(50), price int check(price>100));
insert into eorders  values
(1,'Pune',400);
insert into eorders  values
(2,'Pune',200); 

create table autoinc(id int auto_increment primary key ,name varchar(20));
insert into autoinc values(1,'Kiran');
insert into autoinc values('Kiran');
insert into autoinc values(1,'Kiran');
insert into autoinc (name) values("yash"),("sai"),("yuvraj"),("sakshi");

select * from autoinc;

























