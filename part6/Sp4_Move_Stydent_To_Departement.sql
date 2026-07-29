

-- Sp 4
Create Procedure MoveStudentToDepartement
@Sid int ,
@Did int
As 
Begin 
Begin Try
Begin Transaction

If 
Exists 
(Select 1 From Students Where DepartmentId = @Did And StudentId =@Sid)
Begin
 RAISERROR('U must use difrent departement for this student.', 16, 1);
        Return;
End
Update Students Set DepartmentId = @Did
Where StudentId =@Sid;

Commit
End Try
Begin Catch

Select ERROR_NUMBER() AS ErrorNumber,
       ERROR_MESSAGE() AS ErrorMessage;

RollBack;
End Catch
End

Exec MoveStudentToDepartement 2, 1;

Select * From Students

Select * From Enrollments e
Inner Join Courses c On c.CourseId =e.CourseId
Where StudentId = 2