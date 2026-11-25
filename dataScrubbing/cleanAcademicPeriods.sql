/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	cleanAcademicPeriods.sql
	Purpose:	Cleans and prepares academic periods data to be inserted into AcademicPeriods tables
	Created On:	11/13/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


DROP TABLE IF EXISTS tempAcademicPeriods
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE tempAcademicPeriods (
	AcademicPeriodID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	AcademicYear INT,
	-- Had to create this a int to match foreign key
	SeasonID INT NOT NULL,
)
GO

select *
from tempAcademicPeriods

SELECT * 
FROM tempSeasonKeys


select *
from RAWcourseOfferings;

INSERT INTO tempAcademicPeriods
SELECT DISTINCT 
CAST(RIGHT(ACADEMIC_PERIOD_DESC, 4) AS INT) AS AcademicYear,
s.SeasonID
FROM RAWcourseOfferings r
INNER JOIN tempSeasonKeys s
ON LEFT(r.ACADEMIC_PERIOD_DESC, CHARINDEX(' ', r.ACADEMIC_PERIOD_DESC) - 1)
= s.SeasonName
ORDER BY AcademicYear, s.SeasonID