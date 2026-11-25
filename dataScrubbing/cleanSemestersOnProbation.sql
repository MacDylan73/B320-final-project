/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	cleanSemestersOnProbation.sql
	Purpose:	Cleans and prepares data about students on academic probation to be inserted into SemestersOnProbation table
	Created On:	11/18/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


drop table if exists tempSemestersOnProbation
go

CREATE TABLE tempSemestersOnProbation (
	SemestersOnProbationID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	PersonID INT NOT NULL,
	AcademicPeriodID INT NOT NULL,
)
GO
-- First Semester (when their probation starts, we might want to move it to the year they got probation idk)
INSERT INTO tempSemestersOnProbation(PersonID, AcademicPeriodID)
VALUES (652, 41), (722, 38), (753, 29), (792, 35), (862, 32)


SELECT *
FROM tempStudents
WHERE 
	   PersonID = 652 
	OR PersonID = 722
	OR PersonID = 792
	OR PersonID = 862
	OR PersonID = 753 

-- Fifth Semester(when their probation starts, we might want to move it to the year they got probation idk)
INSERT INTO tempSemestersOnProbation(PersonID, AcademicPeriodID)
VALUES (731, 41), (742, 38), (754, 35)


SELECT PersonID, StartAcademicPeriodID
FROM tempStudents
WHERE 
	   PersonID = 731
	OR PersonID = 742
	OR PersonID = 754















