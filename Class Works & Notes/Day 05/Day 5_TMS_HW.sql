CREATE DATABASE TMS_HW;
USE TMS_HW;

CREATE TABLE Learner (
    Learner_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    Age INT,
    City VARCHAR(30)
);

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50),
    Duration INT,
    Fee INT
);

CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    Skill VARCHAR(50)
);

CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(50),
    Course_ID INT,
    Trainer_ID INT,
    Start_Date DATE,
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID)
);

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Batch_ID INT,
    Enroll_Date DATE,
    FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID),
    FOREIGN KEY (Batch_ID) REFERENCES Batch(Batch_ID)
);

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT,
    Date DATE,
    Status VARCHAR(20),
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID)
);

CREATE TABLE Assessment_Score (
    Score_ID INT PRIMARY KEY,
    Enrollment_ID INT,
    Test_Name VARCHAR(50),
    Score INT,
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID)
);

INSERT INTO Learner VALUES
(101, 'Giri', 'giri@gmail.com', 21, 'Salem'),
(102, 'Arun', 'arun@gmail.com', 22, 'Chennai'),
(103, 'Priya', 'priya@gmail.com', 20, 'Erode'),
(104, 'Karthik', 'karthik@gmail.com', 23, 'Coimbatore'),
(105, 'Divya', 'divya@gmail.com', 21, 'Salem');

INSERT INTO Course VALUES
(201, 'Python', 30, 5000),
(202, 'Java', 45, 6000),
(203, 'SQL', 20, 3000);

INSERT INTO Trainer VALUES
(301, 'Ravi', 'ravi@gmail.com', 'Python'),
(302, 'Meena', 'meena@gmail.com', 'Java'),
(303, 'Kumar', 'kumar@gmail.com', 'SQL');

INSERT INTO Batch VALUES
(401, 'Python Batch 1', 201, 301, '2026-12-01'),
(402, 'Java Batch 1', 202, 302, '2026-12-05'),
(403, 'SQL Batch 1', 203, 303, '2026-12-10');

INSERT INTO Enrollment VALUES
(501, 101, 401, '2026-12-01'),
(502, 102, 401, '2026-12-01'),
(503, 103, 402, '2026-12-05'),
(504, 104, 402, '2026-12-05'),
(505, 105, 403, '2026-12-10');

INSERT INTO Attendance VALUES
(601, 501, '2026-12-11', 'Present'),
(602, 502, '2026-12-11', 'Absent'),
(603, 503, '2026-12-12', 'Present'),
(604, 504, '2026-12-12', 'Late'),
(605, 505, '2026-12-13', 'Present');

INSERT INTO Assessment_Score VALUES
(701, 501, 'Python Test', 85),
(702, 502, 'Python Test', 70),
(703, 503, 'Java Test', 90),
(704, 504, 'Java Test', 75),
(705, 505, 'SQL Test', 88);

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;

SELECT * FROM Learner
WHERE City = 'Salem';

SELECT * FROM Course
WHERE Fee > 3000;

UPDATE Learner
SET City = 'Namakkal'
WHERE Learner_ID = 101;

UPDATE Course
SET Fee = 5500
WHERE Course_ID = 201;

DELETE FROM Learner
WHERE Learner_ID = 105;

DELETE FROM Enrollment
WHERE Learner_ID = 105;

DELETE FROM Attendance
WHERE Enrollment_ID = 505;

DELETE FROM Assessment_Score
WHERE Enrollment_ID = 505;

SELECT Learner.Name, Enrollment.Batch_ID
FROM Learner
JOIN Enrollment
ON Learner.Learner_ID = Enrollment.Learner_ID;
