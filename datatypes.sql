-- number=> int, decimal
-- tinyint, smallest ,mediumint , bigint 
-- 1 byte , 2 byte ,3 byte, 4 byte , 8 byte
-- 1 byte = 8 bit 2**8=> 256 (128-127)
use regex3;
create table yash1(salary tinyint);

insert into yash1 values (127);
insert into yash1 values (128);

create table yash2(salary float, price double );
insert into yash2 values (100.6781241, 100.6781241);
select * from yash1;

-- string values char vs varchar()
-- fixed size characters 
-- variable length character 

-- varchar and char 
-- varchar is dataype => string/ character values , variable length character=> truncatwe all the wildspace acc to size of column 
-- char => character but of fix length of character +> will truncatte all the wildspace from last 
create table yash3(name varchar(20) , gender char (10));
insert into yash3 values('tushar','male'),('aman', 'male'),('ot','female');
insert into yash3 values('raj        ','male       ');

select * from yash3;
select *, length(name), length(gender) from yash3;
 
 -- DDL statment (Data Definition Language)
 -- create (table)
 -- drop , truncate , alter 
 
 create table raj2343(col int);
 
 -- create a table using select (CTAS)
 create table actor_cp as 
 select first_name as fname, last_name from sakila.actor
 where actor_id between 10 and 14;
 
 select * from actor_cp;
drop table actor_cp; -- table structure and data both are deleted
select * from actor_cp;

-- alter 
alter table actor_cp add column (salary int);

alter table actor_cp add constraint new_key primary key(fname);
alter table actor_cp drop column last ; -- column drop 

alter table actor_cp rename column salary to newsalary ; -- change column name
desc actor_cp;

select * from actor_cp;

-- dml statment 
-- insert 
-- update 
set sql_safe_updates = 0;
update actor_cp set newsalary=900;





