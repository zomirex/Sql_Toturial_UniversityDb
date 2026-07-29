
-- Function 1 Scalar

Create Function GetStudentAvg (@Sid Int)
Returns Decimal (4,2)
As
Begin

Declare @res Decimal (4,2);

Select @res = AVG(Grade) 
From Enrollments 
Where StudentId =@Sid

Return @res;
End;

Select dbo.GetStudentAvg(3) as savg;

-- نمی دونم چرا ولی وقتی func ساخته هم میشه باز ارور میده ولی اجرا میشه
-- نگته حتما نیاز نیست که هر چیزی که توی group by هست توی select هم باشه اگه نباشه هم مشکلی نیست ولی اگه چیزی باشه که توی group by نیست ارور میده Aggreagate func ها هم اکی هستن تا جایی که فهمیدم