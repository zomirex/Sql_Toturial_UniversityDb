



--- Transacyion 

-- نباید تعداد واحد ها بیشتر از بیست تا بشه
-- اگر شد roll back 
-- برای اینکه roll back منطقی باشه انجامش اول  insert میکنیم بعد اگه درسایی که نمره ندارن  جمع واحداشون بیشتر از 20 شد roll back


-- یه تایپ جدید تعریف می کنم که بشه لیست course id بهش داد
Create Type IdList As Table ( Ids int );


Create Procedure CourseSelection
@Sid Int,
@Cids IdList READONLY,
@Date Date 
As 
Begin
Begin Transaction
Insert Into Enrollments (StudentId ,CourseId,EnrollDate)
Select @Sid ,c.Ids,@Date From @Cids c;

Declare @SU Int ;
Select @SU = SUM(c.Units) From Enrollments e
Inner Join Courses c
On c.CourseId =e.CourseId
Where e.StudentId =@Sid And (e.Grade Is Null)

If @SU >20
Begin

RollBack;

End
Commit
End



select * from Enrollments

select * from Courses

select * from Students


-- تست اجرا
Declare @Ids IdList;
Insert @Ids Values (7);
Exec CourseSelection 2,@Ids ,'2026-7-2';
-- هم rollback کار میکنه 
-- هم commit


-- تست 
Declare @SUs Int ;
Select @SUs = SUM(c.Units) From Enrollments e
Inner Join Courses c
On c.CourseId =e.CourseId
Where e.StudentId =2 And (e.Grade Is Null)
select @SUs as UnitCount
-- اضافه کردن 



Exec UpdateGrade 2 ,1,18;
Exec UpdateGrade 2 ,2,20;
Exec UpdateGrade 2 ,3,17;
Exec UpdateGrade 2 ,9,16;
Exec UpdateGrade 2 ,10,15;
Exec UpdateGrade 2 ,7,20;

Select * From LogGrades --کار میکنه 
