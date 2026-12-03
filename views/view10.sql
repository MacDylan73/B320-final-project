/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	view10.sql
	Purpose:	    Create view 10
	Created On:	    12/2/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	View 10 Requirements:
	Requirement: Members of the USCB community often find themselves in situations where 
	they opt to change their name. For example: it is extremely common for a name change to 
	occur when someone gets married or divorced.
	Identify all members of the USCB community who have changed their name in the past 3 academic 
	years. For each, display their current name, their prior name, approximately when the 
	change occurred, and whether they are a student, professor or both.
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


DROP VIEW IF EXISTS v10_Name_Change_Report
GO
CREATE VIEW dbo.v10_Name_Change_Report
AS
SELECT	PersonFName + ' ' + ISNULL(PersonMInitial + ' ', '') + PersonLName AS [Current Name],
		HistoricFName + ' ' + ISNULL(HistoricMInitial + ' ', '') + HistoricLName AS [Historic Name],
		SeasonName + ' ' + CAST(AcademicPeriods.AcademicYear AS VARCHAR) AS [Semester Changed],
		(SELECT 
			CASE	
				WHEN Persons.PersonID IN (SELECT PersonID FROM Students) 
						AND Persons.PersonID IN (SELECT InstructorID FROM SectionInstructors)
				THEN 'Both'
				WHEN Persons.PersonID IN (SELECT PersonID FROM Students)
				THEN 'Student'
				ELSE 'Professor'
			END) AS [Professor/Student]
FROM Persons
	INNER JOIN HistoricalNames
		ON Persons.PersonID = HistoricalNames.PersonID
	INNER JOIN AcademicPeriods
		ON HistoricalNames.LastUsedAcademicPeriodID = AcademicPeriods.AcademicPeriodID
	INNER JOIN SeasonKeys 
		ON SeasonKeys.SeasonID = AcademicPeriods.SeasonID
WHERE LastUsedAcademicPeriodID >= (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9
			
GO