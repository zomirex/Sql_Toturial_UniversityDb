


-- Sp 3


Create Procedure ShowStudentResualts
@SId int
As
Begin 

Select c.CourseName ,
e.Grade,
CONCAT(p.FirstName ,p.LastName) as ProfessorName,
c.Units
From 
Enrollments e

Inner Join Courses c
On e.CourseId = c.CourseId

Inner Join Professors p
On p.ProfessorId =c.ProfessorId

Where e.StudentId = @SId
End

Exec ShowStudentResualts 10;