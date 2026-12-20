create database TMS_Practical;

use TMS_Practical;

Create Table Learner_Practical(Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(100)
    );
Create Table Course_Practical (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Fee DECIMAL(10,2) CHECK (Fee > 0)
);
Create Table Trainer_Practical (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);
Create Table Enrollment_Practical (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Course_ID INT,
    FOREIGN KEY (Learner_ID)
        REFERENCES Learner_Practical(Learner_ID),
    FOREIGN KEY (Course_ID)
        REFERENCES Course_Practical(Course_ID)
);

Insert into Learner_Practical
(Learner_ID, Learner_Name, Email, City)
VALUES
(101, 'Giri', 'giri@gmail.com', 'Salem'),
(102, 'Kumar', 'kumar@gmail.com', 'Chennai'),
(103, 'Priya', 'priya@gmail.com', 'Coimbatore'),
(104, 'Arun', 'arun@gmail.com', 'Erode');

Insert into Course_Practical
(Course_ID, Course_Name, Fee)
VALUES
(1, 'Python Foundation', 15000),
(2, 'Java Full Stack', 20000);

Insert into Trainer_Practical
(Trainer_ID, Trainer_Name, Email)
VALUES
(1, 'Bhavna Joshi', 'bhavna@gmail.com'),
(2, 'Amit Sharma', 'amit@gmail.com');

Insert into Enrollment_Practical
(Enrollment_ID, Learner_ID, Course_ID)
VALUES
(1, 101, 1),
(2, 102, 1),
(3, 103, 2);

SELECT * FROM Learner_Practical;

SELECT * FROM Course_Practical;

SELECT * FROM Trainer_Practical;

SELECT * FROM Enrollment_Practical;

Select * from Learner_Practical where City='Salem';

Update Course_Practical set Fee=180000 where Course_ID=2;

Delete from Learner_Practical where Learner_ID=104;

INSERT INTO Enrollment_Practical
(Enrollment_ID, Learner_ID, Course_ID)
VALUES
(4, 999, 1);