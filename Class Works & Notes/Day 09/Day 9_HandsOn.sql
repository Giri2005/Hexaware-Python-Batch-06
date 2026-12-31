-- Day 09
-- Views

Use TMS_Data;

Select * from Learner;

-- Learner Table less Details
Create View vw_Learner as
Select Learner_ID, Learner_Name,Age from Learner;

Select * from vw_Learner;

-- Learner Table with Course Details
Create View vw_Learner_Enrollment as
SELECT L.Learner_ID, C.Course_Name, B.Batch_Name, E.Enrollment_Date
FROM Learner L JOIN Enrollment E ON E.Learner_ID = L.Learner_ID
JOIN Batch B ON B.Batch_ID = E.Batch_ID JOIN Course C ON B.Course_ID = C.Course_ID;

Select * from vw_Learner_Enrollment;

-- Own View Creation (Learner Details With Assessment Score)
create view vw_Learner_Assessment as
Select L.Learner_ID,L.Learner_Name,C.Course_Name,E.Enrollment_ID,A.Score_ID,A.Score from Learner L Join
Enrollment E on E.Learner_ID=L.Learner_ID Join Batch B on B.Batch_ID=E.Batch_ID Join
Course C on C.Course_ID=B.Course_ID Join Assessment_Score A on A.Enrollment_ID=E.Enrollment_ID;

Select * from vw_Learner_Assessment;

-- Update View
Alter view vw_Learner_Assessment as
Select L.Learner_ID,L.Learner_Name,C.Course_Name,E.Enrollment_ID,A.Score_ID,A.Score,A.Maximum_Score from Learner L Join
Enrollment E on E.Learner_ID=L.Learner_ID Join Batch B on B.Batch_ID=E.Batch_ID Join
Course C on C.Course_ID=B.Course_ID Join Assessment_Score A on A.Enrollment_ID=E.Enrollment_ID;

Select * from vw_Learner_Assessment;

-- Drop View
Drop View vw_Learner;

-- With Check Option in Views
CREATE VIEW vw_Salem_learners AS
SELECT Learner_ID, Learner_Name, Email, City
FROM Learner WHERE City = 'Salem' WITH CHECK OPTION;

Select * from Learner;
Select * from vw_Salem_learners;

-- It throws Error since the it have invalid Id, for Valid it throws error since cheack option is given on update of City
UPDATE vw_Salem_learners
SET City='Salem'
WHERE Learner_ID = 104;

-- Task 01 

-- 1. Create vw_course_details showing Course ID, Course Name, Duration and Fee.

Create view vw_course_details as
Select Course_ID,Course_Name,Duration,Course_Fee from Course;

-- 2. Create vw_trainer_batches showing Trainer Name and Batch Name.
create view vw_trainer_batches as
Select T.Trainer_Name, B.Batch_Name from Batch B join 
Trainer T on T.Trainer_ID=B.Trainer_ID;

-- 3. Create vw_learner_enrollment showing learner, course and batch details.
create view vw_learner_enrollment as
Select L.Learner_ID,L.Learner_Name,C.Course_ID,C.Course_Name,B.Batch_ID,B.Batch_Name
from Learner L Join Enrollment E on L.Learner_ID=E.Learner_ID Join
Batch B on B.Batch_ID=E.Batch_ID Join Course C on C.Course_ID=B.Course_ID;

-- 4. Alter one view to add another column.
Alter view vw_trainer_batches as
Select T.Trainer_ID,T.Trainer_Name,B.Batch_ID,B.Batch_Name from Batch B join 
Trainer T on T.Trainer_ID=B.Trainer_ID;

-- 5. Execute all views and verify the results.
Select * from vw_course_details;
Select * from vw_trainer_batches;
Select * from vw_learner_enrollment;

-- Business Senarios
CREATE OR ALTER VIEW vw_learner_progress AS 
SELECT L.Learner_ID,L.Learner_Name,C.Course_Name, COUNT(A.Score_ID) AS Total_Assessments,
AVG(CAST(A.Score AS DECIMAL(10,2))) AS Average_Score FROM Learner L
JOIN Enrollment E ON L.Learner_ID = E.Learner_ID JOIN Course C
ON E.Course_ID = C.Course_ID LEFT JOIN Assessment_Score A
ON E.Enrollment_ID = A.Enrollment_ID GROUP BY L.Learner_ID, L.Learner_Name, C.Course_Name;
 
SELECT * FROM vw_learner_progress;
 
 
CREATE OR ALTER VIEW vw_course_utilization AS
SELECT C.Course_ID,C.Course_Name,COUNT(DISTINCT B.Batch_ID) AS Total_Batches,
COUNT(E.Enrollment_ID) AS Total_Enrollments FROM Course C
LEFT JOIN Batch B ON C.Course_ID = B.Course_ID
LEFT JOIN Enrollment E ON B.Batch_ID = E.Batch_ID
GROUP BY C.Course_ID,C.Course_Name;
 
SELECT * FROM vw_course_utilization;
 
 
CREATE OR ALTER VIEW vw_trainer_load AS
SELECT T.Trainer_ID,T.Trainer_Name,COUNT(DISTINCT B.Batch_ID) AS Total_Batches,
COUNT(E.Enrollment_ID) AS Total_Learners FROM Trainer T
LEFT JOIN Batch B ON T.Trainer_ID = B.Trainer_ID
LEFT JOIN Enrollment E ON B.Batch_ID = E.Batch_ID
GROUP BY T.Trainer_ID,T.Trainer_Name;
 
SELECT * FROM vw_trainer_load;

-- Cursor
/*
cursor.execute("Select * from vw_learner_progress")
for row in cursor.fetchall():
    print(row)
*/

-- Stored Procedure
Create or Alter Procedure sp_get_all_learners as Begin Select * from Learner; End;

exec sp_get_all_learners;

-- Display learners from a particular city
CREATE PROCEDURE sp_get_learners_by_city @City VARCHAR(50)
AS BEGIN SELECT * FROM Learner WHERE City = @City;
END;

EXEC sp_get_learners_by_city @City = 'Salem';

-- Display course details along with the trainer and batch information.
CREATE PROCEDURE sp_get_course_details AS
BEGIN SELECT C.Course_ID,C.Course_Name,B.Batch_ID,
B.Batch_Name,T.Trainer_Name FROM Course C
JOIN Batch B ON C.Course_ID = B.Course_ID
JOIN Trainer T ON B.Trainer_ID = T.Trainer_ID;
END;

EXEC sp_get_course_details;

-- Display each learner's enrollment details along with their course and batch information.
CREATE PROCEDURE sp_get_learner_enrollments AS
BEGIN SELECT L.Learner_ID,L.Learner_Name,
C.Course_Name,B.Batch_ID,B.Batch_Name,
E.Enrollment_Date FROM Learner L
JOIN Enrollment E ON L.Learner_ID = E.Learner_ID
JOIN Batch B ON E.Batch_ID = B.Batch_ID
JOIN Course C ON B.Course_ID = C.Course_ID;
END;

EXEC sp_get_learner_enrollments;

---- Input parameters
 
CREATE OR ALTER PROCEDURE sp_get_learner_by_id @Learner_ID INT AS
BEGIN SELECT * FROM Learner WHERE Learner_ID = @Learner_ID;
END;
 
-- Execute:
 
EXEC sp_get_learner_by_id @Learner_ID = 101;
 
---- Output parameters
CREATE OR ALTER PROCEDURE sp_get_learner_count @Total INT OUTPUT AS
BEGIN SELECT @Total = COUNT(*) FROM Learner;
END;
 
-- Execute:
 
DECLARE @Count INT; 
EXEC sp_get_learner_count @Total = @Count OUTPUT;
SELECT @Count AS Total_Learners;

-- Task 2
-- write a stored procedure who accepts age and share the people with elder then that person
Create or Alter Procedure sp_get_learners_above_age @Age Int As
Begin Select * from Learner where age>@Age;
End;

Exec sp_get_learners_above_age @Age=22;

-- Print
Declare @Total int;
Select @Total=Count(*) from Learner;
Print @Total;


-- Using If/Else
Declare @Total int;
Select @Total=Count(*) from Learner;
If @Total>4
Begin
Print 'Sufficient Learner Record'
End
Else
Begin
print 'More Learner Records Required'
End;

-- Using Case
Select Learner_Name,Age, Case When Age<18
Then 'Minor' When Age between 18 and 30 Then 'Young Adult'
When Age between 31 and 60 Then 'Adult' Else 'Senior Citizen' End as Age_Category from Learner;

-- Using While Loop
Declare @Counter int =1;
While @Counter<=10
Begin
Print @Counter*2
Set @Counter=@Counter+1
End;

-- Error Handling
Begin Try
Declare @Num int =10;
Declare @Res int;

Set @Res=@Num/0;
Print @Res;
End Try
Begin Catch
Print 'An Error Occured';
Print Error_Message();
End Catch;

/* 
Error Handling Functions
Error_Message()
Error_Number()
Error_Line()
Error_Procedure()
Error_Severity()
*/

-- Throw Error
Declare @Total int=1;
If @Total<=10
Begin; 
Throw 50001,'Valid Enrollment Request',1;
End

-- Capstone HandsOn (Scalar Function)
-- Data Insertion (Feed)
INSERT INTO Attendance
    (Attendance_ID, Enrollment_ID, Attendance_Date, Attendance_Status)
VALUES
-- Enrollment 1
(6, 1, '2026-12-19', 'Present'),
(7, 1, '2026-12-20', 'Present'),
(8, 1, '2026-12-21', 'Present'),

-- Enrollment 2
(9, 2, '2026-12-19', 'Present'),
(10, 2, '2026-12-20', 'Absent'),
(11, 2, '2026-12-21', 'Present'),

-- Enrollment 3
(12, 3, '2026-12-19', 'Present'),
(13, 3, '2026-12-20', 'Absent'),
(14, 3, '2026-12-21', 'Absent'),

-- Enrollment 4
(15, 4, '2026-12-19', 'Present'),
(16, 4, '2026-12-20', 'Present'),
(17, 4, '2026-12-21', 'Present'),

-- Enrollment 5
(18, 5, '2026-12-19', 'Present'),
(19, 5, '2026-12-20', 'Absent'),
(20, 5, '2026-12-21', 'Absent');

SELECT *
FROM Attendance
ORDER BY Enrollment_ID, Attendance_Date;

-- Execution
CREATE OR ALTER FUNCTION fn_attendance_percentage (@Enrollment_ID INT)
RETURNS DECIMAL(5,2)
AS
BEGIN
    DECLARE @Total INT, @Attended INT;
    SELECT @Total = COUNT(*), @Attended = SUM(CASE WHEN Attendance_Status IN ('Present','Late') 
    THEN 1 ELSE 0 END) FROM Attendance WHERE Enrollment_ID = @Enrollment_ID;
    IF @Total = 0 RETURN 0;
    RETURN (@Attended * 100.0) / @Total;
END;

SELECT Enrollment_ID, dbo.fn_attendance_percentage(Enrollment_ID) AS Attendance_Percentage FROM Enrollment;

-- Task 3
-- sp_generate_batch_report: course name,trainer name and total learners
CREATE OR ALTER PROCEDURE sp_generate_batch_report AS 
BEGIN SELECT C.Course_Name, T.Trainer_Name, 
COUNT(E.Learner_ID) AS Total_Learners FROM Batch B 
JOIN Course C ON B.Course_ID = C.Course_ID 
JOIN Trainer T ON B.Trainer_ID = T.Trainer_ID 
LEFT JOIN Enrollment E ON B.Batch_ID = E.Batch_ID 
GROUP BY C.Course_Name, T.Trainer_Name; END;

EXEC sp_generate_batch_report;

-- Tasks
-- Management wants to identify every learner whose attendance is below 75% and create a counselling follow-up record.
CREATE TABLE Counselling_Followup (Followup_ID INT IDENTITY(1,1) PRIMARY KEY, 
Enrollment_ID INT NOT NULL, Learner_ID INT NOT NULL, Batch_ID INT NOT NULL, 
Attendance_Percentage DECIMAL(5,2), Followup_Date DATETIME DEFAULT GETDATE(), 
Followup_Status VARCHAR(30) DEFAULT 'Pending', FOREIGN KEY (Enrollment_ID) 
REFERENCES Enrollment(Enrollment_ID), FOREIGN KEY (Learner_ID) 
REFERENCES Learner(Learner_ID), FOREIGN KEY (Batch_ID) REFERENCES Batch(Batch_ID));

-- SP for Given Senario
CREATE OR ALTER PROCEDURE sp_flag_low_attendance AS 
BEGIN DECLARE @Enrollment_ID INT, @Learner_ID INT, @Batch_ID INT, @Percentage DECIMAL(5,2); 
DECLARE attendance_cursor CURSOR FOR SELECT E.Enrollment_ID, E.Learner_ID, E.Batch_ID 
FROM Enrollment E; OPEN attendance_cursor; FETCH NEXT FROM attendance_cursor 
INTO @Enrollment_ID, @Learner_ID, @Batch_ID; WHILE @@FETCH_STATUS = 0 
BEGIN SET @Percentage = dbo.fn_attendance_percentage(@Enrollment_ID); 
IF @Percentage < 75 BEGIN INSERT INTO Counselling_Followup (Enrollment_ID, Learner_ID, Batch_ID, Attendance_Percentage) 
VALUES (@Enrollment_ID, @Learner_ID, @Batch_ID, @Percentage); END; 
FETCH NEXT FROM attendance_cursor INTO @Enrollment_ID, @Learner_ID, @Batch_ID; END; 
CLOSE attendance_cursor; DEALLOCATE attendance_cursor; END;

EXEC sp_flag_low_attendance;

-- OutPut
SELECT * FROM Counselling_Followup;