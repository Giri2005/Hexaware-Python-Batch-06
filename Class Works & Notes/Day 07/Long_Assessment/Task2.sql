USE TMS_Data;

-- 1. Display learner name, enrollment ID and enrollment date using INNER JOIN

select L.Learner_Name, E.Enrollment_ID, E.Enrollment_Date
from Learner L
inner join Enrollment E on L.Learner_ID = E.Learner_ID;

-- 2. Display course name and total enrollment count using JOIN and GROUP BY

select C.Course_Name, COUNT(E.Enrollment_ID) as Total_Enrollments
from Course C
join Batch B on C.Course_ID = B.Course_ID
join Enrollment E on B.Batch_ID = E.Batch_ID
group by C.Course_Name;

-- 3. Display batch name with trainer name using Equi Join

select B.Batch_Name, T.Trainer_Name
from Batch B
join Trainer T on B.Trainer_ID = T.Trainer_ID;

-- 4. Use Self Join to find batches belonging to the same course

select B1.Batch_Name, B2.Batch_Name, B1.Course_ID
from Batch B1
join Batch B2 on B1.Course_ID = B2.Course_ID
where B1.Batch_ID < B2.Batch_ID;

-- 5. Find courses whose fees are greater than the average course fee

select * from Course
where Course_Fee > (select AVG(Course_Fee) from Course);

-- 6. Find learners who have enrolled using IN

select * from Learner
where Learner_ID IN (select Learner_ID from Enrollment);

-- 7. Find learners who have never enrolled using NOT EXISTS

select * from Learner L
where NOT EXISTS (select 1 from Enrollment E where E.Learner_ID = L.Learner_ID);

-- 8. Find learners whose assessment scores are greater than the overall average score

select Learner_ID, Learner_Name from Learner
where Learner_ID IN (select Learner_ID from Enrollment where Enrollment_ID IN 
(select Enrollment_ID from Assessment_Score where Score > (select AVG(Score) 
from Assessment_Score)));

-- 9. Find the highest-fee course using a nested subquery

select * from Course where Course_ID IN (select Course_ID from Course 
where Course_Fee = (select MAX(Course_Fee) from Course));