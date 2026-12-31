-- Day 07
select * from Learner
where Age > (select AVG(Age) from Learner);

select * from Learner
where Learner_ID IN (select Learner_ID from Enrollment);

select * from Learner l
where EXISTS (
    select 1 from Enrollment e
    where e.Learner_ID = l.Learner_ID
);

select Learner_name,
(select COUNT(*) from Enrollment e
where e.Learner_ID = l.Learner_ID) as Total_Enrollments
from Learner l;

select * from
(select City, COUNT(*) as Total
from Learner
group by City) as t;

select City, AVG(Age) as Avg_Age
from Learner
group by City
having AVG(Age) > (select AVG(Age) from Learner);

-- Sub Queries TMS HandsOn

Select * from Learner where Learner_ID Not In (Select Learner_ID from Enrollment);

Select * from Enrollment where Learner_ID In (Select Learner_ID from Learner where age>25);

Select * from Learner L where Exists (Select Learner_ID from Enrollment E where E.Learner_ID=l.Learner_ID);

-- Task 2 - Subqueries 15Q HandsOn

-- Part A

Select * from Course where Course_Fee>(select Avg(Course_Fee) from Course);

Select Learner_name from Learner where Age=(Select Max(age) from Learner);

Select * from Assessment_Score where Score>(Select Avg(Score) from Assessment_Score);

-- Part B

Select * from Learner where Learner_ID In (Select Learner_ID from Enrollment);

select * from Course where Course_ID IN ( select Course_ID from Batch where Batch_ID IN (select Batch_ID from Enrollment));

select * from Learner l where NOT EXISTS ( select 1 from Enrollment e where e.Learner_ID = l.Learner_ID);

-- Part C

select * from Learner l where EXISTS ( select 1 from Enrollment e where e.Learner_ID = l.Learner_ID);

select * from Course c where NOT EXISTS ( select 1 from Batch b join Enrollment e on b.Batch_ID = e.Batch_ID where b.Course_ID = c.Course_ID);

-- Part D

select * from Course where Course_Fee > ANY (select Course_Fee from Course);

select * from Course c where Course_Fee > ALL (select Course_Fee from Course where Course_ID <> c.Course_ID);

-- Part E

select distinct l.* from Learner l join Enrollment e on l.Learner_ID = e.Learner_ID join Batch b on e.Batch_ID = b.Batch_ID
where b.Course_ID IN (select Course_ID from Course where Course_Fee = (select MAX(Course_Fee) from Course));

select c.Course_Name, a.Assessment_Name, a.Score from Course c join Batch b on c.Course_ID = b.Course_ID join Enrollment e on b.Batch_ID = e.Batch_ID
join Assessment_Score a on e.Enrollment_ID = a.Enrollment_ID where a.Score = (select MAX(a2.Score) from Assessment_Score a2
join Enrollment e2 on a2.Enrollment_ID = e2.Enrollment_ID join Batch b2 on e2.Batch_ID = b2.Batch_ID
where b2.Course_ID = c.Course_ID);

select l.Learner_ID, l.Learner_Name, COUNT(a.Attendance_ID) as Attendance_Count
from Learner l left join Enrollment e on l.Learner_ID = e.Learner_ID left join Attendance a on e.Enrollment_ID = a.Enrollment_ID
group by l.Learner_ID, l.Learner_Name having COUNT(a.Attendance_ID) > (
select AVG(Attendance_Count * 1.0) from (select l2.Learner_ID, COUNT(a2.Attendance_ID) as Attendance_Count
from Learner l2 left join Enrollment e2 on l2.Learner_ID = e2.Learner_ID left join Attendance a2 on e2.Enrollment_ID = a2.Enrollment_ID
group by l2.Learner_ID) t);

-- Part F

select c.Course_Name, ISNULL(t.Total_Enrollments, 0) as Total_Enrollments
from Course c left join (select b.Course_ID, COUNT(e.Enrollment_ID) as Total_Enrollments
from Batch b left join Enrollment e on b.Batch_ID = e.Batch_ID
group by b.Course_ID) t on c.Course_ID = t.Course_ID;

with Trainer_Count as (select t.Trainer_ID, t.Trainer_Name, COUNT(b.Batch_ID) as Batch_Count
from Trainer t left join Batch b on t.Trainer_ID = b.Trainer_ID
group by t.Trainer_ID, t.Trainer_Name)
select * from Trainer_Count where Batch_Count > (select AVG(CAST(Batch_Count as DECIMAL(10,2)))
from Trainer_Count);

-- Advanced Joins
-- Compare Course Fee
select * from course;
select c1.Course_Name, c1.Course_Fee, c2.Course_Name, c2.Course_Fee
from Course c1 join Course c2 on c1.Course_Fee > c2.Course_Fee order by c1.Course_ID;

-- Find the lowest  scoring assesment
select * from Assessment_Score;
select Assessment_Name from Assessment_Score where Score=(select Min(Score) from Assessment_Score);

-- Learners older then the average age
select * from Learner where age>(select Avg(age) from Learner);

-- Learners who have enrolled
Select Learner_Name from Learner where Learner_ID In(Select Learner_ID from Enrollment);

-- Courses without Enrollment

Select Course_Name, Course_Fee from Course where Course_ID Not In
(select Course_ID from Enrollment);

-- IN, ANY, EXIST - HandsOn

-- Find Learners Enrolled in Python or Java

select * from Learner where Learner_ID in (select Learner_ID from Enrollment where Batch_ID in (
select Batch_ID from Batch where Course_ID in (select Course_ID from Course where Course_Name in 
('Python Foundation', 'Java Full Stack'))));

-- Courses Not Enrolled using Exists
Select * from course;

Insert into Course Values (4,'Web Development', 28,25000);

select C.Course_Name, C.Course_Fee from Course C
where NOT EXISTS (select 1 from Batch B join Enrollment E 
on B.Batch_ID = E.Batch_ID where C.Course_ID = B.Course_ID);

-- ANY
Select Course_Name, Course_Fee from Course where Course_Fee> any 
(select Course_Fee from Course where Course_Name<>'Python Foundation');

-- ALL
Select Course_Name, Course_Fee from Course where Course_Fee> all 
(select Course_Fee from Course where Course_Name<>'Python Foundation');

-- Nested Sub Queries

Select Learner_ID, Learner_Name from Learner where Learner_ID In (Select Learner_ID from Enrollment 
Where Batch_ID In(Select Batch_ID from Batch where Course_ID In (Select Course_ID from Course where 
Course_Fee=(Select Max(Course_Fee) from Course))));

select T.Trainer_ID, T.Trainer_Name, COUNT(B.Batch_ID) as Total_Batches
from Trainer T
left join Batch B on T.Trainer_ID = B.Trainer_ID
group by T.Trainer_ID, T.Trainer_Name
having COUNT(B.Batch_ID) > (
    select AVG(CAST(Total_Batches as DECIMAL(10,2)))
    from (
        select COUNT(Batch_ID) as Total_Batches
        from Trainer T2
        left join Batch B2 on T2.Trainer_ID = B2.Trainer_ID
        group by T2.Trainer_ID
    ) as Trainer_Count
);

-- Co Related Sub Queries
-- Trainer handling morethan 2 Batches (Co Related)
select T.Trainer_ID, T.Trainer_Name from Trainer T
where 2 < (select COUNT(B.Batch_ID) from Batch B where B.Trainer_ID = T.Trainer_ID);
-- Non Co Related
select Learner_ID, Learner_Name, Age from Learner
where Age > (select AVG(Age) from Learner);

-- Task on Sub Quries 
-- Learner who scored more than Average
Select Learner_Name from Learner where Learner_ID In (Select Learner_ID from 
Enrollment where Enrollment_ID In (Select Enrollment_ID from Assessment_Score 
Where Score>(Select Avg(Score) from Assessment_Score)));

-- Courses with Above Average Enrollment
select C.Course_ID, C.Course_Name, COUNT(E.Enrollment_ID) as Total_Enrollments
from Course C join Batch B on C.Course_ID = B.Course_ID join Enrollment E on 
B.Batch_ID = E.Batch_ID group by C.Course_ID, C.Course_Name having 
COUNT(E.Enrollment_ID) > (select AVG(Total_Enrollments * 1.0) from 
(select COUNT(E2.Enrollment_ID) as Total_Enrollments from Course C2
left join Batch B2 on C2.Course_ID = B2.Course_ID left join Enrollment E2 
on B2.Batch_ID = E2.Batch_ID group by C2.Course_ID) as Course_Count);

-- Learners with attendance above the average learner attendance
select L.Learner_ID, L.Learner_Name, COUNT(A.Attendance_ID) as Total_Attendance
from Learner L left join Enrollment E on L.Learner_ID = E.Learner_ID
left join Attendance A on E.Enrollment_ID = A.Enrollment_ID group by 
L.Learner_ID, L.Learner_Name having COUNT(A.Attendance_ID) > (
select AVG(Total_Attendance * 1.0) from (select COUNT(A2.Attendance_ID) 
as Total_Attendance from Learner L2 left join Enrollment E2 
on L2.Learner_ID = E2.Learner_ID left join Attendance A2 
on E2.Enrollment_ID = A2.Enrollment_ID group by L2.Learner_ID) 
as Attendance_Count);

-- Practical HandsOn

-- Part A – Equi Join

-- 1. Display learner name, learner ID, enrollment ID and enrollment date.
select L.Learner_Name, L.Learner_ID, E.Enrollment_ID, E.Enrollment_Date 
from Learner L join Enrollment E on L.Learner_ID = E.Learner_ID;

-- 2. Display course name, course fee and enrollment ID.
select C.Course_Name, C.Course_Fee, E.Enrollment_ID from Course C join 
Batch B on C.Course_ID = B.Course_ID join Enrollment E on B.Batch_ID = E.Batch_ID;

-- 3. Display batch name along with the assigned trainer name.
select B.Batch_Name, T.Trainer_Name from Batch B join Trainer T on B.Trainer_ID = T.Trainer_ID;

-- 4. Display learner name, course name and trainer name using multiple table joins.
select L.Learner_Name, C.Course_Name, T.Trainer_Name from Learner L join 
Enrollment E on L.Learner_ID = E.Learner_ID join Batch B on E.Batch_ID = B.Batch_ID join 
Course C on B.Course_ID = C.Course_ID join Trainer T on B.Trainer_ID = T.Trainer_ID;


-- Part B – Self Join

-- 5. Find pairs of batches running under the same course.
select B1.Batch_Name, B2.Batch_Name, B1.Course_ID from Batch B1 
join Batch B2 on B1.Course_ID = B2.Course_ID where B1.Batch_ID < B2.Batch_ID;

-- 6. Find pairs of batches assigned to the same trainer.
select B1.Batch_Name, B2.Batch_Name, B1.Trainer_ID from Batch B1 
join Batch B2 on B1.Trainer_ID = B2.Trainer_ID where B1.Batch_ID < B2.Batch_ID;


-- Part C – Single-row and Multi-row Subqueries

-- 7. Find courses whose fees are greater than the average course fee.
select * from Course where Course_Fee > (select AVG(Course_Fee) from Course);

-- 8. Find learners whose age is greater than the average age of all learners.
select * from Learner where Age > (select AVG(Age) from Learner);

-- 9. Find learners who have enrolled in at least one course using the IN operator.
select * from Learner where Learner_ID IN (select Learner_ID from Enrollment);

-- 10. Find courses that have no enrollment records using NOT EXISTS.
select * from Course C where NOT EXISTS (select 1 from Batch B join 
Enrollment E on B.Batch_ID = E.Batch_ID where B.Course_ID = C.Course_ID);


-- Part D – ANY and ALL

-- 11. Find courses whose fees are greater than the fee of at least one other course using ANY.
select * from Course where Course_Fee > ANY (select Course_Fee from Course);

-- 12. Find the most expensive course using ALL.
select * from Course C where Course_Fee >= ALL (select Course_Fee from Course);


-- Part E – Nested and Correlated Subqueries

-- 13. Find learners enrolled in the highest-fee course.
select Learner_ID, Learner_Name from Learner where Learner_ID IN 
(select Learner_ID from Enrollment where Batch_ID IN (select Batch_ID from Batch where Course_ID 
IN (select Course_ID from Course where Course_Fee = (select MAX(Course_Fee) from Course))));

-- 14. Find learners whose assessment scores are greater than the overall average assessment score.
select Learner_ID, Learner_Name from Learner where Learner_ID IN 
(select Learner_ID from Enrollment where Enrollment_ID IN (select Enrollment_ID from Assessment_Score 
where Score > (select AVG(Score) from Assessment_Score)));

-- 15. Find trainers handling more batches than the average number of batches per trainer.
select T.Trainer_ID, T.Trainer_Name, COUNT(B.Batch_ID) as Total_Batches 
from Trainer T left join Batch B on T.Trainer_ID = B.Trainer_ID group by 
T.Trainer_ID, T.Trainer_Name having COUNT(B.Batch_ID) > (select AVG(Total_Batches * 1.0) 
from (select COUNT(B2.Batch_ID) as Total_Batches from Trainer T2 left join Batch B2 
on T2.Trainer_ID = B2.Trainer_ID group by T2.Trainer_ID) as Trainer_Count);


-- Bonus Challenge

-- 16. Find learners who have never attended any class.
select * from Learner L where NOT EXISTS (select 1 from Enrollment E join Attendance A 
on E.Enrollment_ID = A.Enrollment_ID where E.Learner_ID = L.Learner_ID);

-- Business Scenario HandsOn
USE TMS_Data;


-- Query 1 – Highest-fee Course Enrollment Report

select L.Learner_ID, L.Learner_Name, C.Course_Name, C.Course_Fee
from Learner L join Enrollment E on L.Learner_ID = E.Learner_ID
join Batch B on E.Batch_ID = B.Batch_ID join Course C on B.Course_ID = C.Course_ID
where C.Course_Fee = (select MAX(Course_Fee) from Course);


-- Query 2 – Above-Average Attendance Report

select L.Learner_Name, COUNT(A.Attendance_ID) as Total_Present_Attendance
from Learner L join Enrollment E on L.Learner_ID = E.Learner_ID
join Attendance A on E.Enrollment_ID = A.Enrollment_ID where A.Attendance_Status = 'Present'
group by L.Learner_ID, L.Learner_Name having COUNT(A.Attendance_ID) > 
(select AVG(Present_Count * 1.0) from (select COUNT(A2.Attendance_ID) 
as Present_Count from Learner L2 left join Enrollment E2 on 
L2.Learner_ID = E2.Learner_ID left join Attendance A2 on 
E2.Enrollment_ID = A2.Enrollment_ID and A2.Attendance_Status = 'Present' group by L2.Learner_ID) 
as Attendance_Count);


-- Query 3 – Trainer Workload Report

select T.Trainer_ID, T.Trainer_Name, COUNT(B.Batch_ID) as Total_Batches
from Trainer T left join Batch B on T.Trainer_ID = B.Trainer_ID
group by T.Trainer_ID, T.Trainer_Name having COUNT(B.Batch_ID) > 
(select AVG(Batch_Count * 1.0) from (select COUNT(B2.Batch_ID) as 
Batch_Count from Trainer T2 left join Batch B2 on 
T2.Trainer_ID = B2.Trainer_ID group by T2.Trainer_ID) as Trainer_Count);