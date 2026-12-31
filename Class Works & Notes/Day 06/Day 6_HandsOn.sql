-- Day 6 HandsOn
USE TMS_DATA;

exec sp_help 'Learner';

Select Learner_name , Upper(Learner_name) as UP_Name from Learner;

Select Learner_name , Lower(Learner_name) as LW_Name from Learner;

Select Learner_name , len(Learner_name) as LEN_Name from Learner;

Select Learner_name,City, Concat(Learner_name,City) as Details from Learner;

Select Learner_name , Substring(Learner_name,2,5) as first_Name from Learner;

Select Learner_name , ltrim(rtrim(Learner_name)) as UP_Name from Learner;

Select GetDate() as Current_Date_Time;

Select Enrollment_ID,Enrollment_Date, Year(Enrollment_Date) as En_Year, Month(Enrollment_Date) as En_Month from Enrollment;

Select Course_Name, Course_Fee, Round(Course_Fee*0.18,2) as Cal_Amount, CEILING(Course_Fee*0.18) as Total_Fee from Course;

Select Learner_Name, Isnull(City,'Unknown') from Learner;

Select DB_NAME() as Current_DB;

Select Count(*) as Total_learners from Learner;

Select Avg(age) as Avg_Age, Max(age) as Max_Age, Min(age) as Min_Age from Learner;

Select Batch_ID, Count(*) as Total_Enrollments from Enrollment Group By Batch_ID;

Select Batch_ID, Count(*) as Total_Enrollments from Enrollment Group By Batch_ID Having Count(*)>1;

Select Max(Course_Fee) as Max_C_Fee, Min(Course_Fee) as Min_C_Fee from Course;

-- Joins

Select L.Learner_ID, L.Learner_Name,E.Enrollment_ID from Learner L Inner Join Enrollment E on L.Learner_ID=E.Learner_ID;

Select T.Trainer_ID, T.Trainer_Name, B.Batch_Name, B.Course_ID from Trainer T Inner Join Batch B on T.Trainer_ID = B.Trainer_ID;

Select L.Learner_ID, L.Learner_Name,E.Enrollment_ID from Learner L Right Join Enrollment E on L.Learner_ID=E.Learner_ID;

Select L.Learner_ID, L.Learner_Name,E.Enrollment_ID from Learner L Left Join Enrollment E on L.Learner_ID=E.Learner_ID;

Select L.Learner_ID, L.Learner_Name,E.Enrollment_ID from Learner L Full Outer Join Enrollment E on L.Learner_ID=E.Learner_ID;

Select L.Learner_Name, C.Course_Name from Learner L Cross Join Course C;

Select C.Course_Name, Count(E.Enrollment_ID) As Total_Enrollments from Course C Left Join Batch B 
on C.Course_ID=B.Course_ID Left Join Enrollment E on B.Batch_ID = E.Batch_ID Group By Course_Name;

Select L.Learner_Name, Batch_Name from Enrollment E Inner Join Batch B on B.Batch_ID = E.Batch_ID
Inner Join Learner L on E.Learner_ID=L.Learner_ID;

-- Joins Hands On

Select B.Batch_Name, C.Course_Name, T.Trainer_Name from Batch B Inner Join Trainer T on B.Trainer_ID=T.Trainer_ID
Inner Join Course C on B.Course_ID=C.Course_ID;

Select * from Learner L Left Join Enrollment E on L.Learner_ID=E.Learner_ID;

Select * from Course C Left Join Batch B on C.Course_ID=B.Course_ID;

Select B.Batch_Name,L.Learner_name from Batch B Inner Join Enrollment E on B.Batch_ID=E.Batch_ID 
Right Join Learner L on L.Learner_ID=E.Learner_ID;

Select B.Batch_Name,Count(L.Learner_ID) as Total_Enrollments from Batch B Inner Join Enrollment E on B.Batch_ID=E.Batch_ID 
Right Join Learner L on L.Learner_ID=E.Learner_ID Group By Batch_Name;

Select L.Learner_Name from Learner L Inner Join Enrollment E on L.Learner_ID=E.Learner_ID 
Inner Join Attendance A on A.Enrollment_ID=E.Enrollment_ID Where A.Attendance_Status Like '[AL]%';

Select C.Course_Name,B.Batch_Name,Count(E.Enrollment_ID) AS TotalLearners,
    Sum(CASE
        WHEN A.Attendance_Status = 'Present' Then 1
        ELSE 0
    END) AS TotalPresent,
    SUM(CASE
        WHEN A.Attendance_Status = 'Absent' Then 1
        ELSE 0
    END) AS TotalAbsent
from Course C Inner Join Batch B on C.Course_ID = B.Course_ID Inner Join Enrollment E on B.Batch_ID = E.Batch_ID 
Left Join Attendance A on E.Enrollment_ID = A.Enrollment_ID Group By C.Course_Name, B.Batch_Name;

-- Joins Task
SELECT TOP 5 C.Course_Name, COUNT(E.Enrollment_ID) AS Total_Completed
FROM Course C INNER JOIN Batch B ON C.Course_ID = B.Course_ID
INNER JOIN Enrollment E ON B.Batch_ID = E.Batch_ID
WHERE E.Enrollment_Status = 'Completed' GROUP BY C.Course_Name
ORDER BY Total_Completed DESC;

UPDATE Enrollment SET Enrollment_Status = 'Completed' WHERE Enrollment_ID IN (1, 2);

SELECT * FROM Enrollment;

SELECT YEAR(Attendance_Date) AS Attendance_Year,
MONTH(Attendance_Date) AS Attendance_Month,
COUNT(*) AS Total_Attendance,
SUM(CASE WHEN Attendance_Status='Present' THEN 1 ELSE 0 END) AS Present_Count,
CAST(100.0*SUM(CASE WHEN Attendance_Status='Present' THEN 1 ELSE 0 END)/COUNT(*) AS DECIMAL(5,2)) AS Attendance_Percentage
FROM Attendance
GROUP BY YEAR(Attendance_Date), MONTH(Attendance_Date)
ORDER BY Attendance_Year,Attendance_Month;

WITH TrainerLoad AS
(
SELECT T.Trainer_ID,T.Trainer_Name,COUNT(B.Batch_ID) AS Total_Batches
FROM Trainer T LEFT JOIN Batch B
ON T.Trainer_ID=B.Trainer_ID
GROUP BY T.Trainer_ID,T.Trainer_Name
)
SELECT * FROM TrainerLoad
WHERE Total_Batches >
(SELECT AVG(CAST(Total_Batches AS DECIMAL(10,2))) FROM TrainerLoad);

-- Day Handson

Select * from Learner;

Select Course_Name, Count(C.Course_ID) from Course C Inner Join Batch B on 
C.Course_ID=B.Course_ID Inner Join Enrollment E on B.Batch_ID=E.Batch_ID Group By Course_Name;

INSERT INTO Learner (Learner_ID, Learner_Name, Email, Age, City)
VALUES (107, 'Karthik', 'karthik@gmail.com', 22, 'Erode');

Select Learner_Name from Learner L Left Join Enrollment E on L.Learner_ID=E.Learner_ID Where E.Learner_ID Is Null;

Select L.Learner_Name, A.* from Learner L Inner Join Enrollment E on L.Learner_ID=E.Learner_ID 
Inner Join Attendance A on A.Enrollment_ID=E.Enrollment_ID;

Select L.Learner_Name, Count(A.Attendance_ID) As Total_Days,
Sum(Case When A.Attendance_Status='Present' Then 1 Else 0 End) As Present_Days,
Sum(Case When A.Attendance_Status='Absent' Then 1 Else 0 End) As Absent_Days
From Learner L Inner Join Enrollment E on L.Learner_ID=E.Learner_ID
Inner Join Attendance A on E.Enrollment_ID=A.Enrollment_ID
Group By L.Learner_Name;

