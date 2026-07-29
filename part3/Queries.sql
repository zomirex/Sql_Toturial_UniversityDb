-- 1 
Select * From Students

Select s.FirstName ,s.LastName,Email,s.BirthDate,s.RegisterDate , d.DepartmentName From Students s
Inner Join Departments d On s.DepartmentId=d.DepartmentId

-- 2
Select FirstName , LastName From Students
Where BirthDate > '2000-01-01'

-- 3
Select * From Students 
Where Email Is null
-- یه مشکلی هست چون constraint unique گذاشتم نمیشه چندتا null گذاشت چون ارور uniqe key میده


-- 4
Select COUNT(*) as StudentCount ,d.DepartmentName From Students s
Inner Join Departments d On d.DepartmentId = s.DepartmentId
Group By d.DepartmentName

-- 5

Select s.StudentId ,s.FirstName,s.LastName , AVG(e.Grade) as AvrageGrade From Students s 
Inner Join Enrollments e On e.StudentId = s.StudentId  
Group By s.StudentId ,s.FirstName,s.LastName

-- 6
Select e.CourseId , c.CourseName, Max(Grade) as bestGrade From Enrollments e
Inner Join Courses c On e.CourseId =c.CourseId
Group By e.CourseId ,CourseName;
--7

Select T.StudentId,s.FirstName,s.LastName ,T.CC From 
(
Select s.StudentId ,
COUNT(CourseId) as CC From Students s
Inner Join Enrollments e
On s.StudentId = e.StudentId 
Group By s.StudentId
) as T
Inner Join Students s
On s.StudentId =T.StudentId
Where CC >1
Order By T.StudentId

-- نکته اگر توی sub query ستون اسم نداشته باشه ارور میده چون از بیرون نمی تونه بهش دسترسی داشته باشه


--8
with StudentAvg as 
(
Select s.StudentId ,s.FirstName,s.LastName , AVG(e.Grade) as AvrageGrade From Students s 
Inner Join Enrollments e On e.StudentId = s.StudentId  
Group By s.StudentId ,s.FirstName,s.LastName
), 
StudentAvgByDepartmnt as
(
	Select    s.FirstName ,s.LastName ,sa.AvrageGrade,s.DepartmentId   From StudentAvg sa
	Inner Join Students s On sa.StudentId =s.StudentId
),
Ranking as
(
	
select FirstName ,LastName , 
ROW_NUMBER() Over(Partition By d.DepartmentId Order By AvrageGrade) as SR
,d.DepartmentName
From StudentAvgByDepartmnt s
Inner Join Departments d On s.DepartmentId =d.DepartmentId
)
Select FirstName ,LastName ,Sr , DepartmentName From Ranking
Where SR <=3


-- 9

Select s.StudentId ,s.FirstName,s.LastName , AVG(e.Grade) as AvrageGrade From Students s 
Inner Join Enrollments e On e.StudentId = s.StudentId  
Group By s.StudentId ,s.FirstName,s.LastName
Having AVG(e.Grade) >17

-- نکته جالب دیگه بعد Group By نمیشه where اورد 

--10
Select p.ProfessorId ,p.LastName,
p.LastName,COUNT(c.CourseId) as CC
From  Professors p
Inner Join Courses c 
On c.ProfessorId = p.ProfessorId
Group By p.ProfessorId ,p.LastName,p.LastName
Having COUNT(c.CourseId) > 1
-- هیچ کدوم بیشتر از دوتا تدریس نمی کنن 
--نکته دیگه نمیشه از alias توی Having استفاده کرد
--Having CC > 2  ارور میده 

--11
Select c.CourseId ,c.CourseName,COUNT(s.StudentId) NumberOfStudents From Students s
Inner Join Enrollments e
On s.StudentId = e.StudentId
Inner Join Courses c
On e.CourseId =c.CourseId
Group By c.CourseId ,c.CourseName
Order By NumberOfStudents Desc

--12
Select * From Students s
Where StudentId Not in (Select StudentId From Enrollments )

-- 4 تا از enrollment هارو پاک کردم که خروجی داشته باشه

--13
Select * From Courses c
Where CourseId Not in (Select CourseId From Enrollments )

--14
Select * From Enrollments

Update Enrollments set Grade = 18 
Where StudentId =1 And CourseId = 2
-- نمره یک درس دانشجو رو تغییر میده 
-- اگه بخوایم همش عوض شه فقط student id رو میدیم

-- 15
Delete Enrollments Where Grade <10;
-- خیلی خطریه بدون شرط