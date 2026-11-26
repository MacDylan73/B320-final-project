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


/*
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
*/

/*
SELECT *
FROM RAWcourseOfferings r
	INNER JOIN Instructors i
		ON r.Professor = i.InstructorLName + ', ' + i.InstructorFName + ' ' + i.InstructorMInitial
WHERE i.InstructorMInitial IS NOT NULL
UNION
SELECT *
FROM RAWcourseOfferings r 
	INNER JOIN Instructors i
		ON r.Professor = i.InstructorLName + ', ' + i.InstructorFName
WHERE i.InstructorMInitial IS NULL
ORDER BY Professor, CRN
*/
 

-- Cross reference table
DROP TABLE IF EXISTS xref1
SELECT * INTO xref1
FROM RAWcourseOfferings

ALTER TABLE xref1
ADD iID INT NULL

SELECT Professor, iID, CRN, ACADEMIC_PERIOD_DESC FROM xref1 WHERE iID IS NULL;
SELECT DISTINCT Professor, iID FROM xref1 ORDER BY Professor;

SELECT * FROM Instructors


-- First fix the instructors with middle names
UPDATE xref1
SET xref1.iID = i.InstructorID
FROM xref1	
	INNER JOIN Instructors i
		ON xref1.Professor = i.InstructorLName + ', ' + i.InstructorFName + ' ' + i.InstructorMInitial
WHERE i.InstructorMInitial IS NOT NULL
 
 
-- Now fix no middle name instructors
UPDATE xref1
SET xref1.iID = i.InstructorID
FROM xref1
	INNER JOIN Instructors i
		ON xref1.Professor = i.InstructorLName + ', ' + i.InstructorFName
WHERE i.InstructorMInitial IS NULL
	

-- Manually fix outliers remaining
SELECT *
FROM Instructors 
WHERE InstructorMInitial = 'Q.'

UPDATE xref1
SET xref1.iID = 48
WHERE Professor = 'Marshall, Iii, John Q.'
-- Jon Q. Marshall done


SELECT *
FROM Instructors 
WHERE InstructorMInitial = 'M.' AND InstructorFName = 'Emma'

UPDATE xref1
SET xref1.iID = 245
WHERE Professor = 'Barnes, Emma M.'
-- Emma Barnes Mcclure done


SELECT *
FROM Instructors 
WHERE InstructorFName = 'Elizabeth'

UPDATE xref1
SET xref1.iID = 608
WHERE Professor = 'Hammond, Elizabeth  .'
-- Elizabeth Hammond done


SELECT Professor, iID, CRN, ACADEMIC_PERIOD_DESC FROM xref1 WHERE iID IS NULL;


SELECT *
FROM Instructors 
WHERE InstructorFName = 'Christopher'

UPDATE xref1
SET xref1.iID = 561
WHERE Professor = 'Bond, Christopher'
-- Bond, Christopher done


SELECT *
FROM Instructors 
WHERE InstructorFName = 'Sasha'

UPDATE xref1
SET xref1.iID = 7
WHERE Professor = 'Horne, Sasha S.'
-- Horne, Sasha S. done


SELECT *
FROM Instructors 
WHERE InstructorFName = 'Brittany'

UPDATE xref1
SET xref1.iID = 28
WHERE Professor = 'Gordon, Brittany  .'
-- Gordon, Brittany  . done


SELECT * 
FROM Instructors
WHERE InstructorFName = 'Courtney'

UPDATE xref1
SET xref1.iID = 365
WHERE Professor = 'Hampson, Courtney'


-- xref table not fully IDed.  Begin to prepare insert
WITH cs AS (
SELECT	CRN, 
		CourseSectionID, 
		AcademicPeriods.*, 
		SeasonName
FROM CourseSections
	INNER JOIN AcademicPeriods
		ON CourseSections.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
	INNER JOIN SeasonKeys 
		ON SeasonKeys.SeasonID = AcademicPeriods.SeasonID), v2 AS (
SELECT DISTINCT CourseSectionID, iID, ACADEMIC_PERIOD_DESC, xref1.CRN
FROM xref1	
	INNER JOIN cs
		ON xref1.ACADEMIC_PERIOD_DESC = CAST(cs.SeasonName AS VARCHAR) + ' ' + CAST(cs.AcademicYear AS VARCHAR)
		AND xref1.CRN = cs.CRN
WHERE xref1.iID IS NOT NULL)
SELECT *
FROM v2
ORDER BY CourseSectionID
-- Copied this query below to keep intact for visibility

SELECT * FROM CourseSections WHERE CourseSectionID = 77
SELECT * FROM RAWcourseOfferings WHERE ACADEMIC_PERIOD_DESC = 'Fall 2025' AND CRN = 28667


-- INSERT!!
WITH cs AS (
SELECT	CRN, 
		CourseSectionID, 
		AcademicPeriods.*, 
		SeasonName
FROM CourseSections
	INNER JOIN AcademicPeriods
		ON CourseSections.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
	INNER JOIN SeasonKeys 
		ON SeasonKeys.SeasonID = AcademicPeriods.SeasonID), v2 AS (
SELECT DISTINCT CourseSectionID, iID, ACADEMIC_PERIOD_DESC, xref1.CRN
FROM xref1	
	INNER JOIN cs
		ON xref1.ACADEMIC_PERIOD_DESC = CAST(cs.SeasonName AS VARCHAR) + ' ' + CAST(cs.AcademicYear AS VARCHAR)
		AND xref1.CRN = cs.CRN
WHERE xref1.iID IS NOT NULL)
INSERT INTO tempSectionInstructors (
	InstructorID,
	CourseSectionID)
SELECT	iID,
		CourseSectionID
FROM v2


SELECT * FROM tempSectionInstructors