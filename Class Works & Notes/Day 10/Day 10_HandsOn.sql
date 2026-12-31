-- Day 10
Use TMS_Data;

-- After Trigger
create trigger trg_learner_insert on Learner
after insert as begin 
print 'New Learner Inserted Successfully' end;

Insert into Learner Values (107,'Gopal','gopal@gmail.com',29,'Kaniyakumari');

-- Instead of Trigger
create trigger trg_learner_delete on Learner
instead of delete as Begin print 'Deletion is not Allowed' end;

Delete from Learner where Learner_ID=107;

Select * from Learner;

-- Task 01 - After Triggers for Insert, Update & Delete on Learner
-- Insert
create trigger trg_learner_insert on Learner
after insert as begin 
print 'New Learner Inserted Successfully' end;

Insert into Learner Values (107,'Gopal','gopal@gmail.com',29,'Kaniyakumari');

-- Delete
create trigger trg_learner_delete on Learner
after delete as Begin 
print 'Learner Record has been Successfully Deleted' end;

Delete from Learner where Learner_ID=107;

-- Update
create trigger trg_learner_update on Learner
after update as Begin 
print 'Learner Record has been Successfully Updated' end;

Update Learner set Age=27 where Learner_ID=104;

-- Task 02 - Insteadof Triggers for Insert, Update & Delete on Learner
-- Insert
create trigger trg_learner_insert on Learner
instead of insert as begin 
print 'New Record cannot be Inserted' end;

Insert into Learner Values (107,'Gopal','gopal@gmail.com',29,'Kaniyakumari');

-- Delete
create trigger trg_learner_delete_ on Learner
instead of delete as Begin 
print 'Learner Record cannot be Deleted' end;

Delete from Learner where Learner_ID=107;

-- Update
create trigger trg_learner_update on Learner
instead of update as Begin 
print 'Learner Record cannot be updated' end;

Update Learner set Age=27 where Learner_ID=104;

-- Task 03
-- 1. Create an AFTER INSERT trigger on Course that displays a message.
create trigger trg_course_insert on Course
after insert as Begin 
Print 'New Course has been Inserted' end;

-- 2. Create an AFTER UPDATE trigger on Trainer.
create trigger trg_trainer_update on Trainer
after update as Begin
Print 'Trainer Details has been Updated' end;

-- 3. Create an INSTEAD OF DELETE trigger on Course that prevents deletion.
create trigger trg_course_delete on Course
instead of Delete as Begin
Print 'Course Record cannot be Deleted' end;

-- 4. Test all three triggers.

Insert into Course Values (5,'MSSQL Foundation',18,12000);

Update Trainer set Experience=2 where Trainer_ID=3;

Delete from Course where Course_ID=2;

Select * from Course;

-- 5. Explain the difference between AFTER and INSTEAD OF triggers.
/*
AFTER Trigger: Executes automatically after the INSERT, UPDATE or DELETE operation is successfully executed.

INSTEAD OF Trigger: Executes in place of the original INSERT, UPDATE or DELETE operation, allowing us to customize or prevent the operation.
*/

-- Pesudo Tables with Triggers
-- Learner City Updation
Create or alter trigger trg_learner_city_audit on Learner
after Update as Begin 
Select D.Learner_ID,D.City as Old_City,I.City as New_City
from Deleted D Inner Join Inserted I on D.Learner_ID=I.Learner_ID
End;

Update Learner Set City='Ramanathapuram' where Learner_ID=103;

-- Trainer Experience Updation
create or alter trigger trg_trainer_experience_audit on Trainer
after Update as Begin
Select D.Trainer_ID,D.Experience as Old_Exp,I.Experience as New_Exp
from Deleted D Inner Join Inserted I on D.Trainer_ID=I.Trainer_ID
End;

Update Trainer Set Experience=9 where Trainer_ID=2;

Select * from Trainer;

-- Select details from New Tables after Update - Course Table Insertion

Create or alter trigger trg_course_insert on Course
after insert as begin
Select * from Inserted
End;

Insert into Course values (6,'MongoDB Fundamentals',10,10000);

-- Trigger for Updating 3 Rows
Create trigger trg_trainer_experience_update on Trainer
after update as Begin
Select D.Trainer_ID,D.Experience as Old_Experience, I.Experience as New_Experience
from Deleted D Inner Join Inserted I on D.Trainer_ID=I.Trainer_ID;
End;

Update Trainer Set Experience=Experience+1;

-- Audit Table Creation for Enrollment and Try using Triggers
Create Table Enrollment_Audit(
Audit_Id Int Identity(1,1) Primary Key, 
Enrollment_Id Int, 
Action_Type Varchar(20),
Action_Date Datetime Default getdate()
);

Select * from Enrollment_Audit;

create or alter trigger trg_enrollment_audit on Enrollment
after insert,Update,Delete
as Begin Set Nocount on;
Insert into Enrollment_Audit(Enrollment_ID,Action_Type)
Select I.Enrollment_ID,'INSERT' from Inserted I Where Not Exists (Select 1 from Deleted D Where D.Enrollment_ID=I.Enrollment_ID);
Insert into Enrollment_Audit(Enrollment_ID,Action_Type)
Select I.Enrollment_ID,'UPDATE' from Inserted I Inner Join Deleted D On D.Enrollment_ID=I.Enrollment_ID;
Insert into Enrollment_Audit(Enrollment_ID,Action_Type)
Select D.Enrollment_ID,'DELETE' from Deleted D Where Not Exists (Select 1 from Inserted I Where D.Enrollment_ID=I.Enrollment_ID);
End;

Insert into Enrollment Values(6,106,103,'2026-12-28','Active');

Delete from Enrollment Where Enrollment_ID=6;

Update Enrollment Set Batch_ID=102 Where Enrollment_ID=6;

Select * from Enrollment;
Select * from Enrollment_Audit;
-- Task 04
-- 1. Create an AFTER UPDATE trigger on Learner and 2. Display old and new city using deleted and inserted.
Create Table Learner_City_Audit(
Audit_ID Int Identity(1,1) Primary Key,
Learner_ID Int,
Old_City varchar(100),
New_City varchar(100),
Changed_On DateTime Default GetDate());

Create or Alter Trigger trg_learner_city_update on Learner
After Update as Begin 
Insert into Learner_City_Audit(Learner_ID,Old_City,New_City)
Select I.Learner_ID,D.City,I.City from Inserted I Join Deleted D on I.Learner_ID=D.Learner_ID
Where ISNULL(I.City,'')<>ISNULL(D.City,'');
End;

Select * from Learner;
Update Learner Set City='Palakad' Where Learner_ID=105;
Select * from Learner_City_Audit;

-- 3. Create an AFTER INSERT trigger on Course, 4. Insert three courses in one statement and 5. Verify that the trigger handles all three rows.
Create or Alter Trigger trg_course_insert on Course
After Insert as Begin
Set Nocount on;
Select Course_ID,Course_Name,'New Course Added' As Message from inserted;
End;

Select * from Course;

Insert Into Course
Values
(7, 'C# Foundation',30,20000),
(8, 'Cloud Computing',20,16000),
(9, 'Machine Learning',21,30000);

-- 6. Why should we avoid assuming inserted contains only one row?
/*The inserted pseudo-table can contain multiple records when a single INSERT or UPDATE statement affects multiple rows.

If we write a trigger assuming only one record exists, it may process only one record and ignore the remaining records or produce incorrect results.

Real-world example: When an online shopping company adds 100 orders using one INSERT statement, the trigger must handle all 100 orders, not just one.

Therefore, we should always use set-based SQL operations such as SELECT, JOIN and INSERT...SELECT instead of assuming that inserted contains only one row.
*/

-- Task 5
-- Trigger for Prevent Adding or Updating Invalid Course Fee
Create or Alter Trigger trg_course_fee_check on Course
After Insert, Update as Begin
    If Exists (Select 1 from inserted where Course_Fee <= 0)
    Begin
        RollBack Transaction;
        Throw 50001, 'Course fee cannot be negative! or Zero!', 1;
    End;
End;

Update Course Set Course_Fee=0 Where Course_ID=1;
Select * from Course;

-- Disable and Enable Trigger
Disable Trigger trg_course_fee_check on Course;
Enable Trigger trg_course_fee_check on Course;