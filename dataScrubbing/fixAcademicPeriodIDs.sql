/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	fixOldAcademicPeriodIDs.sql
	Purpose:	    Fix AcademicPeriodIds when the table IDs list was reformatted to be in chronological order 	
	Created On:	    11/30/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	Note:			Old insert block below
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */



DROP TABLE IF EXISTS transitionPeriods;
GO
CREATE TABLE transitionPeriods (
	OldAcademicPeriodID INT PRIMARY KEY NOT NULL,
	AcademicYear INT NOT NULL,
	SeasonID INT NOT NULL
);
GO
INSERT INTO transitionPeriods (OldAcademicPeriodID, AcademicYear, SeasonID) VALUES
(1,2013,8),
(2,2014,1),(3,2014,8),(4,2014,5),
(5,2015,1),(6,2015,8),(7,2015,5),
(8,2016,1),(9,2016,8),(10,2016,5),
(11,2017,1),(12,2017,8),(13,2017,5),
(14,2018,1),(15,2018,8),(16,2018,5),
(17,2019,1),(18,2019,8),(19,2019,5),
(20,2020,1),(21,2020,8),(22,2020,5),
(23,2021,1),(24,2021,8),(25,2021,5),
(26,2022,1),(27,2022,8),(28,2022,5),
(29,2023,1),(30,2023,8),(31,2023,5),
(32,2024,1),(33,2024,8),(34,2024,5),
(35,2025,1),(36,2025,8),(37,2025,5),
(38,2026,1),(39,2026,8),(40,2026,5),
(41,2027,1),(42,2027,8),(43,2027,5);
GO


-- Now fix the old ID references
UPDATE CourseSections
SET AcademicPeriodID = AcademicPeriods.AcademicPeriodID
FROM CourseSections
	INNER JOIN transitionPeriods
		ON CourseSections.AcademicPeriodID = transitionPeriods.OldAcademicPeriodID
	INNER JOIN AcademicPeriods
		ON AcademicPeriods.AcademicYear = transitionPeriods.AcademicYear 
		AND AcademicPeriods.SeasonID = transitionPeriods.SeasonID

UPDATE Students
SET StartAcademicPeriodID = AcademicPeriods.AcademicPeriodID
FROM Students
	INNER JOIN transitionPeriods
		ON Students.StartAcademicPeriodID = transitionPeriods.OldAcademicPeriodID
	INNER JOIN AcademicPeriods
		ON AcademicPeriods.AcademicYear = transitionPeriods.AcademicYear 
		AND AcademicPeriods.SeasonID = transitionPeriods.SeasonID

UPDATE Students
SET EndAcademicPeriodID = AcademicPeriods.AcademicPeriodID
FROM Students
	INNER JOIN transitionPeriods
		ON Students.EndAcademicPeriodID = transitionPeriods.OldAcademicPeriodID
	INNER JOIN AcademicPeriods
		ON AcademicPeriods.AcademicYear = transitionPeriods.AcademicYear 
		AND AcademicPeriods.SeasonID = transitionPeriods.SeasonID

UPDATE PersonMajors
SET StartAcademicPeriodID = AcademicPeriods.AcademicPeriodID
FROM PersonMajors
	INNER JOIN transitionPeriods
		ON PersonMajors.StartAcademicPeriodID = transitionPeriods.OldAcademicPeriodID
	INNER JOIN AcademicPeriods
		ON AcademicPeriods.AcademicYear = transitionPeriods.AcademicYear 
		AND AcademicPeriods.SeasonID = transitionPeriods.SeasonID

UPDATE PersonMajors
SET EndAcademicPeriodID = AcademicPeriods.AcademicPeriodID
FROM PersonMajors
	INNER JOIN transitionPeriods
		ON PersonMajors.EndAcademicPeriodID = transitionPeriods.OldAcademicPeriodID
	INNER JOIN AcademicPeriods
		ON AcademicPeriods.AcademicYear = transitionPeriods.AcademicYear 
		AND AcademicPeriods.SeasonID = transitionPeriods.SeasonID

UPDATE SemestersOnProbation
SET AcademicPeriodID = AcademicPeriods.AcademicPeriodID
FROM SemestersOnProbation
	INNER JOIN transitionPeriods
		ON SemestersOnProbation.AcademicPeriodID = transitionPeriods.OldAcademicPeriodID
	INNER JOIN AcademicPeriods
		ON AcademicPeriods.AcademicYear = transitionPeriods.AcademicYear 
		AND AcademicPeriods.SeasonID = transitionPeriods.SeasonID


SELECT * FROM CourseSections
SELECT * FROM Students
SELECT * FROM PersonMajors
SELECT * FROM SemestersOnProbation
