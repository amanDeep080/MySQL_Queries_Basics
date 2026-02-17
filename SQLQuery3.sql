declare @a float
select @a =avg (cgpa) from student
print ('cgpa') + cast(@a as varchar (80))
if @a<=5
print (@a+2)
else 
print (@a-0.5)
select * from dept
select * from student

declare @l int
select @l= len(d_name) from dept where dept_id = 21
print('length = ') + cast(@l as varchar)
if (@l%2=0)
print('num is divisible')
else
print('num is not divisible')



