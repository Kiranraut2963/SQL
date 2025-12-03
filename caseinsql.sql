-- case
select * from employees;

select first_name,
case
	when salary >=50000 then "A"
    when salary >=40000 and salary <50000 then "B"
    when salary <40000 then "C"
end  as Grade from employees;

select * ,
case 
	when job_title="HR Manager" then salary+10
    when job_title ="HR Executive" then salary+100
    when job_title='Sales Executive' then salary+200
end as bonus from employees;


create table students1 (rollno int ,stdname varchar(50),presentdays int );
insert into students1 values(1,'Kiran',95),(2,'Gaurav',100),(3,'Yash',85),(4,'Sai',77),(5,'Yuvraj',75);

select * ,
case 
	when presentdays>90 then "A-Excellent"
    when presentdays >80 and presentdays< 90 then "B-Good"
    when presentdays >70 and presentdays<80 then "C-Better"
end as Grade from students1;


create table emp (empid int ,emoname varchar(50),salary int);
insert into emp values(1,'Kiran',10),(2,'Gaurav',7),(3,'Yash',3),(4,'Sai',5),(5,'Yuvraj',2);

select * from emp;

select *,
case 
	when salary>=10 then "30%"
    when salary>=5 and salary<10 then "20%"
    when salary <5 then "10%"
end as Tax_Rates from emp;

create table prod (id int ,pcategory varchar(50),price int);
insert into prod values(1,'Electronics',10000),(2,'Electronics',8000),(3,'Clothing',5000),(4,'Electronics',20000),(5,'food',500);
select * from prod;

select *,
case 
	when pcategory='Electronics' and price>=10000 then "10% Discount"
    when pcategory ="Clothing" then "5 % Discount"
    else "No Discount"
end as Discount from prod;