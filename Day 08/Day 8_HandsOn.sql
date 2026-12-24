-- Day 08

select C.Course_Name, COUNT(E.Enrollment_ID) as Total_Enrollments from Course C join Batch B on C.Course_ID = B.Course_ID
join Enrollment E on B.Batch_ID = E.Batch_ID group by C.Course_ID, C.Course_Name having COUNT(E.Enrollment_ID) > 
(select AVG(Enroll_Count * 1.0) from (select COUNT(E2.Enrollment_ID) as Enroll_Count from 
Course C2 left join Batch B2 on C2.Course_ID = B2.Course_ID left join Enrollment E2 
on B2.Batch_ID = E2.Batch_ID group by C2.Course_ID) as Course_Count);

-- CTE

-- Structure
/*
With CTE_Name as (
Select Columns from Table Name 
)

Select * from CTE_Name;

*/

-- Course Wise Enrollments
With CourseWiseEnrollment as(
select C.Course_Name, COUNT(E.Enrollment_ID) as Total_Enrollments from Course C left join Batch B on C.Course_ID = B.Course_ID
left join Enrollment E on B.Batch_ID = E.Batch_ID group by C.Course_ID, C.Course_Name
)

Select * from CourseWiseEnrollment Order By Total_Enrollments DESC;

-- Trainer Performance Report
With TrainerPerformance as (
select T.Trainer_ID,T.Trainer_Name,COUNT(B.Batch_ID) as Total_Batches from Trainer T
left join Batch B on T.Trainer_ID = B.Trainer_ID group by T.Trainer_ID,T.Trainer_Name
)

select * from TrainerPerformance order by Total_Batches DESC;

-- Learner Assessment Report
With LearnerAssessment as (
select L.Learner_ID,L.Learner_Name,AVG(A.Score) as Average_Score from Learner L
join Enrollment E on L.Learner_ID = E.Learner_ID join Assessment_Score A on 
E.Enrollment_ID = A.Enrollment_ID group by L.Learner_ID,L.Learner_Name
)

select * from LearnerAssessment order by Average_Score DESC;

-- Window Funtions

-- Row Number
Select L.Learner_ID,L.Learner_Name, ROW_NUMBER() Over(Order By A.Score DESC)
as Row_Num from Learner L join Enrollment E on L.Learner_ID=E.Learner_ID
join Assessment_Score A on A.Enrollment_ID=E.Enrollment_ID

-- Rank
Select L.Learner_ID,L.Learner_Name, RANK() Over(Order By A.Score DESC)
as Rank_Num from Learner L join Enrollment E on L.Learner_ID=E.Learner_ID
join Assessment_Score A on A.Enrollment_ID=E.Enrollment_ID

-- Dense Rank
Select L.Learner_ID,L.Learner_Name, DENSE_RANK() Over(Order By A.Score DESC)
as Dense_Rank_Num from Learner L join Enrollment E on L.Learner_ID=E.Learner_ID
join Assessment_Score A on A.Enrollment_ID=E.Enrollment_ID

-- Partition By
--Learner, Course, Trainer Details with Rank
select C.Course_Name,L.Learner_Name,A.Score,T.Trainer_Name, DENSE_RANK() OVER(PARTITION BY C.Course_ID ORDER BY A.Score DESC) as Course_Rank
from Learner L join Enrollment E on L.Learner_ID=E.Learner_ID join Batch B on E.Batch_ID=B.Batch_ID join Trainer T on B.Trainer_ID=T.Trainer_ID
join Course C on B.Course_ID=C.Course_ID join Assessment_Score A on E.Enrollment_ID=A.Enrollment_ID;

-- Top 3 Learner form Each Course
WITH LearnerRank AS (
select C.Course_Name,L.Learner_ID,L.Learner_Name,A.Score, DENSE_RANK() OVER(PARTITION BY C.Course_ID 
ORDER BY A.Score DESC) as Course_Rank from Learner L join Enrollment E on L.Learner_ID=E.Learner_ID
join Batch B on E.Batch_ID=B.Batch_ID join Course C on B.Course_ID=C.Course_ID
join Assessment_Score A on E.Enrollment_ID=A.Enrollment_ID)

select * from LearnerRank
where Course_Rank <= 3
order by Course_Name,Course_Rank;

-- Batch Wise Top Performers
With BatchPerformance as(
Select B.Batch_ID, B.Batch_Name,Count(Enrollment_ID) as
Total_Learners from Batch B Left Join Enrollment E on
B.Batch_ID=E.Batch_ID group by B.Batch_ID,B.Batch_Name)
select Batch_ID,Batch_Name,Total_Learners, DENSE_RANK() Over (
order by Total_Learners DESC) As Batch_Rank FROM BatchPerformance ORDER BY Batch_Rank;

-- ACID Properties

Alter Table Batch add Available_Seats int Not Null
Constraint DF_Batch_Available default 30;

update Batch set Available_Seats=1 where Batch_ID=101;

Select * from Batch;

-- Transactions

BEGIN TRY
    BEGIN TRANSACTION;

    -- Step 1: Reserve one seat only if a seat is available
    UPDATE Batch
    SET Available_Seats = Available_Seats - 1
    WHERE Batch_ID = 101
    AND Available_Seats > 0;

    -- Step 2: Check whether a seat was available
    IF @@ROWCOUNT = 0
    BEGIN
        THROW 50001, 'No seats available in this batch.', 1;
    END;

    -- Step 3: Insert learner enrollment
    INSERT INTO Enrollment
    (
        Enrollment_ID,
        Learner_ID,
        Batch_ID,
        Enrollment_Date
    )
    VALUES
    (
        106,
        1,
        101,
        GETDATE()
    );

    -- Step 4: Save the transaction
    COMMIT TRANSACTION;

    PRINT 'Enrollment successful.';

END TRY
BEGIN CATCH

    -- Step 5: Rollback if any error occurs
    IF @@TRANCOUNT > 0
    BEGIN
        ROLLBACK TRANSACTION;
    END;

    PRINT 'Enrollment failed. Transaction rolled back.';
    PRINT ERROR_MESSAGE();

END CATCH;

Select * from Enrollment;