--- Triggers

Alter Trigger DeleteAllEnrollments
ON dbo.Students
Instead Of Delete
As
Begin
Delete E From Enrollments E
Where StudentId In 
(
Select StudentId From deleted
)

    Delete S
    FROM Students S
    Where StudentId in
    (
    Select StudentId From deleted
    )
End;
-- gpt گفت این فقط enrollment های یدونه رو حذف می کنه 
-- اگه چندتا باشه فقط اخری رو حذف می کنه
-- اول بهتره یه بار توی instead of select بزاریم که ببینیم چه اتفاقی میوفته
Delete Students where StudentId =1

select * from students

select * from Enrollments
-- تا الان کار نکرد چون به یه جدول دیگه اشاره داره forign key پس باید از instead استفاده کنم که اول enrollment ها حذف شه بعد Student