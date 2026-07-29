Select
*
From
Enrollments e
Inner Join Students s
On s.StudentId = e.StudentId
Inner Join Courses c
On c.CourseId =e.CourseId
Inner Join Professors p
On c.ProfessorId =p.ProfessorId
Inner Join Departments d
On d.DepartmentId = s.DepartmentId
Order By p.ProfessorId


-- دانشجو داریم که درسی نداره
-- درسی هم داریم که دانشجو نداره  
-- برای این دوتا حتما full join 


Select * From Enrollments e
Right Join Courses c
On c.CourseId = e.CourseId
Full Join Students s
On s.StudentId = e.StudentId
Left Join Professors p
On p.ProfessorId = c.ProfessorId
Inner Join Departments d
On d.DepartmentId = c.DepartmentId

-- نسخه نهایی

Select * From Students s
Left Join Departments d
On s.DepartmentId =d.DepartmentId
Right Join Enrollments e
On e.StudentId =s.StudentId
Full Join Courses c
On c.CourseId =e.EnrollmentId