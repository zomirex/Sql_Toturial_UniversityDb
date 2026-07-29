


--- Index 
sp_helpindex Students ;
sp_helpindex Enrollments;
-- Email
Create Index EmailIndex
On dbo.Students(Email)

SET STATISTICS TIME ON;

Select * From Students where Email ='mohammad@test.com'

SET STATISTICS TIME OFF;



-- StudentId
Create Index StudentIdIndex
On dbo.Students(StudentId)

SET STATISTICS TIME ON;

Select * From Students where StudentId =5

SET STATISTICS TIME OFF;

-- CourseId
Create Index CourseIdIndex
On dbo.Enrollments(CourseId)
SET STATISTICS TIME ON;

Select * From Enrollments where CourseId = 5

SET STATISTICS TIME OFF;

-- زمان اجرای کوعری هامم چون دیتا کم داشتن زیاد متفاوت نبود با بدون index 

-- نکته جدولا خودشون روی pk cluster index داشتن 