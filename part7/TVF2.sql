


-- Function TVF
go
Create or alter Function StudentCoursesList 
(
@Sid int
)
Returns Table
As
Return
(
Select e.CourseId ,c.CourseName ,
ROW_NUMBER()Over(Order By e.CourseId ) as ItemN
From Enrollments e
Inner Join Courses c
On c.CourseId =e.CourseId
Where StudentId =@Sid
)

-- اگر دستور ساخت چیزی داریم و ارور 
--Incorrect syntax: 'CREATE FUNCTION' must be the only statement in the batch.
--داد قبلو بعدش go بزاریم حل میشه البته مشکل خاصی تو اجراش بوجود نمیاد

go


Select * From StudentCoursesList(2) -- فقط اونایی که tvf هستن رو میشه اینجوری برگردوند
Select  dbo.StudentCoursesList(2) as ff; -- این غلطه!!


