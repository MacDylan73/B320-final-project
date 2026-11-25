/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	cleanSectionInstructors.sql
	Purpose:	    Cleaning and preparation of SectionInstructors table data
	Created On:	    11/25/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	Note:			Using prepopulated Instructors table back from prior to Instructors to People merge 
					occured to avoid having to deal with student names right now.  Works because the instructorID = personID
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */

DROP TABLE IF EXISTS tempSectionInstructors;
CREATE TABLE tempSectionInstructors(
	SectionInstructorID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	InstructorID INT NOT NULL,
	CourseSectionID INT NOT NULL);
GO


WITH cps AS (
SELECT	CourseSections.*, 
		AcademicYear, 
		AcademicPeriods.SeasonID,  
		Seasonname
FROM CourseSections
	INNER JOIN AcademicPeriods
		ON CourseSections.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
	INNER JOIN SeasonKeys
		ON AcademicPeriods.SeasonID = SeasonKeys.SeasonID
)--, j2 AS (
SELECT	InstructorID, 
		Professor, 
		CourseSectionID, 
		Subject, 
		Course, 
		Title, 
		ACADEMIC_PERIOD
FROM RAWcourseOfferings r
	INNER JOIN Instructors i 
		ON r.Professor = i.InstructorLName + ', ' + i.InstructorFName + ' ' + i.InstructorMInitial
	INNER JOIN cps
		ON cps.CRN = r.CRN
		AND CAST(cps.SeasonName AS VARCHAR) + ' ' + CAST(cps.AcademicYear AS VARCHAR) = r.ACADEMIC_PERIOD_DESC
WHERE MEETING_TYPE_DESC = 'Class'--)
--SELECT	InstructorID,
	--	CourseSectionID
--FROM j2

SELECT i.InstructorLName + ', ' + i.InstructorFName + ' ' + i.InstructorMInitial
FROM Instructors i