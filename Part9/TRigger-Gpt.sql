


--- Trigger

CREATE TRIGGER DeleteAllEnrollments
ON dbo.Students
AFTER DELETE
AS
BEGIN

    DELETE E
    FROM Enrollments E
    INNER JOIN deleted D
        ON E.StudentId = D.StudentId;

END;


