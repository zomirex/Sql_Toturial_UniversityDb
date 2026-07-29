

--- CTE 3تا 


--CTE1
With StudentRanking as 
(
Select StudentId, AVG(Grade) as Avrage From Enrollments  
Group By StudentId
)
Select 
s.StudentId ,s.FirstName,s.LastName,
Avrage,ROW_NUMBER() Over( Order by Avrage Desc ) as Ranking
From StudentRanking sr
Inner join Students s
On sr.StudentId =s.StudentId

--CTE 2
With GroupAvg As
(
Select c.DepartmentId ,Avg(Grade) as DepAvg
From Enrollments e
Inner Join Courses c
On c.CourseId =e.CourseId 
Group By c.DepartmentId
), 
 StudentAvg as 
(
Select StudentId, AVG(Grade) as Avrage
From Enrollments  
Group By StudentId
)
Select 
s.StudentId,s.FirstName ,
s.LastName ,sa.Avrage,
g.DepAvg 
From Students s
Inner Join GroupAvg g
On g.DepartmentId =s.DepartmentId
Inner Join StudentAvg sa
On sa.StudentId =s.StudentId
where sa.Avrage >g.DepAvg

--CTE3

With EnrollmentsCount as
(
Select CourseId , COUNT(StudentId) as CourseEnrollmentCount From Enrollments
Group By CourseId
)
select Top(3) c.CourseName ,e.CourseEnrollmentCount From EnrollmentsCount e
Inner Join Courses c
On c.CourseId =e.CourseId
Order By e.CourseEnrollmentCount Desc