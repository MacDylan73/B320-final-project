/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	cleanGrades.sql
	Purpose:	Cleans and prepares grades data to be inserted into Grades table
	Created On:	11/18/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


drop table if exists grades
go

CREATE TABLE Grades (
	GradeID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	Grade VARCHAR(10),
	QualityPoints FLOAT(5),
	GradeDescription VARCHAR(1000)
)
GO

-- https://sc.edu/about/offices_and_divisions/registrar/transcripts_and_records/grade_point_scale/


select * from grades

SET IDENTITY_INSERT Grades ON
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (1,'A',4,'90-100%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (2,'B+',3.5,'85-89%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (3,'B',3,'80-84%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (4,'C',2.5,'75-79%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (5,'C',2,'70-74%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (6,'D',1.5,'65-69%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (7,'D',1,'60-64%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (8,'F',0,'Below 60%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (9,'AUD',NULL,'Audit');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (10,'_AC',NULL,'Academic Forgiveness (degree applied)');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (11,'_AD',NULL,'Academic Forgiveness (degree applied)');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (12,'_AF',NULL,'Academic Forgiveness');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (13,'_AR',NULL,'Academic Forgiveness');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (14,'EX',NULL,'Exam Credit Hours Earned');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (15,'EXP',NULL,'Exempt Credit Hours Earned');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (16,'FN',NULL,'Failure for Non-Attendance');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (17,'_HE',NULL,'Hours Earned');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (18,'I',NULL,'Incomplete');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (19,'I_PF',NULL,'Incomplete for Pass/Fail Course (MD Level)');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (20,'IP',NULL,'Course in Progress or Preregistered');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (21,'NG',NULL,'No Grade (course not gradable)');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (22,'NR',NULL,'No Report');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (23,'S/U',NULL,'Satisfactory/Unsatisfactory');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (24,'T/U',NULL,'Thesis/Dissertation Research/Unsatisfactory');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (25,'W',NULL,'Withdrawn Without Penalty');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (26,'WF',NULL,'Withdrawn With Penalty');
SET IDENTITY_INSERT Grades OFF