


---Trigger 2




-- جدول لاگ
Create Table LogGrades 
(
StudentId Int,
Grade Int,
ChangeDate Date,
UserName Nvarchar(50)
)-- بهتر بود ایدی یا اسم درس هم اینجا ثبت می شد


Create Trigger GradeLogger
On dbo.Enrollments
After Update
As Begin 


Insert Into LogGrades (StudentId ,Grade ,ChangeDate ,UserName)
Select StudentId ,Grade,Getdate(),SUSER_NAME() From inserted

-- نکته اینه که توی insert کردن میشه بهبه جای values( , , , , , ) ازSelect 
-- استفاده کرد ولی باید ترتیب دیتا ها مشخص باشه

End;


Select * From Enrollments

Update Enrollments Set Grade= 12 Where StudentId =2 And CourseId =1

Select * From LogGrades