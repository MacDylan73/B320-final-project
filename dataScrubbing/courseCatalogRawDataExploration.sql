/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	courseCatalogExploration.sql
	Purpose:	Explore raw course catalog data from flat CSV file import
	Created On:	11/07/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
	Notes:		Name raw data dump table "RAWcourseCatalog" for queries to work
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


SELECT *
FROM RAWcourseCatalog


-- All Course_Campus and Course_Campus_Description are the same
SELECT *
FROM RAWcourseCatalog
WHERE Course_Campus = 'BFT' AND Course_Campus_Description = 'Beaufort'


-- All courses are USCB (which we expect?)
SELECT *
FROM RAWcourseCatalog
WHERE (College_Description != 'Univ of S Carolina Beaufort') OR (College != '2A')


-- Different responses and count of each for Course Campus Restrictions
SELECT Course_Campus_Restrictions, COUNT(*)
FROM RAWcourseCatalog
GROUP BY Course_Campus_Restrictions


-- Not sure what this is.  Every comlumn is just an 'N'
SELECT DISTINCT More_Text_Narrative
FROM RAWcourseCatalog


SELECT Course_Identification, Equivalent_Courses
FROM RAWcourseCatalog
WHERE	(Course_Identification = 'ACCTB345') OR
		(Course_Identification = 'AACC439') OR
		(Course_Identification = 'AACC539') OR
		(Course_Identification = 'ACCT404') OR
		(Course_Identification = 'ACCTA439')


-- Default grade mode is per course not course section
SELECT temp
FROM (
	SELECT COUNT(DISTINCT Default_Grade_Mode) AS temp
	FROM RAWcourseCatalog
	GROUP BY Course_Identification
	) AS tempp
WHERE temp != 1


SELECT DISTINCT Course_Description, Course_Identification FROM RAWcourseCatalog 


SELECT DISTINCT CREDIT_INDICATOR
FROM RAWcourseCatalog




SELECT DISTINCT Grade_Modes
FROM RAWcoursecatalog

SELECT * FROM RAWcourseOfferings WHERE Course = '999'
SELECT * FROM RAWcourseOfferings WHERE Course = 'B109' AND Subject = 'FREN'

