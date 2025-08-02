create Database CollegeDB2;
use CollegeDB2;
-- Create Students table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    email VARCHAR(50),
    major VARCHAR(50),
    enrollment_year INT
);

-- Create Courses table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credit_hours INT,
    department VARCHAR(50)
);

-- Create StudentCourses table for enrollment
CREATE TABLE StudentCourses (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Insert sample data
INSERT INTO Students VALUES 
(1, 'John Doe', 'john@example.com', 'Computer Science', 2020),
(2, 'Jane Smith', 'jane@example.com', 'Mathematics', 2021),
(3, 'Mike Johnson', 'mike@example.com', 'Physics', 2020);

INSERT INTO Courses VALUES
(101, 'Database Systems', 3, 'CS'),
(102, 'Calculus II', 4, 'MATH'),
(103, 'Quantum Physics', 4, 'PHYSICS');

INSERT INTO StudentCourses VALUES
(1, 1, 101, 'Fall 2023', 'A'),
(2, 1, 102, 'Spring 2024', 'B'),
(3, 2, 102, 'Fall 2023', 'A'),
(4, 3, 103, 'Spring 2024', 'B+');

-- Simple view
CREATE VIEW CS_Students AS
SELECT student_id, student_name, email
FROM Students
where major = 'Computer Science';

Select * FROM CS_Students;

--complex view (From multiple table with Joins)
Create View dbo.StudentEnrollements AS
Select s.student_name, c.course_name, sc.semester, sc.grade
from dbo.Students s
Inner join dbo.StudentCourses sc on s.student_id = sc.student_id
Inner join dbo.Courses c on sc.course_id = c.course_id;

Select * From dbo.StudentEnrollements;

--Join and INeer join are exactly same, so inner is used for clarity
--Query and modify view
Select top 3 * from dbo.StudentEnrollements;

-- Update student's email via the view
UPDATE CS_Students
SET email = 'newemail@example.com'
WHERE student_id = 1;

select *from CS_Students;

--updating data through a view
BEGIN TRANSACTION
    update dbo.CS_Students
    SET email='John_deo@gmail.com'
    where student_id=1;
--verify the update operation
Select *from dbo.CS_Students Where student_id=1;
RollBack Transaction --undoing the changes

--IRCTC Servers, Instead of doing every small changes in my main system, we have views that works as data
--where we can make local changes and later on when they are permanent they are updated in the Main DB

--Limitations of Views(IMP)

--Attempting to update a complex view using error handling
BEGIN TRY
    BEGIN TRANSACTION;
        UPDATE dbo.StudentEnrollements
        SET Grade = 'A+'
        WHERE student_name = 'John Doe' And course_name = 'Database Systems';
    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION;
    PRINT 'ERROR occured...!!' + ERROR_MESSAGE();
END CATCH;


--Altering a view(MSSQL uses CREATE or ALTER in newer version)
--For older version, we need to DROP and CREATE

IF EXISTS (SELECT * FROM sys.views WHERE name='CS_Students' AND schema_ID = schema_ID('dbo'))
DROP VIEW dbo.CS_Students;

CREATE VIEW dbo.CS_Students AS
SELECT student_id, student_name, email, enrollment_year
FROM dbo.Students
where major = 'Computer Science';

Select * FROM CS_Students;

--view Metadata in MS SQL
--Get view defination
SELECT OBJECT_DEFINITION(OBJECT_ID('dbo.CS_Students')) AS ViewDefinition;

--List all views in the database
Select name as ViewName, create_Date, modify_date
FRom sys.views
where is_ms_shipped = 0
Order by name;

--Alter View
Alter View CS_Students AS
Select student_id,student_name,email,major,enrollment_year from Students
where major='Computer Science';







