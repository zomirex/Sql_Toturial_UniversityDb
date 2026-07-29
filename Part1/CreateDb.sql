-- درست کردن جدول ها 
-- اضافه کردن foreign key , pk 
-- اینجا فقط همینا کافیه

Drop Table Courses
Drop Table Students
Drop Table Professors
Drop Table Departments
Drop Table Enrollments



Create table Departments(
DepartmentId Int Identity Primary Key,
DepartmentName NvarChar(100)
)

Create table Professors (
ProfessorId Int Identity Primary Key,
FirstName NvarChar(100),
LastName NvarChar(100),
DepartmentId Int ,
FOREIGN KEY (DepartmentId)
REFERENCES Departments(DepartmentId)
)

Create table Students
(
StudentId Int Identity Primary Key,
FirstName Nvarchar(100),
LastName Nvarchar(100),
BirthDate Date,
Email Nvarchar(200) Unique,
RegisterDate DateTime Default GETDATE(),
DepartmentId Int,
FOREIGN KEY (DepartmentId)
REFERENCES Departments(DepartmentId)
)

-- اضافه کردن identity 
--Alter Table Students 
--drop column StudentId;

--ALTER TABLE Students
--ADD StudentId INT IDENTITY(1,1);


Create table Courses (
CourseId Int Identity Primary key,
CourseName Nvarchar(100),
Units Int Check(Units Between 1 AND 4),
DepartmentId Int,
ProfessorId Int,
FOREIGN KEY (DepartmentId)
REFERENCES Departments(DepartmentId),
FOREIGN KEY (ProfessorId)
REFERENCES Professors(ProfessorId)
)

Create table Enrollments (
EnrollmentId Int Identity Primary Key,
StudentId Int,
CourseId Int,
EnrollDate Date,
Grade Decimal(4,2),
FOREIGN KEY (StudentId)
REFERENCES Students(StudentId),
FOREIGN KEY (CourseId)
REFERENCES Courses(CourseId)
)