
-- SP 2
Create Procedure UpdateGrade 

@SId Int ,
@CId Int ,
@Grade Int

As 
Begin
Update Enrollments set Grade = @Grade
Where StudentId =@SId And CourseId =@CId;
End



Select * From Enrollments
Exec UpdateGrade 1 ,2 ,18;

