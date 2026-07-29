-- View 
-- 1
Create View CSStudents
As
Select * From Students 
Where DepartmentId = 1 
--1 آیدی رشته مهندسی کامپیوتر
Select * From CSStudents



-- 2
Create View AvrageOfStudentsGrade
As
Select s.StudentId ,s.FirstName ,s.LastName ,AVG(e.Grade) as AvrageGrade From Enrollments e
Inner Join Students s
On e.StudentId = s.StudentId
Group By s.StudentId ,s.FirstName ,s.LastName

Select * From AvrageOfStudentsGrade
-------------
Create View AvrageOfAllStudentsGrade
As
Select AVG(e.Grade) as AvrageGradeOfAll From Enrollments e
Inner Join Students s
On e.StudentId = s.StudentId

Select * From AvrageOfAllStudentsGrade
---------------

