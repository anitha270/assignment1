 --DEPARTMENT TABLE
create table Departments
(
DepartmentID int primary key,
DepartmentName varchar(50) not null unique)
select *from Departments

insert into Departments(DepartmentID , DepartmentName)
select 1,'computer science'

insert into Departments(DepartmentID , DepartmentName)
select 2,'mechamical'

insert into Departments(DepartmentID , DepartmentName)
select 3,'electical'

insert into Departments(DepartmentID , DepartmentName)
select 4,'civils'

insert into Departments(DepartmentID , DepartmentName)
select 5,'Electronics'

select *from Departments

--STUDENT TABLE
create table students
(studentID int primary key,
Name varchar(50) not null,
Age int check(Age>=17),
DepartmentID int, foreign key(DepartmentID) references Departments(DepartmentID));
 select * from students

 insert into students(studentID,Name,Age,DepartmentID)
 values(101,'akhilesh',21,1),
 (102,'hasini',18,3),
 (103,'manoj',19,4),
 (104,'thanmayi',20,5),
 (105,'shrija',23,2)
 select * from students

 --COURSE TABLE
 create table Courses
 (CourseID int primary key,
 CourseName varchar(50) not null,
 DepartmentID int, foreign key (DepartmentID) references Departments(DepartmentID))

 select * from Courses

 insert into Courses(CourseID,CourseName,DepartmentID)
 values (201,'DBMS',1),
 (202,'Thermodynamics',2),
 (203,'Circuits',3),
 (204,'Stuctures',4),
 (205,'Ai',5)

select * from Courses

--WHERE & OPERATORS
select * from students where Age>20

select C.CourseName from Courses C join Departments D on C.DepartmentID=D.DepartmentID
where D.DepartmentName	='computer science'

select S.Name ,S.Age from students S join Departments D on S.DepartmentID=D.DepartmentID where D.DepartmentName='Electronics'

select * from students as S where age between 18 and 22

--INNER JOIN
select S.Name as studentName,D.DepartmentName from students S 
inner join Departments D on S.DepartmentID=D.DepartmentID 

--LEFT JOIN
select C.CourseName ,D.DepartmentName from Courses C 
left join Departments D on C.DepartmentID=D.DepartmentID

--RIGHT JOIN
select S.Name as studentName, C.CourseName from students S 
right join Courses C on S.DepartmentID=C.DepartmentID





