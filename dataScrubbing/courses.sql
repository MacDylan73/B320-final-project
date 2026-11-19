/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	courses.sql
	Purpose:	Cleans and inserts courses data into Courses table
	Created On:	11/13/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
	Notes:		Assumes tables are already created
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


-- Create tempCourses table
DROP TABLE IF EXISTS tempCourses
CREATE TABLE tempCourses (
	CourseID INT IDENTITY (1, 1),
	CourseNumber VARCHAR(20),
	SubjectID VARCHAR(50),
	MinCredits INT,
	MaxCredits INT,
	CourseLevelID VARCHAR(50),
	CIPCode INT,
	GradingModeID VARCHAR(50),
	CourseDescription VARCHAR(4000),
	PrerequesiteDescription VARCHAR(4000));


SELECT * FROM tempCourses;

-- Cross Ref Table
WITH otherInfo AS (
	SELECT	Course_Number AS CourseNum,
			Subject AS Subject,
			Minimum_Credit AS MinCredits,
			Maximum_Credit AS MaxCredits,
			Course_Levels AS CourseLevel,
			CIP_Code AS CIPCode,
			Default_Grade_Mode AS GradeMode
	FROM RAWcourseCatalog)
INSERT INTO tempCourses (
	CourseNumber,
	SubjectID,
	MinCredits,
	MaxCredits,
	CourseLevelID,
	CIPCode,
	GradingModeID,
	CourseDescription)
SELECT DISTINCT		Course, 
					otherInfo.Subject,	
					MinCredits, 
					MaxCredits,		
					CourseLevel,	
					CIPCode,	
					GradeMode,
					NULL
FROM (
	SELECT DISTINCT Course_Number AS Course, Subject
	FROM RAWcourseCatalog
UNION
	SELECT DISTINCT Course AS Course, Subject
	FROM RAWcourseOfferings) AS temp
	INNER JOIN otherInfo
		ON temp.Course = otherInfo.CourseNum
		AND temp.Subject = otherInfo.Subject

	
-- Fix foriegn keys in the table

-- Subject Key Update

UPDATE c
SET c.SubjectID = s.SubjectID
FROM rawCoursesTable c
INNER JOIN tempSubjects s
    ON c.SubjectID = s.SubjectAbrev;


-- Course Level Update
UPDATE tempCourses
SET CourseLevelID = 1
WHERE CourseLevelID = 'UG'

UPDATE tempCourses
SET CourseLevelID = 2
WHERE CourseLevelID = 'GR, UG'

UPDATE tempCourses
SET CourseLevelID = 3
WHERE CourseLevelID = 'GR'


-- GradingModeID
UPDATE tempCourses
SET GradingModeID = 3
WHERE GradingModeID = 'Q'

UPDATE tempCourses
SET GradingModeID = 2
WHERE GradingModeID = 'P'

UPDATE tempCourses
SET GradingModeID = 1
WHERE GradingModeID = 'S'


SELECT * FROM tempCourses

-- Insert missing row from Offerings table
INSERT INTO tempCourses (
	CourseNumber,
	SubjectID,
	MinCredits,
	MaxCredits,
	CourseLevelID,
	CIPCode,
	GradingModeID,
	CourseDescription)
	VALUES (
	999, 
	65,
	0,
	NULL,
	NULL, 
	NULL,
	NULL,
	NULL)


-- Add short titles when long title is null and only short exists (run before updating the subjectID to foreign key)
/*UPDATE tempCourses
SET courseTitle = Title_Short_Description
FROM (
SELECT t.CourseID, Title_Short_Description, t.courseTitle
FROM tempCourses t
	INNER JOIN RAWCourseCatalog	
		ON t.CourseNumber = RAWcourseCatalog.Course_Number
		AND t.SubjectID = RAWcourseCatalog.Subject) AS tt
WHERE (tempCourses.courseTitle IS NULL) AND (tt.CourseID = tempCourses.CourseID)*/


-- Rough parse prereq strings out to their description
WITH j AS (
SELECT DISTINCT Course_Number, Subject, Course_Description
FROM RAWcourseCatalog), j2 AS (
SELECT t.*, Course_Description
FROM j	
	INNER JOIN tempCourses t
		ON t.CourseNumber = j.Course_Number
		AND t.SubjectID = j.Subject
WHERE (Course_Description LIKE '%(%Prereq%)%') OR
		(Course_Description LIKE '%(%Co-req%)%') OR
		(Course_Description LIKE '%(%Pre-req%)%') OR
		(Course_Description LIKE '%(%Coreq%)%')), j3 AS (
SELECT CourseID, SUBSTRING(
           Course_Description,
           CHARINDEX('(', Course_Description) + 1,									-- start: just after the "("
           CHARINDEX(')', Course_Description, CHARINDEX('(', Course_Description))	-- end: the ")" after the "("
             - CHARINDEX('(', Course_Description)									-- minus start
             - 1																	-- minus the "(" itself
       ) AS PT
FROM j2)
UPDATE tempCourses
SET PrerequesiteDescription = PT
FROM j3
WHERE tempCourses.CourseID = j3.CourseID


-- Roughly parse out the description strings
WITH j AS (
SELECT DISTINCT Course_Number, Subject, Course_Description
FROM RAWcourseCatalog), j2 AS (
SELECT t.*, Course_Description
FROM j	
	INNER JOIN tempCourses t
		ON t.CourseNumber = j.Course_Number
		AND t.SubjectID = j.Subject), j3 AS (
SELECT CourseID, SUBSTRING(
           Course_Description,
           CHARINDEX(')', Course_Description) + 1) AS DT
FROM j2)
UPDATE tempCourses
SET CourseDescription = j3.DT
FROM j3
WHERE tempCourses.CourseID = j3.courseID


SELECT DISTINCT tempcourses.*, REPLACE(Course_Description, '"', '')
FROM tempCourses
	INNER JOIN RAWcourseCatalog r
		ON tempCourses.SubjectID = r.Subject
		AND tempCourses.CourseNumber = r.Course_Number


SELECT * FROM rawCoursesTable

ALTER TABLE rawCoursesTable DROP COLUMN No_column_name