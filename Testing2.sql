-- NOT NULL
-- Any column that is set to NOT NULL cannot be empty
-- During INSERT operation you must provide the data for that column

create table users(
    id int,
    name varchar(50) NOT NULL, -- Enforces the data entry
    email varchar(50) NOT NULL
);


insert into users values(1,'Alice');  -- Works
insert into users(id) values(2);  -- Error since name shouldn't be NULL

select * from users;

desc users;

drop table users;

-- UNIQUE 
-- Doesn't let you store same value twice under single column

create table customers(
       id int,
       name varchar(50) NOT NULL,
       email varchar(100) NOT NULL
);

insert into customers values(1,'Alice','alice@gmail.com');
insert into customers values(2,'Bob','alice@gmail.com');

select * from customers;

create table customers(
       id int,
       name varchar(50) NOT NULL,
       email varchar(100) NOT NULL UNIQUE
);

insert into customers values(1,'Alice','alice@gmail.com'); -- works
insert into customers values(2,'Bob','alice@gmail.com'); -- Error because email is not unique

select * from customers;

-- CHECK
-- It will check the given data with specified condition
-- And only let's you proceed if the data obey that condition
-- during insert and update operations


create table students(
     roll_no int,
     name varchar(50),
     age int CHECK (age > 17 and age < 100)
);

insert into students values(2,'Bob',25);  -- Works
insert into students values(1,'Alice',-7); -- Fails
insert into students values(3,'Charlie',117); -- Fails

select * from students;

-- DEFAULT --> DEFAULT is not constraint
-- Ensures the data integrity by filling rows with DEFAULT value provided

CREATE TABLE cities (
     name VARCHAR(50),
     population INT DEFAULT 0
);

INSERT INTO cities (name) VALUES ('Mumbai');  -- Population defaults to 0
INSERT INTO cities VALUES('Tokyo' , 100000);

select * from cities;

-- PRIMARY KEY
-- Primary key something that uniquely identifies the entire record
-- Mostly Primary keys are IDS because they will be unique
-- Only one column in your table can be PRIMARY KEY
-- PRIMARY KEY (NOT NULL + UNIQUE)

create table employees(
     id int PRIMARY KEY,  -- NOT NULL + UNIQUE
     name VARCHAR(50) NOT NULL,
     email VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO employee VALUES (1,'Pavan','pavan@technicalhub.io');  -- Works
INSERT INTO employee VALUES(1,'Kiran','kiran@technicalhub.io');   -- Fails
INSERT INTO employee (name,email) VALUES ('RAJESH','rajesh@technicalhub.io');  -- Fails


-- FOREIGN KEY
-- In-line foreign key
-- Out-of-line foreign key
-- A column that being referenced in another table (foreign key) must be atleast UNIQUE
create table trainer (
      id int primary key,
      name varchar(50) NOT NULL,
      email varchar(50) NOT NULL UNIQUE,
      salary int NOT NULL
);

insert into trainer values(4348,'Alice','alice@gmail.com',50000);
insert into trainer values(4359,'Bob','bob@gmail.com',80000);

select * from trainer;


-- In-line FOREIGN KEY
-- child_tab_col_name datatype REFERENCES parent_tab(col_name)

-- Out-of-line FOREIGN KEY

-- FOREIGN KEY (child_tab_col_name) REFERENCES parent_tab(col_name)

create table courses(
      id int PRIMARY KEY,
      name varchar(50) NOT NULL,
      price int NOT NULL,
      trainer_id int REFERENCES trainer(id)  -- In-line foreign key
);



insert into courses values (474,'C',6000,4348);
insert into courses values (465,'JAVA',7000,4359);
insert into courses values (974,'APEX',15000,5174);  -- Error becoz no trainer with id 5174

select * from trainer;

select * from courses;



create table faculty (
     id int PRIMARY KEY,
     name varchar(50) NOT NULL,
     salary int check (salary >= 0)
);

insert into faculty values (1,'abc',50000);
insert into faculty values (2,'pqr',80000);
insert into faculty values (3,'xyz',100000);

select * from faculty;

create table subject (
     id int UNIQUE,
     name varchar(50) NOT NULL,
     credits int default 0,
     faculty_id int REFERENCES faculty(id)
);

insert into subject values (1,'Maths',2,3);
insert into subject values (2,'Physics',4,2);
insert into subject values (3,'Chemistry',1,1);

select * from subject;





-- DDL --> Data Definition Languages
-- CARD-T
-- CREATE
-- ALTER : Created a table called employee
-- CREATE TABLE employee (
--        id int,
--        name varchar(50)
-- );
--   ALTER + ADD : When you want to add a new column or group of new columns to the existing table
--                 Adding a new column
--                 ALTER TABLE table_name ADD(column_name,datatype)
--                 ALTER TABLE table_name ADD(col1 dt1,col2 dt2)

--                 To add a constraint
--                 ADD CONSTRAINT constraint_name CONSTRAINT_TYPE(col)


--   ALTER + MODIFY : Used to change the properties of a particular column
--                    ALTER TABLE table_name MODIFY(col NOT NULL)


--   ALTER + DROP   : Drop a column or drop a constraint
--                    ALTER TABLE table_name DROP COLUMN col_name
--                    ALTER TABLE table_name DROP CONSTRAINT constraint_name


--   ALTER + RENAME : RENAME on column / RENAME on table
--                    ALTER TABLE table_name RENAME COLUMN old_col_name TO new_col_name
--                    ALTER TABLE RENAME old_table_name TO new_table_name


--   ALTER + SET
--   ALTER + ENABLE/DISABLE
-- RENAME
-- DROP
-- TRUNCATE


-- DML --> Data Manipulation Languages
-- select *
-- insert

create table employee (
       id int,
       name varchar(50)
);

--   ALTER + ADD

alter table employee add(age int);
alter table employee
add(salary int,email varchar(50));

-- alter table employee add(age int check (age > 18));
-- alter table employee
-- add(salary int NOT NULL,email varchar(50));

--   ALTER + MODIFY

alter table employee
modify (name NOT NULL);

alter table employee 
modify (age default 0);

alter table employee
modify (name varchar(100));

alter table employee
modify (id primary key);

-- ALTER + DROP (column)

alter table employee
drop column age;

-- Commercial version : to drop more columns


-- ALTER + DROP (constraint) 

--create table student(       Not a good practice
--      id int primary key, 
--      name varchar(50) NOT NULL,
--      email varchar(100) NOT NULL UNIQUE,
--      age int CHECK (age > 18)
--);

-- OUT-OF LINE constraints

create table student(
      id int,
      name varchar(50) NOT NULL,
      email varchar(100) NOT NULL,
      age int,
      constraint stu_pk primary key(id),
      constraint uq_mail unique (email),
      constraint age_ck check (age > 18)
);

-- NOT NULL is the only in-line constraint

alter table student
modify (name NULL);

alter table student
drop constraint uq_mail;



drop table students;
drop table customers;




CREATE TABLE students(
    id INT,
    name VARCHAR(20)
);

CREATE TABLE customers(
    id INT,
    name VARCHAR(20),
    email VARCHAR(50)
);

CREATE TABLE items(
    id int,
    name varchar(50),
    price int
);

-- 1)

alter table students
add (age int);

-- 2)

alter table students
add (branch varchar(50),college varchar(50));

-- 3) 

alter table students
modify (name NOT NULL);

-- 4)

alter table customers
modify (name varchar(50));

-- 5)

alter table customers
add (digi_wallet int default 0);

-- 6)

alter table students
modify (age check(age > 18));

-- 7)

alter table customers
add constraint uq_mail unique(email);

-- 8)

alter table students
rename column branch to department;

-- 9)

alter table students
drop column college;

-- 10)

alter table items
add (customer_id int);

-- 11)

alter table customers
modify (id primary key);

alter table items
add constraint customer_fk foreign key (customer_id) references customers(id);


--  CREATE ALTER 
--  SELECT INSERT UPDATE

--  Creating table with id being generated by sql


create table student(
    id int primary key, -- (UNIQUE+NOT NULL)
    name varchar(50)
);

insert into student (name) values('alice'); -- Error id can't be null

-- identity --> Default starts from 1 and increments by 1 (Works on any int datatype)
-- In table, One column can have IDENTITY type

create table student(
    id int generated as identity primary key, -- (UNIQUE+NOT NULL)
    -- id int generated as identity (start with 500 increment by 3) primary key  CUSTOMIZE IDENTITY
    name varchar(50)
);

insert into student (name) values('alice'); -- Works id is generated by sql

select * from student;


-- date : A predefined data type in SQL
-- varchar(50) : DD-MM-YYYY



create table employee(
     id int primary key,
     name varchar(50),
     date_of_joining date
);


insert into employee values('1','Alice','21-07-2023');

-- NLS_DATE_FORMAT (YYYY-MM-DD , DD-MM-YYYY,DD-MON-RR)  NLS : Natural Language Support
-- Commmand to check current NLS_DATE_FORMAT

select value 
from nls_session_parameters
where parameter = 'NLS_DATE_FORMAT';


insert into employee values('1','Alice','21-JUL-23');

-- Using TO_DATE ('date','format')  -- Safest way

insert into employee values('2','Alice',TO_DATE('2022-21-12','YYYY-DD-MM')); -- But it prints in the NLS FORMAT only

-- Altering the session such that the nls date format is something you want
-- DD-MON-RR --> DD-MM-YYYY

alter session set nls_date_format = 'DD-MM-YYYY';  -- Now it prints in the altered format

insert into employee values('3','Alice','17-09-2021');

create table student(
    id int primary key,
    name varchar(50),
    dob date
);

insert into student values(1,'Tulasi','03-02-2005');

insert into student values(2,'Surekha',TO_DATE('2005-12-27','YYYY-MM-DD')); -- Prints in the same nls format

select * from student;

-- Different ways of writing select query

-- select all --> select * from student
-- select specific coumns (col1,col2 ....)  --> select id,name,age from student
-- select col,col2,derived_column
-- select id,name,age, age+5 from student;
-- alias names 
-- select id,name,age,age+5 as new_age from student;
-- select + where (Filtering of rows)
-- select id,age,name from student where age > 19;
-- select id,age,name,branch from student where age > 19 and branch = 'ECE';
-- select id,age,name,branch from student where branch = 'IT' or branch = 'CSE';
-- CASE --> if - else
-- branch --> branch code

select id,name,branch,
   CASE
       WHEN branch = 'CSE' THEN '05'
       WHEN branch = 'ECE' THEN '04'
       WHEN branch = 'AIML' THEN '42'
       WHEN branch = 'IT' THEN '12'
       ELSE 'Unknown'
   END as branch_code
from student;

drop table employee;

CREATE TABLE employee (
    id NUMBER(5) PRIMARY KEY,
    name VARCHAR2(50),
    age INT,
    gender VARCHAR2(10),
    department VARCHAR2(20),
    salary INT,
    date_of_joining DATE,
    email VARCHAR2(100)
);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (1, 'John Doe', 29, 'Male', 'HR', 55000, TO_DATE('2021-04-15', 'YYYY-MM-DD'), 'john.doe@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (2, 'Jane Smith', 34, 'Female', 'SW', 62000, TO_DATE('2019-03-12', 'YYYY-MM-DD'), 'jane.smith@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (3, 'Sam Williams', NULL, NULL, 'Operations', 73000, TO_DATE('2020-06-25', 'YYYY-MM-DD'), 'sam.williams@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (4, 'Emily Brown', 30, 'Female', 'Testing', 67000, TO_DATE('2018-07-10', 'YYYY-MM-DD'), 'emily.brown@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (5, 'David Johnson', 32, NULL, 'HR', 75000, TO_DATE('2021-01-18', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (6, 'Sarah Lee', 27, 'Female', 'SW', 54000, TO_DATE('2022-09-05', 'YYYY-MM-DD'), 'sarah.lee@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (7, 'Michael Davis', NULL, NULL, 'Operations', 82000, TO_DATE('2018-12-20', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (8, 'Olivia Wilson', 25, 'Female', 'Testing', 66000, TO_DATE('2020-07-15', 'YYYY-MM-DD'), 'olivia.wilson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (9, 'James Martinez', 40, 'Male', NULL, 59000, TO_DATE('2015-01-05', 'YYYY-MM-DD'), 'james.martinez@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (10, 'Sophia Taylor', 26, 'Female', 'SW', 70000, TO_DATE('2021-03-09', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (11, 'William Anderson', 33, 'Male', 'Operations', NULL, TO_DATE('2021-06-18', 'YYYY-MM-DD'), 'william.anderson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (12, 'Lucas Thomas', 29, 'Male', 'Testing', 63000, TO_DATE('2020-02-25', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (13, 'Amelia Garcia', 31, 'Female', 'HR', 50000, TO_DATE('2019-11-05', 'YYYY-MM-DD'), 'amelia.garcia@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (14, 'Ethan White', 35, 'Male', NULL, NULL, TO_DATE('2020-03-25', 'YYYY-MM-DD'), 'ethan.white@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (15, 'Isabella Martinez', 32, 'Female', 'Testing', 64000, TO_DATE('2020-08-30', 'YYYY-MM-DD'), 'isabella.martinez@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (16, 'Daniel Lee', 28, 'Male', NULL, NULL, TO_DATE('2022-05-17', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (17, 'Charlotte Harris', 31, 'Female', 'Operations', 56000, NULL, 'charlotte.harris@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (18, 'Henry Clark', 40, 'Male', 'HR', 80000, TO_DATE('2020-03-25', 'YYYY-MM-DD'), 'henry.clark@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (19, 'Mia Young', 26, 'Female', 'SW', 60000, TO_DATE('2022-11-10', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (20, 'Jacob Scott', 37, 'Male', 'Testing', 71000, TO_DATE('2018-04-05', 'YYYY-MM-DD'), 'jacob.scott@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (21, 'Ella Adams', 27, 'Female', NULL, 54000, TO_DATE('2022-07-19', 'YYYY-MM-DD'), 'ella.adams@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (22, 'Aiden Robinson', 30, 'Male', 'SW', NULL, TO_DATE('2021-02-28', 'YYYY-MM-DD'), 'aiden.robinson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (23, 'Lily Carter', 33, NULL, 'Operations', 75000, NULL, 'lily.carter@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (24, 'Benjamin Lewis', 37, NULL, 'Testing', 69000, TO_DATE('2020-09-10', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (25, 'Chloe Walker', 31, 'Female', 'HR', 64000, TO_DATE('2019-04-22', 'YYYY-MM-DD'), 'chloe.walker@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (26, 'Matthew Hall', NULL, NULL, 'SW', 72000, NULL, 'matthew.hall@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (27, 'Charlotte King', 32, 'Female', 'Operations', 78000, TO_DATE('2021-11-30', 'YYYY-MM-DD'), 'charlotte.king@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (28, 'Elijah Allen', 26, 'Male', 'HR', 58000, TO_DATE('2021-02-01', 'YYYY-MM-DD'), 'elijah.allen@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (29, 'Zoe Wright', 29, 'Female', 'Testing', 71000, TO_DATE('2020-09-14', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (30, 'Alexander Green', 41, 'Male', 'SW', 83000, NULL, 'alexander.green@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (31, 'Ava Mitchell', 26, 'Female', 'HR', 57000, TO_DATE('2022-08-19', 'YYYY-MM-DD'), 'ava.mitchell@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (32, 'Oliver Martin', NULL, 'Male', 'SW', 66000, TO_DATE('2021-01-11', 'YYYY-MM-DD'), 'oliver.martin@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (33, 'Amos Turner', 28, 'Male', NULL, NULL, TO_DATE('2022-04-22', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (34, 'Ruby Harris', 30, 'Female', 'Testing', 71000, NULL, 'ruby.harris@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (35, 'Jack Carter', NULL, 'Male', 'SW', 75000, TO_DATE('2021-03-17', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (36, 'Liam Allen', 37, 'Male', 'Operations', 73000, TO_DATE('2022-07-10', 'YYYY-MM-DD'), 'liam.allen@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (37, 'Sophie Hill', 30, 'Female', 'HR', 56000, TO_DATE('2019-10-03', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (38, 'Charlie Scott', 29, 'Male', 'SW', 68000, TO_DATE('2021-05-09', 'YYYY-MM-DD'), 'charlie.scott@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (39, 'Alice Young', 32, 'Female', 'Testing', NULL, TO_DATE('2020-12-25', 'YYYY-MM-DD'), 'alice.young@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (40, 'Daniel Young', 35, 'Male', 'Operations', 70000, TO_DATE('2021-11-11', 'YYYY-MM-DD'), 'daniel.young@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (41, 'Megan Mitchell', 28, 'Female', NULL, 55000, TO_DATE('2022-06-15', 'YYYY-MM-DD'), 'megan.mitchell@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (42, 'Lucas Rodriguez', 30, 'Male', NULL, 80000, TO_DATE('2021-01-20', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (43, 'Sophia Hernandez', 33, 'Female', 'HR', 75000, NULL, 'sophia.hernandez@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (44, 'Evan Moore', 40, 'Male', 'Operations', 85000, TO_DATE('2018-09-21', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (45, 'Mason King', 35, 'Male', 'Testing', 67000, TO_DATE('2020-04-10', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (46, 'Jack Taylor', NULL, 'Male', NULL, 60000, NULL, 'jack.taylor@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (47, 'Grace Brown', 34, 'Female', 'SW', 69000, TO_DATE('2019-06-08', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (48, 'Benjamin Green', 38, NULL, 'Testing', 72000, TO_DATE('2021-02-10', 'YYYY-MM-DD'), 'benjamin.green@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (49, 'Mia Robinson', NULL, 'Female', 'HR', 71000, NULL, 'mia.robinson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (50, 'Noah Wright', 31, 'Male', 'Operations', NULL, TO_DATE('2020-08-23', 'YYYY-MM-DD'), 'noah.wright@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (51, 'Lucas Walker', 29, 'Male', 'HR', 35000, TO_DATE('2021-11-05', 'YYYY-MM-DD'), 'lucas.walker@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (52, 'Megan Clark', 33, 'Female', 'Operations', 50000, TO_DATE('2019-02-15', 'YYYY-MM-DD'), 'megan.clark@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (53, 'James Turner', 40, 'Male', 'Testing', 55000, TO_DATE('2015-07-25', 'YYYY-MM-DD'), 'james.turner@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (54, 'Ava Martinez', 26, 'Female', 'SW', 48000, TO_DATE('2020-01-20', 'YYYY-MM-DD'), 'ava.martinez@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (55, 'Liam Johnson', 38, 'Male', NULL, 60000, TO_DATE('2022-08-05', 'YYYY-MM-DD'), 'liam.johnson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (56, 'Olivia Wright', 32, 'Female', 'HR', 42000, TO_DATE('2020-09-15', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (57, 'Mason Lee', 26, NULL, 'Operations', 35000, TO_DATE('2021-06-12', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (58, 'Sophia Young', 29, 'Female', 'SW', 55000, TO_DATE('2017-05-30', 'YYYY-MM-DD'), 'sophia.young@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (59, 'Jacob Wilson', 34, 'Male', 'HR', 50000, TO_DATE('2020-01-10', 'YYYY-MM-DD'), 'jacob.wilson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (60, 'Chloe Scott', 33, 'Female', 'Testing', 45000, TO_DATE('2021-02-25', 'YYYY-MM-DD'), 'chloe.scott@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (61, 'William Harris', 38, 'Male', NULL, 75000, TO_DATE('2016-06-17', 'YYYY-MM-DD'), 'william.harris@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (62, 'Amelia Moore', 30, 'Female', 'Operations', 55000, TO_DATE('2019-03-30', 'YYYY-MM-DD'), 'amelia.moore@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (63, 'Henry Green', 35, 'Male', 'SW', 70000, TO_DATE('2018-11-22', 'YYYY-MM-DD'), 'henry.green@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (64, 'Lily Adams', 29, NULL, 'HR', 41000, TO_DATE('2020-12-04', 'YYYY-MM-DD'), 'lily.adams@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (65, 'Noah Carter', 41, 'Male', 'Testing', 60000, TO_DATE('2015-09-12', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (66, 'Amos King', 27, 'Male', 'Operations', 50000, TO_DATE('2021-07-29', 'YYYY-MM-DD'), 'amos.king@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (67, 'Zoe Evans', 32, 'Female', 'SW', 65000, TO_DATE('2021-02-13', 'YYYY-MM-DD'), 'zoe.evans@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (68, 'Jacob Thomas', 28, 'Male', 'HR', 48000, TO_DATE('2021-06-06', 'YYYY-MM-DD'), 'jacob.thomas@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (69, 'Mia Jackson', 30, 'Female', 'Operations', 52000, TO_DATE('2022-02-10', 'YYYY-MM-DD'), 'mia.jackson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (70, 'Jack Davis', 36, 'Male', 'Testing', 35000, TO_DATE('2014-08-22', 'YYYY-MM-DD'), 'jack.davis@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (71, 'Ava Robinson', 27, 'Female', 'SW', 62000, TO_DATE('2021-10-19', 'YYYY-MM-DD'), 'ava.robinson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (72, 'Benjamin Walker', 40, 'Male', 'Operations', 68000, TO_DATE('2019-11-07', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (73, 'Chloe Lee', 31, 'Female', 'HR', 56000, TO_DATE('2018-12-11', 'YYYY-MM-DD'), 'chloe.lee@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (74, 'Sophie Scott', 32, 'Female', 'Testing', 49000, TO_DATE('2020-03-01', 'YYYY-MM-DD'), 'sophie.scott@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (75, 'Oliver Wilson', 33, 'Male', 'Operations', 63000, TO_DATE('2021-08-24', 'YYYY-MM-DD'), 'oliver.wilson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (76, 'Aiden Green', 30, NULL, 'HR', 47000, TO_DATE('2022-10-01', 'YYYY-MM-DD'), 'aiden.green@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (77, 'Emma Thomas', 29, 'Female', 'Testing', 50000, TO_DATE('2019-05-30', 'YYYY-MM-DD'), 'emma.thomas@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (78, 'Lucas Robinson', 30, 'Male', 'SW', 55000, TO_DATE('2022-03-18', 'YYYY-MM-DD'), 'lucas.robinson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (79, 'Elijah White', 32, 'Male', 'HR', 49000, TO_DATE('2021-09-10', 'YYYY-MM-DD'), 'elijah.white@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (80, 'Oliver Harris', 28, 'Male', 'Operations', 55000, TO_DATE('2018-05-20', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (81, 'Emily Walker', 35, 'Female', 'Testing', 60000, TO_DATE('2020-06-01', 'YYYY-MM-DD'), 'emily.walker@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (82, 'Joshua Evans', 27, 'Male', 'SW', 58000, TO_DATE('2021-04-04', 'YYYY-MM-DD'), 'joshua.evans@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (83, 'Isabella Lee', 28, 'Female', 'Operations', 45000, TO_DATE('2022-11-30', 'YYYY-MM-DD'), 'isabella.lee@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (84, 'Zoe Walker', 31, 'Female', 'Testing', 62000, TO_DATE('2021-01-12', 'YYYY-MM-DD'), 'zoe.walker@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (85, 'Jack Harris', 40, 'Male', 'SW', 72000, TO_DATE('2015-04-20', 'YYYY-MM-DD'), 'jack.harris@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (86, 'Emily Mitchell', 29, 'Female', 'Operations', 53000, TO_DATE('2019-09-11', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (87, 'Ava Wilson', 35, 'Female', 'Testing', 65000, TO_DATE('2020-04-16', 'YYYY-MM-DD'), 'ava.wilson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (88, 'Jacob Lewis', 33, 'Male', 'HR', 54000, TO_DATE('2021-05-15', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (89, 'Emma Turner', 36, 'Female', 'Operations', 69000, TO_DATE('2020-03-01', 'YYYY-MM-DD'), 'emma.turner@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (90, 'Ethan Scott', 28, 'Male', 'SW', 55000, TO_DATE('2021-07-12', 'YYYY-MM-DD'), 'ethan.scott@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (91, 'Charlotte Anderson', 29, 'Female', 'HR', 35000, TO_DATE('2022-05-12', 'YYYY-MM-DD'), 'charlotte.anderson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (92, 'Liam Carter', 35, 'Male', 'SW', 48000, TO_DATE('2020-10-01', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (93, 'Mason Harris', 40, 'Male', 'Testing', 62000, TO_DATE('2018-04-15', 'YYYY-MM-DD'), 'mason.harris@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (94, 'Olivia Wilson', 30, 'Female', 'Operations', 53000, TO_DATE('2019-02-25', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (95, 'Benjamin Walker', 28, 'Male', 'SW', 47000, TO_DATE('2021-07-05', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (96, 'Sophia Lee', 33, 'Female', 'HR', 42000, TO_DATE('2019-11-13', 'YYYY-MM-DD'), 'sophia.lee@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (97, 'Lucas Evans', 30, NULL, 'Testing', 52000, TO_DATE('2021-06-22', 'YYYY-MM-DD'), 'lucas.evans@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (98, 'Lily Green', 34, 'Female', 'Operations', 65000, TO_DATE('2017-08-30', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (99, 'Henry Scott', 31, 'Male', 'Testing', 54000, TO_DATE('2020-03-17', 'YYYY-MM-DD'), 'henry.scott@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (100, 'Chloe Brown', 27, 'Female', 'HR', 48000, TO_DATE('2021-05-10', 'YYYY-MM-DD'), 'chloe.brown@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (101, 'James Johnson', 38, 'Male', 'SW', 70000, TO_DATE('2015-09-18', 'YYYY-MM-DD'), 'james.johnson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (102, 'Ava Robinson', 30, NULL, 'Testing', 46000, TO_DATE('2020-02-03', 'YYYY-MM-DD'), 'ava.robinson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (103, 'Elijah Turner', 35, 'Male', 'Operations', 55000, TO_DATE('2021-08-09', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (104, 'Isabella Martinez', 32, 'Female', 'HR', 53000, TO_DATE('2021-06-22', 'YYYY-MM-DD'), 'isabella.martinez@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (105, 'Oliver Thomas', 27, 'Male', 'SW', 58000, TO_DATE('2019-01-25', 'YYYY-MM-DD'), 'oliver.thomas@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (106, 'Sophia Wilson', 33, 'Female', NULL, 52000, TO_DATE('2018-11-10', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (107, 'Aiden Clark', 29, NULL, 'Operations', 39000, TO_DATE('2019-07-19', 'YYYY-MM-DD'), 'aiden.clark@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (108, 'Madison Wright', 32, 'Female', 'HR', 48000, TO_DATE('2021-09-04', 'YYYY-MM-DD'), 'madison.wright@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (109, 'Samuel Rodriguez', 30, NULL, 'SW', 60000, TO_DATE('2020-12-13', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (110, 'Liam Davis', 34, 'Male', 'Testing', 48000, TO_DATE('2021-03-27', 'YYYY-MM-DD'), 'liam.davis@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (111, 'Ella Harris', 26, 'Female', 'Operations', 46000, TO_DATE('2021-01-15', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, date_of_joining, email) 
VALUES (112, 'Isaac Nelson', 40, 'Female', 'SW', TO_DATE('2017-05-22', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (113, 'Grace Martinez', 36, 'Female', 'HR', 61000, TO_DATE('2015-10-13', 'YYYY-MM-DD'), 'grace.martinez@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (114, 'Benjamin Carter', 28, NULL, 'Testing', 41000, TO_DATE('2020-08-11', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (115, 'Mia Robinson', 31, 'Female', 'HR', 58000, TO_DATE('2021-02-19', 'YYYY-MM-DD'), 'mia.robinson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (116, 'Joshua Lee', 29, 'Male', 'SW', 49000, TO_DATE('2019-07-30', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (117, 'Chloe Davis', 27, 'Female', 'Operations', 45000, TO_DATE('2022-06-17', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (118, 'Jackson Harris', 33, 'Male', 'Testing', 50000, TO_DATE('2021-09-09', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (119, 'Zoey Miller', 35, 'Female', NULL, 59000, TO_DATE('2018-12-01', 'YYYY-MM-DD'), 'zoey.miller@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (120, 'Nathan Moore', 32, NULL, 'SW', 62000, TO_DATE('2020-04-13', 'YYYY-MM-DD'), 'nathan.moore@example.com');

-- 1)

select id,name,date_of_joining from employee;

-- 2)

select name,age,salary,salary+25000 as new_salary from employee;

-- 3)

select name,department,gender
from employee
where department = 'HR';

-- 4)

select id,name,date_of_joining,department,gender
from employee
where gender = 'Female' and department = 'Operations';

-- 5)

select name,salary,department
from employee
where gender = 'Male' and (department = 'SW' or department = 'Testing') and salary > 50000;

-- 6)

select id,name,email,date_of_joining
from employee
where date_of_joining IS NULL;  -- IS or IS NOT

-- 7)

select * 
from employee
where department = 'SW' and date_of_joining > '01-01-2020';

-- 8) 

select id,name,email,department
from employee 
where email IS NULL and department IS NULL;

-- 9)

select id,name,gender,department,salary,date_of_joining
from employee
where gender = 'Male' and department = 'Operations' and salary <= 40000 and date_of_joining < '15-07-2021';

drop table employee;

-- 10)

select id,name,department,email
from employee
where gender = 'Female' and department = 'SW' and salary IS NULL;

-- select * from employee where id = 112;

-- 11)

select id,name,age,52-age as years_of_service_left
from employee
where age is not null;


select id,name,age,
case
  when age <= 30 then 30-age
  else -1 
end as years_of_service_left
from employee
where age is not null;

-- 12)

select id,name,salary,
case
    when salary >= 75000 then 'High Paid'
    when salary >= 50000 then 'Medium Paid'
    when salary < 50000 then 'Low Paid'
    else 'Cannot determine'
end as pay_bucket
from employee;

-- UPDATE is like ALTER to CREATE
-- Alter is used to change at the structure level
-- Update is used to change at the data level

update student
set age = 21;  -- Sets every one age to 21

update student
set age = 21
where id = 1;

-- update table_name
-- set
-- where

-- Updating nulls
-- Fill all nulls in email column
-- dummy@example.com

update student
set email = 'dummy@example.com'
where email is null;

-- email --> NOT NULL (Update with dummy then alter)
update student
set age = age+1;




-- 3)

-- 1)

update employee 
set age = 34
where id = 1;

select id,age 
from employee
where id = 1;

-- 2)

update employee
set department = 'SWE'
where department = 'SW';

select department,id
from employee;

-- 3)

update employee
set salary = salary+2000
where department = 'Operations' and salary < 40000;

select salary
from employee
where department = 'Operations';

-- 4)

update employee
set salary = 
    case 
        when department = 'HR' then salary+(salary*0.1)
        when department = 'SWE' then salary+(salary*0.2)
        when department = 'Operations' then salary+(salary*0.15)
        when department = 'Testing' then salary + (salary*0.08)
    end;

select id,salary,department from employee;
  
-- 5)
select id,age from employee where age is null;
update employee
set age = 21
where age is null;

select id,age from employee;

-- 6)

select id from employee where department = 'HR' and email is null;
update employee
set email = 'hr_dummy@example.com'
where department = 'HR' and email is null;

select id,email from employee where department = 'HR';


-- Clauses
-- Distinct
-- Fetch First
-- In / Not In
-- Order By
-- Aggregate Functions -- Max() , Min(), Sum(),
-- Group by

-- HR,Operations,SW,Testing
-- DISTINCT
-- Used to provide distinct values under a column

select department from employee;
select distinct department from employee;

-- Distinct age
select distinct age from employee;

-- Distinct can be applied on Multiple columns too
-- When applied on multiple columns it picks the distinct combinations of those columns also

-- HR 27
-- Testing 35
-- SW 35

select distinct department,age from employee;

-- Fetch First
-- Used to restrict the number of rows shown in result
-- Fetch First n rows only

select age from employee
fetch first 2 rows only;

-- In / Not In

select id,name,department
from employee
where department = 'HR' or department = 'SW';

select id,name,department
from employee
where department in ('HR','SW');

select id,name,salary
from employee
where salary not in (55000,50000,60000);

-- Order by
-- Used to sort the data in either ascending or descending order based on a column or multiple columns
-- Select id,name,age from employee order by age
-- The above query displays the records by performing a sorting on ascending order of age
-- Select col1,col2...from table_name order by column [Asc/Desc]
-- Sorting by default takes place in Ascending order
-- If you want to sort in descending order use DESC keyword explicitly
-- In Asc , nulls are sorted last
-- In Desc , nulls are sorted first

select id,name,age
from employee
order by age;

select id,name,salary
from employee
order by salary desc;

-- Order by using multiple columns
-- Use a multiple column to break the ties come from the use of previous columns

select id,name,age
from employee
order by age,name;

select id,name,age
from employee
order by age ASC,name DESC;

-- Order by can be done on a column that isn't being selected

select id,name,age
from employee
order by date_of_joining;

select id,name,salary
from employee
order by salary desc NULLS LAST;  -- In descending order nulls come first

select id,name,salary
from employee
order by salary asc NULLS FIRST; -- In ascending order nulls come last

-- Order + Where --> select from where order by

-- HR department sorted in descending order of age

select id,name,department,age
from employee
where department = 'HR'
order by age desc;

select id,name,department,age
from employee
where department = 'HR'
order by age desc,name; -- Using name[ASC] as tie-breaker




-- Aggregate Functions

 
-- Count() : Count the number of rows
-- Count(*) : Count all the rows in the table
-- Count(columnname) : Count of all the rows in that particular column that are having values. It ignores null (It won't count null)
-- Count() works on any data type

select count(*)
from employee;

-- Count() on a column

select count(age)
from employee;

-- Count + where

select count(salary)
from employee
where department = 'HR';


-- sum()
-- It can be applied on numeric types

select sum(age)
from employee;

select sum(age)
from employee
where department = 'Testing';

-- avg() 
-- Finds out the average of a column with numeric values only

select avg(salary)
from employee;

select avg(salary)
from employee
where department = 'Testing';


-- Max(),Min()
-- Numeric,Character and also Date

select max(age),max(name),max(date_of_joining)
from employee;

select min(age),min(name),min(date_of_joining)
from employee;

select min(age),min(name),min(date_of_joining)
from employee
where department = 'HR';





--    group by
--	• Basically used to divide data into-groups based on one column 
--	• Multiple column
--	• After grouping we can perform some aggreagation operations
--	• Every column used in select clause must be either a part of GROUP BY clause or used in AGGREGATE functions

select department, count(*)
from employee
group by department;

-- Find out max salary of each department

select department,max(salary),min(salary),round(avg(salary),2)
from employee
group by department;

-- Find out the sum of salaries based on age groups
select age,sum(salary)
from employee
group by age;

select department, count(department)
from employee
group by department
order by department;



-- Find out the average of salaries of all employees grouped by gender 
-- Arrange the result in descending order of averages

select gender,round(avg(salary),2)
from employee
group by gender
order by avg(salary) desc nulls last;

-- Using WHERE clause in a query that contains group by

-- select,from,where,group by
select department,count(*)
from employee
where date_of_joining > TO_DATE('01-01-2020','DD-MM-YYYY')
group by department;


select department,count(*) as emp_count
from employee
where date_of_joining > TO_DATE('01-01-2020','DD-MM-YYYY')
group by department
order by emp_count DESC;

-- HAVING CLAUSE
-- Having clause is used to apply filters on groups formed using group by

-- Select all departments with max salary > 80000

select department,max(salary)
from employee
group by department
having max(salary) > 80000;

-- All clauses in a single query
-- Correct Syntax : SELECT FROM WHERE GROUP BY HAVING ORDER BY

select department,count(*) as emp_count
from employee
where date_of_joining > TO_DATE('01-01-2020','DD-MM-YYYY')
group by department
having count(*) > 13
order by emp_count DESC;


-- GROUP BY using multiple columns
-- GROUP BY can be done on multiple columns to group together

-- AEC ACET ACOE
-- AEC + CSE + MALE , AEC + IT, 
-- ACET + IT , ACOE + IT

select department,age,count(*)  -- HR + 27
from employee
group by department,age;

select department,age,count(*)  -- HR + 27
from employee
group by department,age
order by department,age;

create table course(
    id int,
    name varchar(50),
    duration int,
    price int
);


create table student(
    id int,
    name varchar(50),
    college varchar(50),
    branch varchar(50),
    course_id int  --> which course student has joined
);


insert into course values(57,'C Programming',180,6000);
insert into course values(91,'JAVA',200,7000);
insert into course values(63,'Python',190,8000);

insert into student values(1,'Alice','AEC','CSE',57);
insert into student values(2,'Bob','ACET','IT',91);
insert into student values(3,'Charlie','ACOE','AIML',57);
insert into student values(4,'Danny','AEC','IT',47);

select *
from
student 
join
course
on (student.course_id = course.id);

select student.id,student.name,course.id,course.name
from
student 
join                        -- inner join <--> join
course
on (student.course_id = course.id);


-- To find out the length of the strings

select city,length(city)
from station;


-- Ordering based on lengths

select city,length(city)
from station
order by length(city);

-- To find out cities that start with 'a','e','i','o','u'


SELECT DISTINCT city
FROM station
WHERE city LIKE 'a%' 
   OR city LIKE 'e%' 
   OR city LIKE 'i%' 
   OR city LIKE 'o%' 
   OR city LIKE 'u%';



-- To find out cities that end with 'a','e','i','o','u'

SELECT DISTINCT city
FROM station
WHERE city LIKE '%a' 
   OR city LIKE '%e' 
   OR city LIKE '%i' 
   OR city LIKE '%o' 
   OR city LIKE '%u';

-- To find out cities that do not start with 'a','e','i','o','u'

select distinct city
from station
where city NOT LIKE 'a%' 
  and city NOT LIKE 'e%' 
  and city NOT LIKE 'i%' 
  and city NOT LIKE 'o%' 
  and city NOT LIKE 'u%';




-- 1. User can participate in more than one contest
-- 2. Contests can have multiple challenges
-- 3. User solves challenge

-- DROP TABLE users;
-- drop table contests;
-- drop table challenges cascade constraints;
-- drop table submissions cascade constraints;

CREATE TABLE users(
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    mail VARCHAR(100) NOT NULL
);

CREATE TABLE contests(
	id INT PRIMARY KEY,
	name VARCHAR(50),
	date_of_conduction DATE
);

CREATE TABLE challenges(
    id INT PRIMARY KEY,
    contest_id INT REFERENCES contests(id),
    name VARCHAR(50) NOT NULL,
    score INT NOT NULL
);
-- Associative Entity (M: N relationship)
CREATE TABLE submissions(
    id INT PRIMARY KEY,
    challenge_id INT REFERENCES challenges(id),
    user_id INT REFERENCES users(id),
    contest_id INT REFERENCES contests(id),
    submitted_on DATE,
    result_ INT
);

INSERT INTO users (id, name, mail) VALUES (1, 'Alice', 'alice@example.com');
INSERT INTO users (id, name, mail) VALUES (2, 'Bob', 'bob@example.com');
INSERT INTO users (id, name, mail) VALUES (3, 'Charlie', 'charlie@example.com');
INSERT INTO users (id, name, mail) VALUES (4, 'David', 'david@example.com');
INSERT INTO users (id, name, mail) VALUES (5, 'Eve', 'eve@example.com');
INSERT INTO users (id, name, mail) VALUES (6, 'Frank', 'frank@example.com');
INSERT INTO users (id, name, mail) VALUES (7, 'Grace', 'grace@example.com');
INSERT INTO users (id, name, mail) VALUES (8, 'Hannah', 'hannah@example.com');
INSERT INTO users (id, name, mail) VALUES (9, 'Ian', 'ian@example.com');
INSERT INTO users (id, name, mail) VALUES (10, 'Jack', 'jack@example.com');

INSERT INTO contests (id, name, date_of_conduction) VALUES (101, 'Code Sprint', TO_DATE('2025-01-10', 'YYYY-MM-DD'));
INSERT INTO contests (id, name, date_of_conduction) VALUES (102, 'Hackathon', TO_DATE('2025-01-15', 'YYYY-MM-DD'));
INSERT INTO contests (id, name, date_of_conduction) VALUES (103, 'Winter Coding Challenge', TO_DATE('2025-01-20', 'YYYY-MM-DD'));
INSERT INTO contests (id, name, date_of_conduction) VALUES (104, 'Spring Cup', TO_DATE('2025-02-05', 'YYYY-MM-DD'));
INSERT INTO contests (id, name, date_of_conduction) VALUES (105, 'Summer Marathon', TO_DATE('2025-03-15', 'YYYY-MM-DD'));
INSERT INTO contests (id, name, date_of_conduction) VALUES (106, 'Fall Championship', TO_DATE('2025-04-25', 'YYYY-MM-DD'));
INSERT INTO contests (id, name, date_of_conduction) VALUES (107, 'Open League', TO_DATE('2025-05-10', 'YYYY-MM-DD'));
INSERT INTO contests (id, name, date_of_conduction) VALUES (108, 'Elite Challenge', TO_DATE('2025-06-01', 'YYYY-MM-DD'));
INSERT INTO contests (id, name, date_of_conduction) VALUES (109, 'Pro Cup', TO_DATE('2025-06-15', 'YYYY-MM-DD'));
INSERT INTO contests (id, name, date_of_conduction) VALUES (110, 'Grand Finale', TO_DATE('2025-07-01', 'YYYY-MM-DD'));



INSERT INTO challenges (id, contest_id, name, score) VALUES (201, 101, 'Easy Challenge', 50);
INSERT INTO challenges (id, contest_id, name, score) VALUES (202, 101, 'Medium Challenge', 100);
INSERT INTO challenges (id, contest_id, name, score) VALUES (203, 102, 'Hard Challenge', 150);
INSERT INTO challenges (id, contest_id, name, score) VALUES (204, 103, 'Basic Algorithms', 30);
INSERT INTO challenges (id, contest_id, name, score) VALUES (205, 104, 'Data Structures', 80);
INSERT INTO challenges (id, contest_id, name, score) VALUES (206, 105, 'Graph Theory', 120);
INSERT INTO challenges (id, contest_id, name, score) VALUES (207, 106, 'Dynamic Programming', 200);
INSERT INTO challenges (id, contest_id, name, score) VALUES (208, 107, 'Math Puzzles', 60);
INSERT INTO challenges (id, contest_id, name, score) VALUES (209, 108, 'Advanced Coding', 250);
INSERT INTO challenges (id, contest_id, name, score) VALUES (210, 109, 'System Design', 300);


INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (301, 201, 1, 101, TO_DATE('2025-01-11', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (302, 202, 2, 101, TO_DATE('2025-01-12', 'YYYY-MM-DD'), 0);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (303, 203, 3, 102, TO_DATE('2025-01-16', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (304, 204, 4, 103, TO_DATE('2025-01-21', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (305, 205, 5, 104, TO_DATE('2025-02-06', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (306, 206, 6, 105, TO_DATE('2025-03-16', 'YYYY-MM-DD'), 0);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (307, 207, 7, 106, TO_DATE('2025-04-26', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (308, 208, 8, 107, TO_DATE('2025-05-11', 'YYYY-MM-DD'), 0);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (309, 209, 9, 108, TO_DATE('2025-06-02', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (310, 210, 10, 109, TO_DATE('2025-06-16', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (311, 201, 1, 101, TO_DATE('2025-01-11', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (312, 202, 2, 101, TO_DATE('2025-01-12', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (313, 203, 3, 102, TO_DATE('2025-01-16', 'YYYY-MM-DD'), 0);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (314, 204, 4, 103, TO_DATE('2025-01-22', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (315, 205, 5, 104, TO_DATE('2025-02-06', 'YYYY-MM-DD'), 0);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (316, 206, 6, 105, TO_DATE('2025-03-15', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (317, 207, 7, 106, TO_DATE('2025-04-25', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (318, 208, 8, 107, TO_DATE('2025-05-11', 'YYYY-MM-DD'), 0);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (319, 209, 9, 108, TO_DATE('2025-06-02', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (320, 210, 10, 109, TO_DATE('2025-06-15', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (321, 204, 1, 103, TO_DATE('2025-01-25', 'YYYY-MM-DD'), 0);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (322, 205, 2, 104, TO_DATE('2025-02-07', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (323, 206, 3, 105, TO_DATE('2025-03-17', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (324, 207, 4, 106, TO_DATE('2025-04-27', 'YYYY-MM-DD'), 0);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (325, 208, 5, 107, TO_DATE('2025-05-12', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (326, 209, 6, 108, TO_DATE('2025-06-03', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (327, 210, 7, 109, TO_DATE('2025-06-16', 'YYYY-MM-DD'), 0);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (328, 201, 8, 101, TO_DATE('2025-01-12', 'YYYY-MM-DD'), 1);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (329, 202, 9, 101, TO_DATE('2025-01-13', 'YYYY-MM-DD'), 0);

INSERT INTO submissions (id, challenge_id, user_id, contest_id, submitted_on, result_) 
VALUES (330, 203, 10, 102, TO_DATE('2025-01-17', 'YYYY-MM-DD'), 1);




SELECT * FROM users;
SELECT * FROM contests;
SELECT * FROM challenges;
SELECT * FROM submissions;


-- Select contest id,total submissions made for each contest
-- Select all the submissions made for the contest with id 102
-- Select all the successful submissions made for the contest with id 101

select contest_id,count(result_)
from submissions
group by contest_id;

select count(result_)
from submissions
group by contest_id
having contest_id = 102;

select sum(result_)
from submissions
group by contest_id
having contest_id = 101;


-- Select user_id,name,submission_id,challenge_id,contest_id across all submissions


select users.id as user_id,users.name as user_name,submissions.id as sub_id,submissions.challenge_id,submissions.contest_id
from
submissions
join
users
on (submissions.user_id = users.id);


-- Select user_id,user_name,total submissions made for the contest with id = 101

select users.id as user_id,users.name as user_name,count(submissions.result_) as count
from 
submissions
join
users
on (submissions.user_id = users.id)
where submissions.contest_id = 101
group by users.name,users.id;

-- Select user_id,user_name,contest_id,contest_name across all the submissions by all the users

select users.id as user_id,users.name as user_name,contests.id as contest_id,contests.name as contest_name
from 
submissions 
join users 
on submissions.user_id = users.id
join 
contests 
on submissions.contest_id = contests.id;



-- Inner Join  : Combines rows from two tables only where the join condition is evaluated to true
-- select col1,col2
-- from table1
-- join
-- table2
-- on ..= .. ;


-- Outer Join : Left Outer Join , Right Outer Join , Full Outer Join
-- Self Join
-- Theta Join
-- Cross Join
-- Natural Join

-- DROP TABLE department
CREATE TABLE department(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

-- DROP TABLE employee
CREATE TABLE employee(
    emp_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary INT NOT NULL,
    dept_id INT
);

-- DROP TABLE professor
CREATE TABLE professor(
    pro_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary INT NOT NULL,
    hod_id INT
);

-- DROP TABLE worker
CREATE TABLE worker(
    worker_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary INT NOT NULL
);
-- DROP TABLE payment
CREATE TABLE payment(
    min_salary INT,
    max_salary INT,
    grade VARCHAR(2)
);

-- INSERTS on department table
INSERT INTO department VALUES(101, 'HR');
INSERT INTO department VALUES(102, 'IT');
INSERT INTO department VALUES(103, 'Finance');
INSERT INTO department VALUES(104, 'Marketing');

-- INSERTS on employee table
INSERT INTO employee VALUES(1, 'Alice', 50000, 101);
INSERT INTO employee VALUES(2, 'Bob', 45000, 102);
INSERT INTO employee VALUES(3, 'Charlie', 60000, NULL);
INSERT INTO employee VALUES(4, 'Diana', 48000, 101);
INSERT INTO employee VALUES(5, 'Eve', 70000, 103);
INSERT INTO employee VALUES(6, 'Frank', 65000, 105);

-- INSERTS on professor table
INSERT INTO professor VALUES(1, 'Alice', 50000, 3);
INSERT INTO professor VALUES(2, 'Bob', 45000, NULL);
INSERT INTO professor VALUES(3, 'Charlie', 60000, NULL);
INSERT INTO professor VALUES(4, 'Diana', 48000, 2);
INSERT INTO professor VALUES(5, 'Eve', 70000, NULL);
INSERT INTO professor VALUES(6, 'Frank', 65000, 5);
INSERT INTO professor VALUES(7, 'Henry', 55000, 3);


-- INSERTs on worker table
INSERT INTO worker VALUES(1, 'Alice', 24500);
INSERT INTO worker VALUES(2, 'Bob', 16900);
INSERT INTO worker VALUES(3, 'Charlie', 40000);
INSERT INTO worker VALUES(4, 'Diana', 35650);
INSERT INTO worker VALUES(5, 'Eve', 12000);
INSERT INTO worker VALUES(6, 'Frank', 29990);
INSERT INTO worker VALUES(7, 'Henry', 47670);

-- INSERTs on payment table
INSERT INTO payment VALUES(40000, 49999, 'A');
INSERT INTO payment VALUES(30000, 39999, 'B');
INSERT INTO payment VALUES(20000, 29999, 'C');
INSERT INTO payment VALUES(10000, 19999, 'D');

SELECT * FROM employee;
SELECT * FROM department;
SELECT * FROM professor;
SELECT * FROM worker;
SELECT * FROM payment;

-- inner join

select e.emp_id,e.name,d.dept_name
from
employee e
join
department d
on e.dept_id = d.dept_id;

select e.emp_id,e.name,d.dept_name
from
employee e
inner join
department d
on e.dept_id = d.dept_id;

-- Left Outer Join : Retrieves all rows from the left table and matching rows from the right table. if there is no match, NULL is returned for the right table

-- select col1,col2
-- from table1
-- left join
-- table2
-- on table1.some_column= table2.some_column ;

select e.emp_id,e.name,d.dept_id,d.dept_name
from
employee e
left join  -- left outer join
department d
on e.dept_id = d.dept_id;

-- Right Outer Join : Retrieves all rows from the right table and matching rows from the left table. if there is no match, NULL is returned for the left table

-- select col1,col2
-- from table1
-- right join
-- table2
-- on table1.some_column= table2.some_column ;

select e.emp_id,e.name,d.dept_id,d.dept_name
from
employee e
right join  -- right outer join
department d
on e.dept_id = d.dept_id;

-- Full Outer Join : Combines the left join and right join.All rows are included even if they do not match

-- select col1,col2
-- from table1
-- full outer join
-- table2
-- on table1.some_column= table2.some_column ;

select *
from
employee e
full outer join  
department d
on e.dept_id = d.dept_id;

-- Self Join : A table joined with itself. Normal join keyword is used for syntax

-- select col1,col2,...
-- from 
-- table alias_1 
-- join 
-- table alias_2
-- on alias1.some_column = alias2.some_column;

select 
p1.pro_id as professor_id,
p1.name as professor_name,
p2.pro_id as hod_id,
p2.name as hod_name
from
professor p1
join
professor p2
on p1.hod_id = p2.pro_id;

-- Theta Join : Where the condition between the two tables uses a comparision operator other than equality (=)
-- It can involved other operators like (<,>,||,&&)

select w.worker_id,w.name,w.salary,p.grade
from
worker w
join
payment p
on w.salary >= p.min_salary and w.salary <= p.max_salary;



-- Cross Join 
-- Used for giving all possible combinations of rows from two tables
-- Results in Cartesian Product
-- No of rows in the result table is X*Y
-- X : No of rows in table1
-- Y : No of rows in table2

select *
from student
cross join
course;

-- Natural Join : Natural Join joins two tables based on the same attribute name and datatypes

select *
from employee
natural join
department;





CREATE TABLE employee (
    id NUMBER(5) PRIMARY KEY,
    name VARCHAR2(50),
    age INT,
    gender VARCHAR2(10),
    department VARCHAR2(20),
    salary INT,
    date_of_joining DATE,
    email VARCHAR2(100)
);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (1, 'John Doe', 29, 'Male', 'HR', 55000, TO_DATE('2021-04-15', 'YYYY-MM-DD'), 'john.doe@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (2, 'Jane Smith', 34, 'Female', 'SW', 62000, TO_DATE('2019-03-12', 'YYYY-MM-DD'), 'jane.smith@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (3, 'Sam Williams', NULL, NULL, 'Operations', 73000, TO_DATE('2020-06-25', 'YYYY-MM-DD'), 'sam.williams@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (4, 'Emily Brown', 30, 'Female', 'Testing', 67000, TO_DATE('2018-07-10', 'YYYY-MM-DD'), 'emily.brown@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (5, 'David Johnson', 32, NULL, 'HR', 75000, TO_DATE('2021-01-18', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (6, 'Sarah Lee', 27, 'Female', 'SW', 54000, TO_DATE('2022-09-05', 'YYYY-MM-DD'), 'sarah.lee@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (7, 'Michael Davis', NULL, NULL, 'Operations', 82000, TO_DATE('2018-12-20', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (8, 'Olivia Wilson', 25, 'Female', 'Testing', 66000, TO_DATE('2020-07-15', 'YYYY-MM-DD'), 'olivia.wilson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (9, 'James Martinez', 40, 'Male', NULL, 59000, TO_DATE('2015-01-05', 'YYYY-MM-DD'), 'james.martinez@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (10, 'Sophia Taylor', 26, 'Female', 'SW', 70000, TO_DATE('2021-03-09', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (11, 'William Anderson', 33, 'Male', 'Operations', NULL, TO_DATE('2021-06-18', 'YYYY-MM-DD'), 'william.anderson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (12, 'Lucas Thomas', 29, 'Male', 'Testing', 63000, TO_DATE('2020-02-25', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (13, 'Amelia Garcia', 31, 'Female', 'HR', 50000, TO_DATE('2019-11-05', 'YYYY-MM-DD'), 'amelia.garcia@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (14, 'Ethan White', 35, 'Male', NULL, NULL, TO_DATE('2020-03-25', 'YYYY-MM-DD'), 'ethan.white@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (15, 'Isabella Martinez', 32, 'Female', 'Testing', 64000, TO_DATE('2020-08-30', 'YYYY-MM-DD'), 'isabella.martinez@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (16, 'Daniel Lee', 28, 'Male', NULL, NULL, TO_DATE('2022-05-17', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (17, 'Charlotte Harris', 31, 'Female', 'Operations', 56000, NULL, 'charlotte.harris@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (18, 'Henry Clark', 40, 'Male', 'HR', 80000, TO_DATE('2020-03-25', 'YYYY-MM-DD'), 'henry.clark@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (19, 'Mia Young', 26, 'Female', 'SW', 60000, TO_DATE('2022-11-10', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (20, 'Jacob Scott', 37, 'Male', 'Testing', 71000, TO_DATE('2018-04-05', 'YYYY-MM-DD'), 'jacob.scott@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (21, 'Ella Adams', 27, 'Female', NULL, 54000, TO_DATE('2022-07-19', 'YYYY-MM-DD'), 'ella.adams@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (22, 'Aiden Robinson', 30, 'Male', 'SW', NULL, TO_DATE('2021-02-28', 'YYYY-MM-DD'), 'aiden.robinson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (23, 'Lily Carter', 33, NULL, 'Operations', 75000, NULL, 'lily.carter@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (24, 'Benjamin Lewis', 37, NULL, 'Testing', 69000, TO_DATE('2020-09-10', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (25, 'Chloe Walker', 31, 'Female', 'HR', 64000, TO_DATE('2019-04-22', 'YYYY-MM-DD'), 'chloe.walker@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (26, 'Matthew Hall', NULL, NULL, 'SW', 72000, NULL, 'matthew.hall@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (27, 'Charlotte King', 32, 'Female', 'Operations', 78000, TO_DATE('2021-11-30', 'YYYY-MM-DD'), 'charlotte.king@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (28, 'Elijah Allen', 26, 'Male', 'HR', 58000, TO_DATE('2021-02-01', 'YYYY-MM-DD'), 'elijah.allen@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (29, 'Zoe Wright', 29, 'Female', 'Testing', 71000, TO_DATE('2020-09-14', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (30, 'Alexander Green', 41, 'Male', 'SW', 83000, NULL, 'alexander.green@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (31, 'Ava Mitchell', 26, 'Female', 'HR', 57000, TO_DATE('2022-08-19', 'YYYY-MM-DD'), 'ava.mitchell@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (32, 'Oliver Martin', NULL, 'Male', 'SW', 66000, TO_DATE('2021-01-11', 'YYYY-MM-DD'), 'oliver.martin@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (33, 'Amos Turner', 28, 'Male', NULL, NULL, TO_DATE('2022-04-22', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (34, 'Ruby Harris', 30, 'Female', 'Testing', 71000, NULL, 'ruby.harris@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (35, 'Jack Carter', NULL, 'Male', 'SW', 75000, TO_DATE('2021-03-17', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (36, 'Liam Allen', 37, 'Male', 'Operations', 73000, TO_DATE('2022-07-10', 'YYYY-MM-DD'), 'liam.allen@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (37, 'Sophie Hill', 30, 'Female', 'HR', 56000, TO_DATE('2019-10-03', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (38, 'Charlie Scott', 29, 'Male', 'SW', 68000, TO_DATE('2021-05-09', 'YYYY-MM-DD'), 'charlie.scott@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (39, 'Alice Young', 32, 'Female', 'Testing', NULL, TO_DATE('2020-12-25', 'YYYY-MM-DD'), 'alice.young@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (40, 'Daniel Young', 35, 'Male', 'Operations', 70000, TO_DATE('2021-11-11', 'YYYY-MM-DD'), 'daniel.young@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (41, 'Megan Mitchell', 28, 'Female', NULL, 55000, TO_DATE('2022-06-15', 'YYYY-MM-DD'), 'megan.mitchell@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (42, 'Lucas Rodriguez', 30, 'Male', NULL, 80000, TO_DATE('2021-01-20', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (43, 'Sophia Hernandez', 33, 'Female', 'HR', 75000, NULL, 'sophia.hernandez@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (44, 'Evan Moore', 40, 'Male', 'Operations', 85000, TO_DATE('2018-09-21', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (45, 'Mason King', 35, 'Male', 'Testing', 67000, TO_DATE('2020-04-10', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (46, 'Jack Taylor', NULL, 'Male', NULL, 60000, NULL, 'jack.taylor@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (47, 'Grace Brown', 34, 'Female', 'SW', 69000, TO_DATE('2019-06-08', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (48, 'Benjamin Green', 38, NULL, 'Testing', 72000, TO_DATE('2021-02-10', 'YYYY-MM-DD'), 'benjamin.green@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (49, 'Mia Robinson', NULL, 'Female', 'HR', 71000, NULL, 'mia.robinson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (50, 'Noah Wright', 31, 'Male', 'Operations', NULL, TO_DATE('2020-08-23', 'YYYY-MM-DD'), 'noah.wright@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (51, 'Lucas Walker', 29, 'Male', 'HR', 35000, TO_DATE('2021-11-05', 'YYYY-MM-DD'), 'lucas.walker@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (52, 'Megan Clark', 33, 'Female', 'Operations', 50000, TO_DATE('2019-02-15', 'YYYY-MM-DD'), 'megan.clark@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (53, 'James Turner', 40, 'Male', 'Testing', 55000, TO_DATE('2015-07-25', 'YYYY-MM-DD'), 'james.turner@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (54, 'Ava Martinez', 26, 'Female', 'SW', 48000, TO_DATE('2020-01-20', 'YYYY-MM-DD'), 'ava.martinez@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (55, 'Liam Johnson', 38, 'Male', NULL, 60000, TO_DATE('2022-08-05', 'YYYY-MM-DD'), 'liam.johnson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (56, 'Olivia Wright', 32, 'Female', 'HR', 42000, TO_DATE('2020-09-15', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (57, 'Mason Lee', 26, NULL, 'Operations', 35000, TO_DATE('2021-06-12', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (58, 'Sophia Young', 29, 'Female', 'SW', 55000, TO_DATE('2017-05-30', 'YYYY-MM-DD'), 'sophia.young@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (59, 'Jacob Wilson', 34, 'Male', 'HR', 50000, TO_DATE('2020-01-10', 'YYYY-MM-DD'), 'jacob.wilson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (60, 'Chloe Scott', 33, 'Female', 'Testing', 45000, TO_DATE('2021-02-25', 'YYYY-MM-DD'), 'chloe.scott@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (61, 'William Harris', 38, 'Male', NULL, 75000, TO_DATE('2016-06-17', 'YYYY-MM-DD'), 'william.harris@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (62, 'Amelia Moore', 30, 'Female', 'Operations', 55000, TO_DATE('2019-03-30', 'YYYY-MM-DD'), 'amelia.moore@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (63, 'Henry Green', 35, 'Male', 'SW', 70000, TO_DATE('2018-11-22', 'YYYY-MM-DD'), 'henry.green@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (64, 'Lily Adams', 29, NULL, 'HR', 41000, TO_DATE('2020-12-04', 'YYYY-MM-DD'), 'lily.adams@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (65, 'Noah Carter', 41, 'Male', 'Testing', 60000, TO_DATE('2015-09-12', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (66, 'Amos King', 27, 'Male', 'Operations', 50000, TO_DATE('2021-07-29', 'YYYY-MM-DD'), 'amos.king@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (67, 'Zoe Evans', 32, 'Female', 'SW', 65000, TO_DATE('2021-02-13', 'YYYY-MM-DD'), 'zoe.evans@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (68, 'Jacob Thomas', 28, 'Male', 'HR', 48000, TO_DATE('2021-06-06', 'YYYY-MM-DD'), 'jacob.thomas@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (69, 'Mia Jackson', 30, 'Female', 'Operations', 52000, TO_DATE('2022-02-10', 'YYYY-MM-DD'), 'mia.jackson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (70, 'Jack Davis', 36, 'Male', 'Testing', 35000, TO_DATE('2014-08-22', 'YYYY-MM-DD'), 'jack.davis@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (71, 'Ava Robinson', 27, 'Female', 'SW', 62000, TO_DATE('2021-10-19', 'YYYY-MM-DD'), 'ava.robinson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (72, 'Benjamin Walker', 40, 'Male', 'Operations', 68000, TO_DATE('2019-11-07', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (73, 'Chloe Lee', 31, 'Female', 'HR', 56000, TO_DATE('2018-12-11', 'YYYY-MM-DD'), 'chloe.lee@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (74, 'Sophie Scott', 32, 'Female', 'Testing', 49000, TO_DATE('2020-03-01', 'YYYY-MM-DD'), 'sophie.scott@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (75, 'Oliver Wilson', 33, 'Male', 'Operations', 63000, TO_DATE('2021-08-24', 'YYYY-MM-DD'), 'oliver.wilson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (76, 'Aiden Green', 30, NULL, 'HR', 47000, TO_DATE('2022-10-01', 'YYYY-MM-DD'), 'aiden.green@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (77, 'Emma Thomas', 29, 'Female', 'Testing', 50000, TO_DATE('2019-05-30', 'YYYY-MM-DD'), 'emma.thomas@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (78, 'Lucas Robinson', 30, 'Male', 'SW', 55000, TO_DATE('2022-03-18', 'YYYY-MM-DD'), 'lucas.robinson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (79, 'Elijah White', 32, 'Male', 'HR', 49000, TO_DATE('2021-09-10', 'YYYY-MM-DD'), 'elijah.white@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (80, 'Oliver Harris', 28, 'Male', 'Operations', 55000, TO_DATE('2018-05-20', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (81, 'Emily Walker', 35, 'Female', 'Testing', 60000, TO_DATE('2020-06-01', 'YYYY-MM-DD'), 'emily.walker@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (82, 'Joshua Evans', 27, 'Male', 'SW', 58000, TO_DATE('2021-04-04', 'YYYY-MM-DD'), 'joshua.evans@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (83, 'Isabella Lee', 28, 'Female', 'Operations', 45000, TO_DATE('2022-11-30', 'YYYY-MM-DD'), 'isabella.lee@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (84, 'Zoe Walker', 31, 'Female', 'Testing', 62000, TO_DATE('2021-01-12', 'YYYY-MM-DD'), 'zoe.walker@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (85, 'Jack Harris', 40, 'Male', 'SW', 72000, TO_DATE('2015-04-20', 'YYYY-MM-DD'), 'jack.harris@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (86, 'Emily Mitchell', 29, 'Female', 'Operations', 53000, TO_DATE('2019-09-11', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (87, 'Ava Wilson', 35, 'Female', 'Testing', 65000, TO_DATE('2020-04-16', 'YYYY-MM-DD'), 'ava.wilson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (88, 'Jacob Lewis', 33, 'Male', 'HR', 54000, TO_DATE('2021-05-15', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (89, 'Emma Turner', 36, 'Female', 'Operations', 69000, TO_DATE('2020-03-01', 'YYYY-MM-DD'), 'emma.turner@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (90, 'Ethan Scott', 28, 'Male', 'SW', 55000, TO_DATE('2021-07-12', 'YYYY-MM-DD'), 'ethan.scott@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (91, 'Charlotte Anderson', 29, 'Female', 'HR', 35000, TO_DATE('2022-05-12', 'YYYY-MM-DD'), 'charlotte.anderson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (92, 'Liam Carter', 35, 'Male', 'SW', 48000, TO_DATE('2020-10-01', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (93, 'Mason Harris', 40, 'Male', 'Testing', 62000, TO_DATE('2018-04-15', 'YYYY-MM-DD'), 'mason.harris@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (94, 'Olivia Wilson', 30, 'Female', 'Operations', 53000, TO_DATE('2019-02-25', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (95, 'Benjamin Walker', 28, 'Male', 'SW', 47000, TO_DATE('2021-07-05', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (96, 'Sophia Lee', 33, 'Female', 'HR', 42000, TO_DATE('2019-11-13', 'YYYY-MM-DD'), 'sophia.lee@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (97, 'Lucas Evans', 30, NULL, 'Testing', 52000, TO_DATE('2021-06-22', 'YYYY-MM-DD'), 'lucas.evans@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (98, 'Lily Green', 34, 'Female', 'Operations', 65000, TO_DATE('2017-08-30', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (99, 'Henry Scott', 31, 'Male', 'Testing', 54000, TO_DATE('2020-03-17', 'YYYY-MM-DD'), 'henry.scott@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (100, 'Chloe Brown', 27, 'Female', 'HR', 48000, TO_DATE('2021-05-10', 'YYYY-MM-DD'), 'chloe.brown@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (101, 'James Johnson', 38, 'Male', 'SW', 70000, TO_DATE('2015-09-18', 'YYYY-MM-DD'), 'james.johnson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (102, 'Ava Robinson', 30, NULL, 'Testing', 46000, TO_DATE('2020-02-03', 'YYYY-MM-DD'), 'ava.robinson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (103, 'Elijah Turner', 35, 'Male', 'Operations', 55000, TO_DATE('2021-08-09', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (104, 'Isabella Martinez', 32, 'Female', 'HR', 53000, TO_DATE('2021-06-22', 'YYYY-MM-DD'), 'isabella.martinez@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (105, 'Oliver Thomas', 27, 'Male', 'SW', 58000, TO_DATE('2019-01-25', 'YYYY-MM-DD'), 'oliver.thomas@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (106, 'Sophia Wilson', 33, 'Female', NULL, 52000, TO_DATE('2018-11-10', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (107, 'Aiden Clark', 29, NULL, 'Operations', 39000, TO_DATE('2019-07-19', 'YYYY-MM-DD'), 'aiden.clark@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (108, 'Madison Wright', 32, 'Female', 'HR', 48000, TO_DATE('2021-09-04', 'YYYY-MM-DD'), 'madison.wright@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (109, 'Samuel Rodriguez', 30, NULL, 'SW', 60000, TO_DATE('2020-12-13', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (110, 'Liam Davis', 34, 'Male', 'Testing', 48000, TO_DATE('2021-03-27', 'YYYY-MM-DD'), 'liam.davis@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (111, 'Ella Harris', 26, 'Female', 'Operations', 46000, TO_DATE('2021-01-15', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (112, 'Isaac Nelson', 40, 'Male', 'SW', 55000, TO_DATE('2017-05-22', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (113, 'Grace Martinez', 36, 'Female', 'HR', 61000, TO_DATE('2015-10-13', 'YYYY-MM-DD'), 'grace.martinez@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (114, 'Benjamin Carter', 28, NULL, 'Testing', 41000, TO_DATE('2020-08-11', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (115, 'Mia Robinson', 31, 'Female', 'HR', 58000, TO_DATE('2021-02-19', 'YYYY-MM-DD'), 'mia.robinson@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (116, 'Joshua Lee', 29, 'Male', 'SW', 49000, TO_DATE('2019-07-30', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (117, 'Chloe Davis', 27, 'Female', 'Operations', 45000, TO_DATE('2022-06-17', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (118, 'Jackson Harris', 33, 'Male', 'Testing', 50000, TO_DATE('2021-09-09', 'YYYY-MM-DD'), NULL);

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (119, 'Zoey Miller', 35, 'Female', NULL, 59000, TO_DATE('2018-12-01', 'YYYY-MM-DD'), 'zoey.miller@example.com');

INSERT INTO employee (id, name, age, gender, department, salary, date_of_joining, email) 
VALUES (120, 'Nathan Moore', 32, NULL, 'SW', 62000, TO_DATE('2020-04-13', 'YYYY-MM-DD'), 'nathan.moore@example.com');

-- SQL --> Declarative Language but not a Procedural Language
-- PL/SQL 
-- SubQUery / Nested Query / Inner Query

--Find out the avg salary of all employees
select avg(salary) from employee;

-- Find out who are earning more than average salary
-- Scalar SubQuery
-- 1.Calculate Average
-- 2.Compare records with that average


select * 
from employee  -- Main Query / Outer Query
where salary > (select avg(salary) from employee); -- Sub Query / Inner Query

-- 2nd highest salary of employees

-- SINGLE COLUMN MULTIPLE ROWS
select name
from
employee
where emp_id in (select emp_id from project_assignments group by emp_id having count(*) >= 2);




-- Built in functions in sql
-- String Functions
-- dual table
-- Dummy table with single row and single column
-- and typically to perform operation that doesn't any 

select 10+20 from dual;
select * from dual;


-- Writing more columns using dual


select 10+20 as sum from dual;

select 10+20 as sum,10*20 as product,10-20 as difference from dual;

-- UPPER(string) --> Converts all the alphabets in the string into uppercase

select upper('technical hub') as uppercase_string from dual;

-- select upper(first_name) from employee;

-- LOWER(string) --> Converts all the alphabets in the string into lowercase

select lower('TECHNICAL HUB') as lowercase_string from dual;

-- initcap() --> Capitalize the first letter of the sentence

select initcap('technical hub') from dual;

-- Length(string)  --> Gives the length(number of chars) in the given stirng

select length('technical hub') from dual;

-- substr() 
-- In SQL strings are not indexed
-- Their positions starts from 1;
-- org_name[0] --> Invalid

-- substr(string,start_pos,n_char);

select substr('technical hub',2) from dual;    -- echnical hub (getting substr from position 2)
select substr('technical hub',2,3) from dual;  -- ech  (getting 3 characters as substr from position 2)

select substr('technical hub',-5) from dual;  -- l hub
select substr('technical hub',-5,3) from dual;  -- l h

-- Find out the concatenation of first and last characters of a string

select
substr('technical hub',1,1) || substr('technicalhub',-1) as concat_string
from dual;

-- INSTR(string,substring,start_pos,no_occurence) searching a substring in a string

-- 'ORACLE SQL'

select INSTR('ORACLE SQL','SQL') from dual;  -- Gives the position where first occurence is found (8)
                                             -- String is not found then the result is 0


select INSTR('ORACLE SQL SQL','SQL') from dual;  -- Do not mention anything then first occurence (8)



select INSTR('ORACLE SQL SQL','SQL',9) from dual;  -- It started searching from 9th position (12)

select INSTR('ORACLE SQL SQL','SQL',1,2) from dual;  -- Want to find out the second occurence of SQL (12)

-- REPLACE(string,substring,new_string)

select '14-21-35' as curr_time from dual;

select REPLACE('14-21-35','-',':') as curr_time from dual;
select replace('oracle sql','sql','database') from dual;

-- TRIM(character from string) : Trims leading and trailing occurences of the character in the string

select trim('*' from '****SQL****') from dual;


-- LPAD(string,n,pad_string) : Pads the given string into given number of characters using pad_string on left side
select LPAD('database',12,'*') from dual;  -- ****database
-- 345 - 00345 , 5467 - 05467 , 78965 - 78965


select LPAD('database',20,'abc') from dual;  -- abcabcabcabcdatabase  
select LPAD('database',10,'abc') from dual;  -- abdatabase  
select LPAD('database',6,'abc') from dual;  --  databa
select LPAD('database',length('database')+3,'abc') from dual;  -- abcdatabase 

-- RPAD is same as LPAD

-- Numeric functions
-- abs(),ceil(),floor(),round(),trunc(),sqrt(),power(),mod()

-- abs() gives the absolute value
select abs(127),abs(-127),abs(45.45),abs(-45.45) from dual;

-- ceil(number) : Returns the smallest integer >= to given number
select ceil(45.1),ceil(45.9),ceil(45.00),ceil(-45.1) from dual;

-- floor(number) : Returns the largest integer <= to given number
select floor(45.1),floor(45.9),floor(45.00),floor(-45.1) from dual;

-- round(number,decimal_places) : Rounds the given number into specified number of decimal places
select round(123.4567,2) , TRUNC(123.4567,2) from dual;

select power(10,2),power(2.5,3.5),
       sqrt(25),sqrt(130),
       mod(10,2),mod(100,51) 
from dual;


-- DATE AND TIME FUNCTIONS
-- Used to get and manipulate different date and times
-- Sysdate , Systimestamp

select sysdate from dual;  -- Current date

-- To_char(date_or_num,'format')  : Returns a varchar type (string)

-- Insert into enrollments values(1,37,101,sysdate)

select to_char(sysdate,'DD-MM-YYYY HH:MI:SS') from dual; -- Date and time as well
select to_char(sysdate,'DD') from dual;
select to_char(sysdate,'Day') from dual;
select to_char(sysdate,'MM') from dual;
select to_char(sysdate,'MON') from dual;
select to_char(sysdate,'MONTH') from dual;
select to_char(sysdate,'YYYY') from dual;
select to_char(sysdate,'HH') from dual;


-- GMT - IST : +5:30
select dbtimezone from dual; -- 0:00


select value 
from nls_session_parameters
where parameter = 'nls_date_format';

-- Systimestamp : DD , MM , YYYY, HH , MI , SE, Fraction second, Time Zone

select Systimestamp from dual;

select Systimestamp at time zone '+5:30' from dual;

select Systimestamp at time zone '-8:00' from dual;

select Systimestamp at time zone 'Asia/Kolkata' from dual; 

select to_char(systimestamp,'HH') from dual;  -- GMT
select to_char(systimestamp,'MI') from dual;
select to_char(systimestamp at time zone '+5:30','HH') from dual;  -- IST
select to_char(systimestamp,'TZR') from dual; -- Time Zone

-- ADD_MONTHS(date,n_months)
select ADD_MONTHS(DATE '2020-08-14',12) from dual;

-- MONTHS_BETWEEN(date1,date2)
select MONTHS_BETWEEN(DATE '2024-02-04',DATE '2024-03-04');

-- NEXT_DAY(date,'day') : The first occurence of the day after given date

select NEXT_DAY(sysdate,'Sunday') from dual;

select NEXT_DAY(date '2020-01-01','Sunday') from dual;

-- LAST_DAY(date) : Gives the last day of the month in current date

select LAST_DAY(sysdate) from dual;
select LAST_DAY(date '2024-02-14') from dual;


-- CTEs (Common Table Expression)
-- WITH cte (dummy_name) AS 

WITH dummy_table AS
(select id,name,salary,age,department
from employee) 

select id,name from dummy_table;


select id,name from (select id,name,salary,age,department
from employee);


-- Contest LeaderBoard hackerrank problem

/*
Enter your query here.
Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
*/

with cte as
(select h.hacker_id as h_id,h.name as h_name,s.challenge_id as s_id,max(s.score) as mx_score
from
hackers h
join 
submissions s
on h.hacker_id = s.hacker_id
group by h.hacker_id,h.name,s.challenge_id)
select h_id,h_name,sum(mx_score) as total_score
from cte
group by h_id,h_name
having sum(mx_score) > 0
order by total_score desc,h_id;


-- Window Functions (Analytical Functions)
-- Helps us do analytics on data
-- Window Functions returns one result for each row
-- RANK() and DENSE_RANK()
-- Both these functions are used to give ranks to rows
-- based on one column or more
-- Syntax of Rank()
-- RANK() OVER(PARTITION BY col ORDER BY col)
-- RANK() allocates RANKS with gaps incase of ties

select id,name,age,department,salary 
from employee;

-- RANK() -- skips numbers while ranking


select id,name,age,department,salary 
   RANK() OVER(ORDER BY salary desc) as rank
from employee where salary is not null;


-- DENSE_RANK() -- doesn't skip numbers while ranking

select id,name,age,department,salary 
   DENSE_RANK() OVER(ORDER BY salary desc) as rank
from employee where salary is not null;


select id,name,age,department,salary 
   RANK() OVER(PARTITION BY department ORDER BY salary desc) as rank
from employee where salary is not null;


with cte as
(select id,name,age,department,salary 
   RANK() OVER(PARTITION BY department ORDER BY salary desc) as rank
from employee where salary is not null)
select id,name,age,department,salary
from cte
where rank < 4;


select id,name,age,department,salary 
   RANK() OVER(PARTITION BY department,gender ORDER BY salary desc) as rank
from employee where salary is not null;

with cte as
(select id,name,age,department,salary 
   RANK() OVER(PARTITION BY department,gender ORDER BY salary desc) as rank
from employee where salary is not null,department is not null , gender is not null)
select  * from cte
where rank = 1;


-- ROW_NUMBER()
-- Window function is used to give continuous unique row numbers for each row in your data

select id,name,salary,
ROW_NUMBER() OVER(order by salary desc) as row_number
from employee
where salary is not null;


-- Aggregate Functions as Window Functions
-- Avg() , sum(),min(),max() can also be used as window functions
-- When used as window functions these functions will return one result for one row

-- Following query adds max salary from each department to every row from fetching from employee table

select id,name,salary,department,
max(salary) over(partition by department) as dept_max_salary
from employee;


with cte as
(select id,name,salary,department,
max(salary) over(partition by department) as dept_max_salary
from employee)
select * from cte
where salary = dept_max_salary;

-- Employees earning max salary in each department
-- Employees earining more than average salary of their department
-- Employees earning salary more than average salary (Scalar SubQuery)

-- Scalar SubQuery
-- Single Col Multiple Row SubQuery
-- Multiple Col Multiple Row SubQuery
-- Correlated SubQuery

-- Find all the employees earning more than the average of all the employees combined


-- Second Max Salary

select max(salary) 
from employee
where salary < (select max(salary) from employee);



-- Correlated SubQuery 
-- Each SubQuery works independently on its own
-- Correlated SubQueries requires the involvement of one or more columns from outer query

-- Find all the employees earning more than the average salary of their department



-- Using join
-- Using Window Functions as well as CTEs
-- Using a correlated subquery


select id,name,salary,department
from employee e1 where salary > (select avg(salary) from employee e2 where e2.department = e1.department);

-- Find out the details of employees earning the max salary of their department

select id,name,salary,department
from employee e1 where salary = (select max(salary) from employee e2 where e2.department = e1.department);



-- Department Highest Salary
with cte as
(select d.name as dep,e.name as name,e.salary as salary,rank() over(partition by d.name order by salary desc) as rank1
from
employee e
join
department d
on e.departmentId = d.id)

select dep as Department,name as Employee,salary as Salary
from cte
where rank1 = 1;


-- Using Aggregate Functions avg(),sum(),min(),max() as window functions

with cte as
(select id,name,department,salary,
max(salary) over (partition by department) as max_salary
from employee)

select * from cte
where salary = max_salary;


select id,name,department,salary
from employee
where (department,salary) In
(select department, max(salary) as mx_salary from employee group by department);

-- Set Operators
-- UNION
-- UNION ALL
-- INTERSECT
-- MINUS
-- EXCEPT
-- Between the result of 

select name from ict
UNION
select name from mi;  -- Doesn't contain any duplicates

select name from ict
UNION all
select name from mi;  -- Duplicates will be present

select name from ict
MINUS
select name from mi; 

-- Using Window functions (Sum(),Avg(),Max()) to compute

select id,name,salary,department,
sum(salary) over() as total_salary
from employee;

select id,name,salary,department,
sum(salary) over(partition by department) as total_salary
from employee;

-- Cummulative Sum

select id,name,salary,department,
sum(salary) over(order by id) as running_salary
from employee;


-- fetch first n rows only doesn't work in the older versions of Oracle

select department
(select department,count(*)
from employee
group by department)
where ROWNUM = 1;


-- LEAD() and LAG() :

-- LEAD()
-- Can be used to get the data from one of the next columns for a current row
-- Syntax : LEAD(col,offset,default) OVER()

-- LAG()
-- Can be used to get the data from one of the previous columns for a current row
-- Syntax : LEAD(col,offset,default) OVER()

select id,name,salary,lead(salary,1,0) over(order by salary desc) as previous_salary
from employee
where salary is not null;


select id,name,salary,lag(salary,1,0) over(order by salary desc) as previous_salary
from employee
where salary is not null;

-- CASE inside sum()

select sum(case when gender = 'Female' then salary
                else 0
           end) from employee;


-- Find out the difference between total salaries earned by employees aged 30 and 32

(select sum(salary)
from employee 
where age = 30)
-
(select sum(salary)
from employee
where age = 32);

select sum(case when age = 30 then salary
                when age = 32 then -1*salary
           end) from employee;



select u.id,u.name,count(*),count(case when u.status = 'Success' then 1 else null end),
sum(case when u.status = 'Success' then c.score else 0 end)
from 
users u
join
submissions s
on u.id = s.user_id
join 
challenges c
on s.challenge_id = c.id
group by u.id,u.name
order by u.id;


-- CREATE VIEW view_name as
-- select query
-- hr_employees

create view hr_employees as
select * from employee
where department = 'HR';

-- delete
delete from employee where id = 5;

select * from hr_employees;

-- Types of Views

-- 1. Updatable View (Based on a single table , View should not contain aggregate functions 
-- set operators like (UNION,INTERSECT) , row functions , group by should not be inside view
-- We can write update command
-- The changes are made in the base table1

update hr_employees 
set email = 'example.com' where id = 31;

select * from employee where id = 31;   -- Changes are made in the base table1 since view does not contain any data

-- 120 2024
-- 250 2025

create view dept_wise_counts as
select department,count(*) as emp_count
from employee
group by department;

select * from dept_wise_counts;

select * from employee;

-- Views are helpful for hiding data
create view testing_emp as
select id,name,age,department,email
from employee
where department = 'Testing';

select * from testing_emp;
-- 2. Non Updatable View
-- 

show user;
-- To check all db users
select * from all_users;
-- To check all tables in your schema
select * from user_tables;

select table_name from user_tables;

-- To check all the views available in your select * from user_tables;
select * from user_views;

-- To check what the privileges the current user is having
select * from session_privs;

-- Creating a user (new user of database)
-- Log in as a user with create user privilege
-- create user user_name identified by password

create user c##operator_testing identified by 1234;

-- Granting
grant create session to c##operator_testing;

select * from testing_emp;
-- System user has the src table as well as view

-- Grant must be made on the testing_employees view to operator_testing

Grant select on system.testing_emp to
c##operator_testing;

Grant update,insert on system.testing_emp to
c##operator_testing;


-- PL/SQL Introduction
-- SQL --> Declarative Language
-- In declarative language we focus more on what to get rather than how to get
-- Procedural Language Extension for their data base and they called it PL/SQL
-- PL --> Procedural Language
-- Declaration, assignment, conditional and loop functions
-- PL/SQL structure

-- DECLARE (optional)
-- BEGIN (mandatory)
-- EXCEPT (optional)
-- DECLARE  is used to declare variables
-- used to initialize variable
-- BEGIN section is used to write executable code
-- EXCEPT exception handling

SET SERVEROUTPUT ON;

-- PL/SQL block of code that prints HELLO WORLD

BEGIN
    DBMS_OUTPUT.PUT_LINE('Hello World');
    DBMS_OUTPUT.PUT_LINE('I am Tulasi');
END;
/

-- Declaring variables in PL/SQL

DECLARE
   -- variable_name data type
   num int;
   name varchar(50);
BEGIN
   -- Assignment operator is :=
   num := 10;
   name := 'Tulasi';
   DBMS_OUTPUT.PUT_LINE('Number is : ' || num );
   DBMS_OUTPUT.PUT_LINE('Name is : ' || name );
END;
/

DECLARE
   -- variable_name data type
   num int;
   name varchar(50);
BEGIN
   -- Substitution operator is &
   num := '&num';
   name := '&name';
   DBMS_OUTPUT.PUT_LINE('Number is : ' || num );
   DBMS_OUTPUT.PUT_LINE('Name is : ' || name );
END;
/

-- Write a PL/SQL code to find out area and perimeter of a square
DECLARE
   side int;
BEGIN
   side := '&side';
   DBMS_OUTPUT.PUT_LINE('Area of square is : ' || side*side);
   DBMS_OUTPUT.PUT_LINE('Perimeter of square is : ' || side*4);
   
END;
/

-- PL/SQL code can seemlessly interact with SQL commands too
-- Age calculator

DECLARE
    dob DATE;
    age int;
    
BEGIN
    dob := TO_DATE('&dob','DD-MM-YYYY');
    age := TO_CHAR(SYSDATE,'YYYY') - TO_CHAR(dob,'YYYY');
    DBMS_OUTPUT.PUT_LINE('You are ' || age || ' years old');   
END;
/

-- Conditional Statements
-- IF-THEN
-- IF condition THEN code END IF;

-- Voting program using PL/SQL
DECLARE 
   age int := 25;
BEGIN
   IF age > 18 THEN
      DBMS_OUTPUT.PUT_LINE('You can vote'); 
   ELSE 
      DBMS_OUTPUT.PUT_LINE('You cannot vote'); 
   END IF;
END;
/

-- Program to check whether a number is even or odd

DECLARE
   num int := 5;
BEGIN
   IF mod(num,2) = 0 THEN
      DBMS_OUTPUT.PUT_LINE('Number is Even');
    ELSE
       DBMS_OUTPUT.PUT_LINE('Number is Odd');
    END IF;
END;
/

-- Nested If statements
-- Max of three numbers 

DEClARE
   a int := 10;
   b int := 20;
   c int := 30;
BEGIN
   IF a > b THEN
       IF a > c THEN 
           DBMS_OUTPUT.PUT_LINE('A');
       ELSE
           DBMS_OUTPUT.PUT_LINE('C'); 
       END IF;
    ELSE 
       IF b > c THEN
           DBMS_OUTPUT.PUT_LINE('B'); 
       ELSE
           DBMS_OUTPUT.PUT_LINE('C'); 
       END IF;
    END IF;
END;
/

-- IF-THEN-ELSE
-- IF-THEN-ELSIF-THEN-ELSE
 
DEClARE
   a int := 10;
   b int := 20;
   c int := 30;
BEGIN
   IF a > b and a > c THEN
        DBMS_OUTPUT.PUT_LINE('A'); 
    ELSIF b > a and b > c THEN
        DBMS_OUTPUT.PUT_LINE('B');
    ELSE 
         DBMS_OUTPUT.PUT_LINE('C'); 
       
    END IF;
END;
/


-- CASE (simple case)


-- CASE (Seached case)

-- ITERATIVE STATEMENTS (loops)
-- while
-- Used for condition based looping

-- Syntax of while 
-- WHILE condition LOOP
-- code
-- END LOOP;

-- Simple program to print numbers from 1 to n
DECLARE
    i int := 1;
BEGIN
    while i <= 10 LOOP
          DBMS_OUTPUT.PUT_LINE('Number : ' || i);
          i := i+1;
    END LOOP;
   
END;
/


-- Simple program to print numbers from n to 1
DECLARE
    i int := 10;
BEGIN
    while i > 0 LOOP
          DBMS_OUTPUT.PUT_LINE('Number : ' || i);
          i := i-1;
    END LOOP;
   
END;
/

-- Print Factors
DECLARE
    i int := 1;
    num int;
BEGIN
    num := '&num';
    while i <= num LOOP
         IF mod(num,i) = 0 THEN
           DBMS_OUTPUT.PUT_LINE(i);
         END IF;
         i := i+1;
    END LOOP;
   
END;
/

-- Count Factors
DECLARE
    i int := 1;
    num int;
    cnt int := 0;
BEGIN
    num := '&num';
    while i <= num LOOP
         IF mod(num,i) = 0 THEN
           cnt := cnt+1;
         END IF;
         i := i+1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Factors Count of ' || num || ' is : ' || cnt);
END;
/

-- Prime Number or not
DECLARE
    i int := 1;
    num int;
    cnt int := 0;
BEGIN
    num := '&num';
    while i <= num LOOP
         IF mod(num,i) = 0 THEN
           cnt := cnt+1;
         END IF;
         i := i+1;
    END LOOP;
    IF cnt = 2 THEN
       DBMS_OUTPUT.PUT_LINE(num || ' is a prime number');
    ELSE
       DBMS_OUTPUT.PUT_LINE(num || ' is not a prime number');
    END IF;
END;
/

-- DBMS_OUTPUT.PUT() 
-- buffer : Hello All This is Tulasi

BEGIN
   DBMS_OUTPUT.PUT('Hello All ');
   DBMS_OUTPUT.PUT('This is Tulasi');
   
   DBMS_OUTPUT.NEW_LINE();
END;
/

-- for (slightly different from C)

-- FOR loop_variable IN START..STOP LOOP
-- code
-- END LOOP;

-- Declaration is not necessary

BEGIN
   FOR i IN 1..10 LOOP
      DBMS_OUTPUT.PUT_LINE('Number is : ' || i);
    END LOOP;
END;
/

BEGIN
   FOR i IN 1..10 LOOP
      FOR j IN 1..5 LOOP
        DBMS_OUTPUT.PUT('*');
      END LOOP;
      DBMS_OUTPUT.NEW_LINE();
    END LOOP;
    
END;
/

-- Prints from n to 1 

BEGIN
   FOR i IN REVERSE 1..5 LOOP
      DBMS_OUTPUT.PUT_LINE('Number is : ' || i);
    END LOOP;
    
END;
/


-- basic loop (mimics the way do-while works)



-- BREAK / CONTINUE
-- EXIT / CONTINUE

SET SERVEROUTPUT ON;

BEGIN
   FOR i IN  1..5 LOOP
      DBMS_OUTPUT.PUT_LINE('Number is : ' || i);
      EXIT;
    END LOOP;
    
END;
/





BEGIN
   FOR i IN 1..5 LOOP
      IF MOD(i,2) = 0 THEN
         continue;
      END IF;
      DBMS_OUTPUT.PUT_LINE('Number is : ' || i);
    END LOOP;
    
END;
/

/*
Enter your query here.
Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
*/
SET SERVEROUTPUT ON;
DECLARE
    i int:=2;
    cnt int := 0;
    j int := 0;
    output varchar(1000);
BEGIN
   -- DBMS_OUTPUT.PUT('2');
    while i <= 1000 LOOP
       cnt := 0;
       j := 1;
       while j <= i LOOP
          IF mod(i,j) = 0 THEN
            cnt := cnt+1;
          END IF;
          j := j+1;
       END LOOP;
       IF cnt = 2 THEN
         output := output || i || '&';
       END IF;
       i := i+1;
     END LOOP;
     
     DBMS_OUTPUT.PUT_LINE(TRIM('&' FROM output));
       
       
END;
/


-- Using basic looop to print numbers from 1 to 10

DECLARE
   i int := 1;
BEGIN
   LOOP
      -- CODE
      DBMS_OUTPUT.PUT_LINE('Number is : ' || i);
      i := i+1;
      EXIT when i = 11;  -- Terminating Condition
    END LOOP;
END;
/


-- CASE (Simple Case - Switch)
-- Works on look up values

DECLARE
   day int := 1;
BEGIN
   CASE day
       WHEN 1 THEN DBMS_OUTPUT.PUT_LINE('Monday');
       WHEN 2 THEN DBMS_OUTPUT.PUT_LINE('Tuesday');
       WHEN 3 THEN DBMS_OUTPUT.PUT_LINE('Wednesday');
       WHEN 4 THEN DBMS_OUTPUT.PUT_LINE('Thursday');
       WHEN 5 THEN DBMS_OUTPUT.PUT_LINE('Friday');
       WHEN 6 THEN DBMS_OUTPUT.PUT_LINE('Saturday');
       WHEN 7 THEN DBMS_OUTPUT.PUT_LINE('Sunday');
       ELSE DBMS_OUTPUT.PUT_LINE('Invalid Input');
   END CASE;
END;
/

-- Creating user defined functions in PL/SQL

-- A function in PL/SQL should always return a value
-- A function can be called in any SQL DML statement (SELECT)
-- A function itself can have a select statement inside it
-- but those functions must not be called from SELECT statement
-- Instead you need to write another PL/SQL block to call that functions


-- Syntax :

CREATE (OR REPLACE) FUNCTION function_name(parameter_list)
RETURN datatype IS|AS

BEGIN
     -- Executable code (using parameter)
     -- RETURN statement
END;
/



-- A function to add two integers and returns its sum

CREATE OR REPLACE FUNCTION add_two (a int,b int) RETURN INT IS
sum_ int;

BEGIN
    sum_ := a+b;
   return sum_;
END;
/

-- Calling the function
-- CAlling in a select statement

select add_two(10,20) from dual;  

-- Second way is using a another PL/SQL block that triggers the function

DECLARE
   res int;


CREATE TABLE dummy_table(val1 int,val2 int);
insert into dummy_table values(10,20);
insert into dummy_table values(100,20);
insert into dummy_table values(56,20);  

select * from dummy_table;

select add_two(val1,val2) from dummy_table;


-- 1 Task 1
-- • Create and call a PL/SQL function that takes an integer and returns it’s square

CREATE OR REPLACE FUNCTION square_ (num int) RETURN INT is
res int;
BEGIN 
   res := num*num;
   return res;
END;
/

select square_(8) from dual;

DECLARE
num1 int;
res1 int;
BEGIN
   num1 := '&num1';
   res1 := square_(num1);
   DBMS_OUTPUT.PUT_LINE(res1);
END;
/

-- 2 Task 2
-- • Create and call a PL/SQL function that takes two integers and returns a boolean value
-- TRUE if first integer is a factor of second else FALSE

CREATE OR REPLACE FUNCTION is_factor (a int,b int) RETURN boolean is
BEGIN 
   IF MOD(b,a) = 0 THEN
      RETURN TRUE;
    ELSE
      RETURN FALSE;
    END IF;
END;
/

DECLARE
a int;
b int;
BEGIN
   a := '&a';
   b := '&b';
   IF is_factor(a,b) = TRUE THEN
     DBMS_OUTPUT.PUT_LINE('True');
   ELSE 
     DBMS_OUTPUT.PUT_LINE('False');
    END IF;
   
END;
/

-- 3 Task 3
-- • Create and call a PL/SQL function that takes 3 integers and returns the maximum of them

CREATE OR REPLACE FUNCTION find_max (a int,b int, c int) RETURN int is
BEGIN 
    IF a > b and a > c THEN
      RETURN a;
    ELSIF b > a and b > c THEN
      RETURN b;
    ELSE RETURN c;
    END IF;
END;
/

DECLARE
a int;
b int;
c int;
BEGIN
   a := '&a';
   b := '&b';
   c := '&c';
   DBMS_OUTPUT.PUT_LINE(find_max(a,b,c));
END;
/


-- Task 4


--CREATE OR REPLACE FUNCTION func(name varchar(20),gender varchar(6)) RETURN varchar is

-- 7 Task 7
-- • Create and call a PL/SQL function that takes a DATE doj and returns the years of experience


CREATE OR REPLACE FUNCTION get_experience(doj DATE)
RETURN INT IS
exp_ int;
BEGIN
   exp_ := FLOOR(MONTHS_BETWEEN(SYSDATE,doj)/12);
   return exp_;
END;
/

-- 10 Task 10
-- • Create and call a PL/SQL function that takes department and salary and returns bonus
-- computed on following basis


--CREATE OR REPLACE FUNCTION get_bonus(
--salary int,dept varchar,bonus_percent int) return int is
--
--BEGIN
--   CASE 
--      WHEN dept = 'HR' THEN RETURN salary+(sala
--END;
--/

select sum(salary)
from employee
where department = 'HR';

select sum(salary)
from employee
where department = 'Operations';


SET SERVEROUTPUT ON;
CREATE or REPLACE FUNCTION get_dept_salary(dept_name varchar) return int is
sum_ int;
BEGIN
--   Into keyword
      -- sum := select sum(salary) from employee where department = dept_name;  -- Not possible
   
       select sum(salary) INTO sum_ from employee where department = dept_name;
       return sum_;
END;
/

-- Another PL/SQL block to call the function
DECLARE
   res_ int;
BEGIN
   res_ := get_dept_salary('HR');
   DBMS_OUTPUT.PUT_LINE(res_);
END;
/

-- Procedures (Void Functions)

-- Stored Procedures
-- Procedures doesn't return any value
-- Procedures are primarily used to minimize the time we spend to
-- perform DELETE and UPDATE and INSERT operations on table

-- Procedures are of 2 types
-- 1. Procedures with parameters
-- 2. Procedures without parameters

-- There are three different types of parameters we can use in procedures
-- IN parameters (Inputs)
-- OUT parameters (Output)
-- IN OUT parameter (Can be both input and output)

-- Syntax of creating a procedure

-- CREATE OR REPLACE PROCEDURE pro_name[(parameter_list)] IS|AS
-- Declare Variables here
--BEGIN
--   -- CODE
--END;
--/

-- A simple procedure that prints Hello... on the screen
CREATE OR REPLACE PROCEDURE say_hello as
BEGIN
    DBMS_OUTPUT.PUT_LINE('Hello...');
END;
/

-- Procedures cannot be called from SQL statements
-- 1. Using EXEC keyword
-- 2. Calling the procedure directly in another PL/SQL block

EXEC say_hello();

BEGIN
   say_hello();
END;
/

-- Procedure that prints numbers from 1 to N
CREATE OR REPLACE PROCEDURE print_nums (n int) is
BEGIN
   FOR i IN 1..n LOOP
      DBMS_OUTPUT.PUT_LINE(i);
   END LOOP;
END;
/

EXEC print_nums(10);
EXEC print_nums(20);

-- Changing the salary
-- Updating the salary
-- Whose salary is being update (id)
-- New_salary

UPDATE employee SET salary = 85000
where id = 9;

select * from employee where id = 9;

CREATE OR REPLACE PROCEDURE upd_sal(emp_id int,new_sal int) is
BEGIN
   UPDATE employee SET salary = new_sal
   where id = emp_id;
END;
/

EXEC upd_sal(15,95000);
select * from employee where id = 15;

-- 1 Task 1
-- • Create and call a PL/SQL procedure that takes an integer n (Use IN parameter) and prints
-- all the numbers from n to 1

CREATE OR REPLACE PROCEDURE print_reverse_nums (n int) is
BEGIN
   FOR i IN REVERSE 1..n LOOP
      DBMS_OUTPUT.PUT_LINE(i);
   END LOOP;
END;
/

EXEC print_reverse_nums(10);
EXEC print_reverse_nums(20);

-- 2 Task 2
-- • Create and call a PL/SQL procedure that takes two integers a and b (Use IN parameters)
-- and prints all the numbers from a to b

CREATE OR REPLACE PROCEDURE print_num (a int, b int) is
BEGIN
   FOR i IN a..b LOOP
      DBMS_OUTPUT.PUT_LINE(i);
   END LOOP;
END;
/

EXEC print_num(10,56);
EXEC print_num(20,47);


--3 Task 3
-- • Create and call a PL/SQL procedure that takes two integers a and b (Use IN parameters)
-- and prints the factor count of each number in that range
-- • Use a PL/SQL function called get_factor_count() inside the procedure count the factors
-- of each number

CREATE OR REPLACE FUNCTION get_factor_cnt(n int) return int is
cnt int:=0;
BEGIN 
    FOR i in 1..n LOOP
       IF MOD(n,i) = 0 THEN
          cnt := cnt+1;
       END IF;
    END LOOP;
    return cnt;
END;
/
CREATE OR REPLACE PROCEDURE count_factors(a int,b int) is
BEGIN
    FOR i in a..b LOOP
        DBMS_OUTPUT.PUT_LINE('Factors of number ' || i || ' are : ' || get_factor_cnt(i));
    END LOOP;
END;
/

EXEC count_factors(10,20);
 
-- 4 Task 4
-- • Create and call a PL/SQL procedure that takes two integers a and b (Use IN parameters)
-- and prints all the prime numbers in that range
-- • Use a PL/SQL function called is_prime() inside the procedure to check the primality of
-- each number

CREATE OR REPLACE FUNCTION is_prime(n int) return boolean is
cnt int:=0;
BEGIN 
    FOR i in 1..n LOOP
       IF MOD(n,i) = 0 THEN
          cnt := cnt+1;
       END IF;
    END LOOP;
    IF cnt = 2 THEN 
       return TRUE;
    ELSE 
       return FALSE;
    END IF;
END;
/
CREATE OR REPLACE PROCEDURE print_primes(a int,b int) is
BEGIN
    FOR i in a..b LOOP
        IF is_prime(i) = TRUE THEN
           DBMS_OUTPUT.PUT_LINE(i);
        END IF;
    END LOOP;
END;
/

EXEC print_primes(10,100);

-- 5 Task 5
-- • Assume that you have an employee table with the following structure and some data in it.
-- • Writeandcall aPL/SQLprocedurethat takes emp_idandnew_salary(UseINparamters)
-- and UPDATEs the salary of the employee with given id to new_salary

CREATE OR REPLACE PROCEDURE upd_sal(emp_id int,new_sal int) is
BEGIN
   UPDATE employee SET salary = new_sal
   where id = emp_id;
END;
/

EXEC upd_sal(15,95000);


-- 6 Task 6
-- • Assume that you have an employee table with the following structure and some data in it
-- Write and call a PL/SQL procedure that takes dept_name and new_value (integer) (Use
-- IN paramters) and UPDATEs the ages of all the employees who belong the department given,
-- to new_value where age is NULL



CREATE OR REPLACE PROCEDURE upd_age(emp_id int,new_age int) is
BEGIN
   UPDATE employee SET age = new_age
   where id = emp_id and age is null;
END;
/

EXEC upd_age(15,35);

select * from employee where id = 15;


-- Triggers too Procedures that will automatically be fired upon different events (Insert | Delete | Update)

-- Triggers is nothing but a stored procedure
-- Triggers can fire upon different events automatically
-- EVENTS -> INSERT | UPDATE | DELETE

-- 3 different types of trigger can written 
-- 1. BEFORE 2. AFTER 3. INSTEAD OF

-- Uses
-- 1. Compute some values before performing inserts
-- 2. Logging
-- 3. Validating data ensuring

-- CREATE [OR REPLACE] TRIGGER trigger_name
-- [BEFORE | AFTER | INSTEAD OF][INSERT | UPDATE | DELETE]
-- ON table_name
-- [FOR EACH ROW]
-- BEGIN
--    LOGIC
-- END;


-- Employee table
-- id,name,dob,salary,age
-- Using Trigger

create table emp(
    id int primary key,
    name varchar(50),
    dob date,
    age int,
    salary int
);


-- A trigger that calculates the age and puts in the table upon insert


CREATE OR REPLACE TRIGGER trg_calc_age
BEFORE INSERT ON emp
FOR EACH ROW
BEGIN
    -- Pseudo record for newly inserting data
    -- :NEW.
    :NEW.age := FLOOR(MONTHS_BETWEEN(SYSDATE , :NEW.dob)/12);
END;
/

insert into emp(id,name,dob,salary) values(1,'Alice',TO_DATE('21-03-2003','DD-MM-YYYY'),50000);

select * from emp;

-- 2 Types of Triggers
-- 1. Statement Level Triggers
-- Executes once per statement
-- 2. ROW Level Triggers
-- Execute once per each

-- BEFORE / AFTER / INSTEAD OF Trigger
-- Before trigger executes before the execution of DML command

-- Pre calculated column values
-- Validating data before performing DML
-- Update the salary

-- After triggers are used logging,generating invoices

-- Statement Level Trigger

set serveroutput on;

CREATE OR REPLACE TRIGGER sample_trigger
BEFORE UPDATE on employee
BEGIN
  DBMS_OUTPUT.PUT_LINE('An update took place');

END;

-- Testing the Trigger
UPDATE employee 
set age = 30
where id = 1;

-- ROW LEVEL TRIGGER

CREATE OR REPLACE TRIGGER sample_trigger
BEFORE UPDATE on employee
FOR EACH ROW
BEGIN
  DBMS_OUTPUT.PUT_LINE('An update took place');

END;


CREATE OR REPLACE TRIGGER trg_calc_age
BEFORE INSERT OR UPDATE ON
FOR EACH ROW
BEGIN
   :NEW.AGE := FLOOR(months_between(sysdatem,:NEW.dob)/12);
END;
/

create table student1(
    id int,
    name varchar(20),
    date_of_joining date,
    total_fee int,
    ss_fee int
);

CREATE OR REPLACE TRIGGER trg_ss_fee
BEFORE INSERT OR UPDATE ON student1
FOR EACH ROW
BEGIN 
   :NEW.ss_fee := 0.1*(:NEW.total_fee);
END;
/

insert into student1 (id,name,date_of_joining,total_fee) values (1,'Surekha',TO_DATE('17-03-2025','DD-MM-YYYY'),50000);

select * from student1;


-- AFTER TRIGGER
-- Logging
-- Insert a new record into table called salary_change_log
-- whenever the salary of employee changed from employee table

-- We need table salary_change_log

CREATE TABLE emp_salary_log(
    
    log_id int generated as identity,
    emp_id int,
    old_salary int,
    new_salary int,
    updated_on date default sysdate
);


-- Trigger that inserts a new record in salary_log table
-- upon updating the salary on employee table


CREATE OR REPLACE TRIGGER chn_emp_sal
AFTER UPDATE OF salary ON employee
FOR EACH ROW
BEGIN
   INSERT INTO emp_salary_log(emp_id,old_salary,new_salary,updated_on)
   values (
      :NEW.id,:OLD.salary,:NEW.SALARY,sysdate
   );
END;
/

drop trigger chn_emp_sal;

select * from employee;

UPDATE employee
set salary = 70000
where id = 1;

select * from emp_salary_log;


CREATE TABLE salary_change_log(
    log_id INT GENERATED AS IDENTITY,
    emp_id INT,
    old_salary INT,
    new_salary INT,
    updated_on DATE DEFAULT SYSDATE
);

-- Trigger that inserts a new record into the salary_change_log table upon updating the salary in the employee table
CREATE OR REPLACE TRIGGER chn_emp_sal
AFTER UPDATE ON employee
FOR EACH ROW
BEGIN
    INSERT INTO salary_change_log(emp_id, old_salary, new_salary, updated_on)
    VALUES (:NEW.id, :OLD.salary, :NEW.salary, SYSDATE);
END;
/

-- Example UPDATE statement on the employee table
UPDATE employee
SET salary = 65000
WHERE id = 17;

-- Query to view the salary_change_log table
SELECT * FROM salary_change_log;


CREATE SEQUENCE nums_seq
start with 1
increment by 1;

select nums_seq.nextval from dual;

create table users_table(
    u_id int,
    u_name varchar(20),
    u_email varchar(20)
);

create table items_table(
    i_id int,
    i_name varchar(20),
    price int
    
);

create table orders_table(
    order_id int,
    u_id int,
    i_id int,
    quantity int,
    ordered_on date
);

insert into users_table values (1,'Alice','alice@gmail.com');
insert into users_table values (2,'Bob','bob@gmail.com');


insert into items_table values (1,'Laptop',55000);
insert into items_table values (2,'Mouse',1000);

insert into orders_table values (101,1,2,5,TO_DATE('17-03-2025','DD-MM-YYYY'));
insert into orders_table values (102,2,1,2,TO_DATE('18-03-2024','DD-MM-YYYY'));
insert into orders_table values (103,1,1,1,TO_DATE('17-03-2025','DD-MM-YYYY'));

select * from users_table;
select * from items_table;


create table invoice_table(
     inv_id varchar(20),
     order_id int,
     u_id int,
     i_id int,
     item_price int,
     total_price int,
     inv_date date default sysdate
);



create or replace trigger inv
after insert on orders_table
for each row
begin
   insert into invoice_table values(
      :new.order_id,
      :new.order_id,:new.u_id,:new.i_id,
      (select price from items_table where i_id = :new.i_id),
      :new.quantity*(select price from items_table where i_id = :new.i_id),
      sysdate);
end;


select * from invoice_table;


--12. Write the SQL queries for the following on a table 
--a. CREATE VIEW (An Updatable VIEW) 
--b. CREATE VIEW (A Non-Updatable VIEW) 
--c. DROP A VIEW 

set serveroutput on;

create or replace procedure sum_of_numbers 
(a in int,b in int,c out int) is
BEGIN
    c:= a+b;
end;


