--- Store Procedure ها 



Alter Procedure InsertEnrollment

@SId Int,
@CId Int
As
Begin

If EXISTS (
        Select 1
        From Enrollments
        Where StudentId = @SId
          And CourseId = @CId)
    Begin
        RAISERROR('Enrollment already exists.', 16, 1);
        Return;
    End
Insert Into Enrollments
(CourseId , StudentId ,EnrollDate) 
Values (@CId,@SId,GETDATE())
End



Select * From Enrollments

Exec InsertEnrollment 1,5;


