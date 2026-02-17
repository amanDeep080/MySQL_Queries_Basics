create database clg
use clg
create table student (regno int,sname varchar(30),city varchar(30),cgpa float)
drop table course
select * from student
create table student (regno int primary key, sname varchar(30), city varchar(30), cgpa float)
drop table course
alter table student add contact varchar(10)
alter table student drop column city
alter table student alter column sname varchar(100)
Sp_help student
alter table student add constraint stu_am primary key(regno)
create table Course(Coursetitle varchar(100), Coursecode varchar(20) primary key)
alter table Course add lecture_hrs int, teachers varchar(30)
alter table course add practical_hrs int
alter table course add teachers varchar(30), student varchar(30)
create table student (regno int, sname varchar(30), city varchar(30)default('Jallandhar'), cgpa float)
create table student (regno int primary key, sname varchar(30) unique, city varchar(30)default('Jallandhar'), cgpa float check (cgpa>0 and cgpa<10))
alter table course add constraint c1 unique (coursetitle),check (lecture_hrs>3 and lecture_hrs<5)
alter table course add constraint c2 default 
insert into student(regno, sname, city, cgpa) values(12219126, 'aman', 'jalandhar', 7.8)
InSeRt into student(regno, sname, city, cgpa) values(12222456, 'nitesh', 'jalandhar', 8.8)
InSeRt into student(regno, sname, city, cgpa) values(12222005, 'abhishek', 'bihar', 9.7)
InSeRt into student(regno, sname, city, cgpa) values(12546165, 'roshan', 'ludhiana', 9.8)
InSeRt into student(regno, sname, city, cgpa) values(12219465, 'ankit', 'jalandhar', 6.3)
InSeRt into student(regno, sname, city, cgpa) values(12214541, 'shabir', 'phagwara', 5.8)
InSeRt into student(regno, sname, city, cgpa) values(12216156, 'piyoosh', 'delhi', 3.8)
InSeRt into student(regno, sname, city, cgpa) values(12219158, 'utpal', 'uttar pradesh', 6.3)
InSeRt into student(regno, sname, city, cgpa) values(12211653, 'vidya', 'kerala', 9.6)
select * from student
InSeRt into student(regno, sname, city, cgpa) values(12248864, 'rahul', 'bangalore', 9.9)
InSeRt into student(regno) values(122413)
insert into student(regno, sname, city, cgpa) values(12225151,'i dont know', 'kerala',10.0)
select * from student
select getdate()
insert into student(sname, cgpa) values('aman', 2.2)
insert into student values(1221523, 'amank', 'delhi', 1.2, 132)
insert into student values(124535,'amulya','andhra',9.2,565522)
alter table student add phone int
update student set phone=122
update student set sname= 'abcde' where regno= 12219158
update student set regno=12218535 where sname= 'aman'
update student set sname= 'amandeepk', cgpa= 10.0 where regno= 1221523 
delete from student 
delete from student where sname= 'aman'
update student set cgpa = null
delete from student where cgpa <2
update student set cgpa = 6.3 where cgpa = null
select * from student
update student set city= 'varanasi' where regno= 12222456
update student set city= 'kolkata' where sname= 'ankit'
update student set city= 'trivandrum' where sname= 'i dont know'
update student set city= 'cochin' where regno= 122413
update student set sname= 'mansi', cgpa= 9.3 where regno= 122413
update student set city= 'chennai' where sname= 'aman'
update student set cgpa= 1.2 where sname= 'amandeepk'
update student set phone= 7667125 where sname='amandeepk'
insert into student values(1756489,'rashmi', 'blr', 9.8, 789556)
select sname from student
select sname from student where cgpa>9
select sname, city from student where cgpa>9
select distinct cgpa from student
select distinct sname from student
select cgpa+2 from student
select cgpa as 'last_sem',cgpa +2 'current_sem' from student
select cgpa as 'old cgpa', cgpa+5 'new cgpa' from student
select 'student name' + 'sname'+'having regno'+ cast(regno as varchar(40))+'belonging to'+ city+ 'having cgpa as'+ convert (varchar(40),cgpa) as aman from student
select sname, regno from student where cgpa >= 2 and cgpa <= 9
select sname, regno from student where city = 'bihar' or city = 'delhi' or city = 'trivandrum' or city = 'andhra'or city = 'varanasi'
select * from student
select sname, regno from student where cgpa between 2 and 9.8
select * from student where sname in ('amulya', 'abcde', 'amandeepk')
select * from student where regno in (124535,12219158,1221523)
select * from student where sname like 'a%'
select * from student where sname like '%t'
select * from student where sname like 'a%a'
select sname, regno from student where city like 'b____'
select * from student where sname like '_a%'
select distinct sname from student order by sname desc
select sname from student order by sname desc
select distinct sname from student order by sname
select * from student order by sname
select * from student
select distinct cgpa from student order by cgpa desc
select sname from student order by sname
select distinct sname from student order by sname
select distinct city from student where not(city = 'andhra') order by city
select round (cgpa,0) from student
select round (37.678,2)
select round (54.23,1)
select round (37.678,0)
select floor (16.8)
select floor (cgpa) as 'aman' from student
select ceiling(cgpa) as 'aman' from student
select ceiling (16.2) as 'aman'
select Ceiling (20.2)
select round (26.589,0), floor (26.568), ceiling (26.892)
select power (2,2)
select power (cgpa,2) from student 
select * from student
select abs(-25)
select len('aman')
select soundex ('aman')
select soundex('mansi')
select len(sname)  as 'mansi',len(city) as 'city' from student
select upper(sname) from student
select lower(sname),upper(city) from student
select lower('AMAN')
select soundex ('delhi')
select soundex ('aman')
select difference('amandeep','aman') as 'dfg'
select difference('deep','deep')
select difference('amandeep','aman')
select difference('aman','aman')
select difference('mansi','maansi')
select difference('divya','maansi')

select difference('sname','city') 
select difference('delhi','city') city from student
select difference('where','were')
select count (regno) from student where cgpa>8
select count(*) from student where cgpa>9
select * from student
select sum (cgpa) from student 
select avg(cgpa) from student
create table empolyee(emp_no int,e_name varchar(30),e_sal float,dept_no int)
insert into empolyee values(1234,'Nitesh',50000.0,101)
insert into empolyee values(1235,'piyoosh',55000.0,102)
insert into empolyee values(1236,'abhishek',60000.0,103)
insert into empolyee values(1237,'amandeep',65000.0,101)
insert into empolyee values(1238,'prince',70000.0,102)
insert into empolyee values(1239,'utpal',58000.0,103)
insert into empolyee values(12310,'roshan',57000.0,101)
insert into empolyee values(12311,'krishna',52000.0,102)
insert into empolyee values(12312,'Debandhu',48000.0,103)
insert into empolyee values(12313,'prakhar',62000.0,103)
select * from empolyee
alter table empolyee add Designation varchar(40)
update empolyee set Designation='manager' where emp_no in(1234,1235,1236)
update empolyee set Designation='manager' where emp_no in(1237)
update empolyee set Designation='clerk' where emp_no in(1238,1239,12310)
update empolyee set Designation='sub clerk' where emp_no in(12311,12312,12313)
select Designation,count(Designation) from empolyee group by Designation

select sum(e_sal+2) as 'total Salary' from empolyee 
where  e_name = 'amandeep' group by Designation

select Designation,avg(e_sal) as 'Average Salary' from empolyee group by Designation
select Designation,max(e_sal) as 'Maximum Salary' from empolyee group by Designation
create table dept(dept_id int primary key,d_name varchar(30),location varchar(50))
drop table dept
drop table emp
create table emp(e_no int primary key,e_name varchar(20),salary int,d_no int references dept(dept_id))
insert into dept values(21,'Finance','Banglore')
insert into dept values(22,'HR','Delhi')
insert into dept values(23,'digonaties','Delhi')
insert into dept values(24,'Research','Banglore')
insert into dept values(25,'Technical','pune')
insert into dept values(26,NULL,'pune')
insert into dept values(27,NULL,'Haryana')
insert into dept values(28,NULL,'Ranchi')
insert into emp values(101,'Nitesh',10000,21)
insert into emp values(102,'piyoosh',5000,22)
insert into emp values(103,'abhishek',8000,21)
insert into emp values(104,'prince',7000,NULL)
insert into emp values(105,'sahi',6000,NULL)
insert into emp values(106,'shabbir',6500,NULL)
select * from emp
select * from emp , dept
select * from emp full outer join dept on emp.d_no=dept.dept_id
select * from emp
select * from dept
select e_name,location from emp inner join dept on emp.d_no=dept.dept_id where salary>2000
select e_name,salary from emp inner join dept on emp.d_no=dept.dept_id where d_name='HR'
select * from dept
select * from emp
select * from emp full outer join dept on emp.d_no=dept.dept_id
select * from dept
select * from emp
select * from emp right outer join dept on emp.d_no=dept.dept_id
select * from emp left outer join dept on emp.d_no=dept.dept_id
select * from dept
select * from emp
create view v4 as select e_name, location from emp inner join dept on emp.d_no=dept.dept_id where salary>2000
create view v1 as select * from emp full outer join dept on emp.d_no=dept.dept_id
create view v2 as select * from emp right outer join dept on emp.d_no=dept.dept_id
create view v3 as select * from emp left outer join dept on emp.d_no=dept.dept_id




create view va9 as select * from student where cgpa>2
select * from va9




select * from v2
select * from v3
select * from v4
create view v6 as select e_name,e_no from emp
select * from v6
create view v7 as select * from emp where salary>5000
select * from v7
select * from student
create view v9 as select sname,regno,city from student
select * from student
create table fee (student_no int primary key, fee_amount int, fee_date date, fee time , fee_no int)
drop table fee
select * from fee
select SYSDATE()
select getdate()
select CURRENT_TIMESTAMP as 'time'
insert into fee values(124535, 10000, '02:24:44', 123)
insert into fee (student_no, fee_amount, fee_date, fee, fee_no )values(12222456, 20000,curdate(), curtime() ,124)
insert into fee values(12219465, 10070,  125)
insert into fee values(145789, 10079, 12/10/2004, 126)
insert into fee values(1756489, 15000, 12/10/2072, 127)
insert into fee values(122413, 10700, 12/10/2004, 128)
insert into fee values(12455, 10900, 12/10/2007, 129)
insert into fee values(1235, 10200, 12/10/2009, 130)
insert into fee values(14535, 10300, 12/10/2009, 13)


declare @x int, @y float, @z varchar (50)
set @x=5 
set @y = 4.5
set @z = 'Aman'
print @x
print @y
print @z

declare @length int, @breadth int
set @length=5
set @breadth=4
print @length * @breadth

create procedure calculate
as
declare @c int = 2, @length int, @breadth int, @p int
set @length = 5
set @breadth = 4
set @p = @c*(@length + @breadth) 
print @p
exec calculate
declare @x int=5, @y float=4.2
print 'x='+cast( @x as varchar)
print 'y='+cast( @y as varchar)
create table aman(roll_no int primary key, name varchar(30),fee float)
create table hospital (patient_id int primary key, patient_name varchar(50), receipt_no int references aman (roll_no))
insert into aman values (12,'deep', 120.30)
insert into aman values (13,'nitesh', 1450.32)
insert into aman values (14,'piyu', 1750.30)
insert into aman values (15,'sakshi', 7820.30)
insert into hospital values (1,'priya', 13)
insert into hospital values (8,'mjhsc', 12)
insert into hospital values (5,'dcnbd', null)
insert into hospital values (7,'dscjh', 15)
select * from aman
select * from hospital
drop table hospital
insert into hospital values (19,'priya', 13)

declare @num int = 16
if (@num>17)
print('number is greater')
else
print('number is less')

declare @num int = 17
if (@num%2=0)
print('number is even')
else
print('number is odd')

declare @num float
select @num=avg(cgpa)from student
print('cgpa') + cast(@num as varchar)

declare @n int
select @n = count(*) from student
print('total number of records')+cast (@n as varchar (80))
declare @aman varchar(80)
Declare @deep int
select @aman=sname from Student where cgpa > 6
select @deep= regno from student where cgpa >6
print ('sname='+ cast(@aman as varchar))
print('regno:'+ cast (@deep as varchar))
select * from student
declare @a int =1;
while @a<=10
begin
if(@a%2=0)
print ('num is divi')
else
print('num is not divi')
end
DECLARE @X INT =1, @PRO INT =1, @I2 INT =1;
WHILE(@X <=5)
Begin
PRINT 'The table of '+ cast(@X as varchar)+ ':'
WHILE (@I2 <= 10)
BEGINSET @PRO = @X * @I2;
PRINT cast(@X as varchar) + '*' + cast(@I2 as varchar) + '=' +cast (@PRO as varchar)
Set @I2 = @I2+1;
ENDSet @X = @X+1;
set @I2 = 1;
end
declare @i int = 1
while @i <= 10
begin
print @i
set @i = @i+1
end
declare @a int =20
while @a<=50
BEGIN
if(@a%2=0)
begin
print cast(@a as varchar)+'is even'
END
set @a=@a+1
END
select * from student
declare @a int = 1, @b int 
select count(*) from student
CREATE PROCEDURE p6
AS
BEGIN
DECLARE
@I INT=1,@R INT =1,@N INT =5
WHILE(@I<=@N)
BEGIN
SET @R=@R*@I
SET @I+=1
END
PRINT @R
END
GO
EXEC P6


create procedure calculate
as
declare @c int = 2, @length int, @breadth int, @p int
set @length = 5
set @breadth = 4
set @p = @c*(@length + @breadth)
print @p
exec calculate

create procedure mfcbhj
as
declare @a int = 2, @b int = 3, @c int
set @c = @a+@b
print @c
exec mfcbhj

create procedure qqqqqq
as 
declare @a int, @p int = 14, @r int=4, @t int=12, @x int =100
set @a= @p*@r*@t/@x
print @a
exec qqqqqq 

create procedure ggg
as
declare @a int=5,@b int = 1, @c int=1
while (@c<=@a)
begin
set @b= @b*@c
set @c = @c+1
end
print @b
go
exec ggg

create procedure amandeep
as
declare @m int = 4, @b int = 1, @c int = 1
while (@c<=@m)
begin
set @b = @b*@c
set @c=@c+1
end 
print @b
go 
exec amandeep


create table maan(id int, m_date time default getdate())
insert into maan(id) values (123)
select * from maan
drop table maan