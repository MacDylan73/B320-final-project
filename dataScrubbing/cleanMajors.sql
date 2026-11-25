/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	cleanMajors.sql
	Purpose:	Cleans and prepares majors data to be inserted into Majors table
	Created On:	11/18/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


CREATE TABLE Majors (
	MajorID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	MajorName VARCHAR(200),
	MajorDepartmentID INT NOT NULL, 
	)
	GO

	SELECT * FROM DEPARTMENTS

SET IDENTITY_INSERT Majors ON
INSERT INTO Majors (MajorID, MajorName, MajorDepartmentID) VALUES (1, 'Computer Science', 2)
INSERT INTO Majors (MajorID, MajorName, MajorDepartmentID) VALUES (2, 'Information Science & Technology', 2) 
INSERT INTO Majors (MajorID, MajorName, MajorDepartmentID) VALUES (3, 'Mathematics', 2)
INSERT INTO Majors (MajorID, MajorName, MajorDepartmentID) VALUES (4, 'Psychology', 5);
SET IDENTITY_INSERT Majors OFF

select * 
from majors
SELECT * FROM DEPARTMENTS