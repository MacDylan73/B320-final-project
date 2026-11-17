/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	cleanInstructors.sql
	Purpose:	Cleans and inserts instructor data into Instructors table
	Created On:	11/13/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
	Notes:		Assumes tables are already created
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


-- Create Temp Raw Professors Table
DROP TABLE IF EXISTS tempInstructors

CREATE TABLE tempInstructors (
	InstructorID	INT IDENTITY(1,1) PRIMARY KEY,
	fullName		VARCHAR(100),
	firstName		VARCHAR(100),
	middleInit		VARCHAR(5),
	lastName		VARCHAR(100)
)
GO


-- Full table selects
SELECT DISTINCT Professor FROM RAWcourseOfferings;

SELECT * FROM tempInstructors;


-- Insert full names
INSERT INTO tempInstructors (fullName)
SELECT DISTINCT Professor 
FROM RawcourseOfferings
WHERE Professor IS NOT NULL;


-- Insert last names
WITH lNameTemp AS (
SELECT InstructorID, SUBSTRING(fullName, 1, CHARINDEX(',', fullName) - 1) AS LastName
FROM tempInstructors)
UPDATE tempInstructors
SET tempInstructors.lastName = lNameTemp.LastName
FROM tempInstructors
	INNER JOIN lNameTemp 
		ON tempInstructors.InstructorID = lNameTemp.InstructorID;


-- Insert Middle Initials
WITH mInitTemp AS (
SELECT InstructorID, SUBSTRING(fullName, CHARINDEX('.', fullName) - 1, CHARINDEX('.', fullName)) AS mInit
FROM tempInstructors
WHERE SUBSTRING(fullName, CHARINDEX(', ', fullName) + 2) LIKE '% %.')
UPDATE tempInstructors
SET tempInstructors.middleInit = mInitTemp.mInit
FROM tempInstructors
	INNER JOIN mInitTemp	
		ON tempInstructors.InstructorID = mInitTemp.InstructorID;


-- Insert First Names
WITH fNamesTemp AS (
	SELECT	InstructorID, 
			SUBSTRING(fullName, CHARINDEX(',', fullName) + 2) AS firstName
	FROM tempInstructors
	WHERE SUBSTRING(fullName, CHARINDEX(', ', fullName) + 2) NOT LIKE '% %.'
UNION
	SELECT	InstructorID, 
			SUBSTRING(SUBSTRING(fullName, CHARINDEX(',', fullName) + 2), 1, len(SUBSTRING(fullName, CHARINDEX(',', fullName) + 2)) - 3)
			AS firstName
	FROM tempInstructors
	WHERE SUBSTRING(fullName, CHARINDEX(', ', fullName) + 2) LIKE '% %.')
UPDATE tempInstructors
SET tempInstructors.firstName = fNamesTemp.firstName
FROM tempInstructors
	INNER JOIN fNamesTemp
		ON tempInstructors.InstructorID = fNamesTemp.InstructorID


-- Final Check
SELECT DISTINCT Professor FROM RAWcourseOfferings;

SELECT * FROM tempInstructors; 


/*
Note: Remove the two '.' middle names (IDS 29, 612), fix the III in first name (ID 49), Fix duplicate initial first name (ID 222)
manually from insert block.  

Also deleted IDs 120 and 193 (assuming it is female changing name getting married)
Also deleted IDs 28 and 432 (names duplicated with and without middle init, keeping the one with init)
*/


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Exploration/Testing Code Only Below
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


-- Found Lastname + First and Middle Init
WITH Profs AS (
SELECT DISTINCT Professor AS FullNames
FROM RAWcourseOfferings
) 
SELECT	SUBSTRING(FullNames, CHARINDEX(', ', FullNames) + 2) AS FirstName,	-- First and Middle
		SUBSTRING(FullNames, 1, CHARINDEX(',', FullNames) - 1) AS LastName	-- Last
FROM Profs;


-- More Testing
WITH Profs AS (
SELECT DISTINCT Professor AS FullNames
FROM RAWcourseOfferings
) 
SELECT	SUBSTRING(FullNames, CHARINDEX('.', FullNames) - 1, CHARINDEX('.', FullNames)) AS FirstName	-- First and Middle
FROM Profs
WHERE SUBSTRING(FullNames, CHARINDEX(', ', FullNames) + 2) LIKE '% %.'