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
	CourseTitle VARCHAR(200),
	CampusID VARCHAR(50),
	SubjectID VARCHAR(50),
	MinCredits INT,
	MaxCredits INT,
	CourseLevelID VARCHAR(50),
	CIPCode INT,
	GradingModeID VARCHAR(50),
	CourseDescription INT);


SELECT * FROM tempCourses;

-- Cross Ref Table
WITH otherInfo AS (
	SELECT	Course_Number AS CourseNum,
			Course_Campus AS Campus,
			Subject AS Subject,
			Minimum_Credit AS MinCredits,
			Maximum_Credit AS MaxCredits,
			Course_Levels AS CourseLevel,
			CIP_Code AS CIPCode,
			Default_Grade_Mode AS GradeMode,
			Title_Long_Description AS CourseDescription
	FROM RAWcourseCatalog)
INSERT INTO tempCourses (
	CourseNumber,
	CourseTitle,
	CampusID,
	SubjectID,
	MinCredits,
	MaxCredits,
	CourseLevelID,
	CIPCode,
	GradingModeID,
	CourseDescription)
SELECT DISTINCT		Course, 
					CourseDescription, 
					Campus,		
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

-- Campus Key Update
UPDATE tempCourses
SET CampusID = 1
WHERE CampusID = 'BFT';


-- Subject Key Update
UPDATE c
SET c.SubjectID = s.SubjectID
FROM tempCourses c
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
	CourseTitle,
	CampusID,
	SubjectID,
	MinCredits,
	MaxCredits,
	CourseLevelID,
	CIPCode,
	GradingModeID,
	CourseDescription)
	VALUES (
	999, 
	'EB Test of Waitlisting',
	1,
	65,
	0,
	NULL,
	NULL, 
	NULL,
	NULL,
	NULL)


-- Add short titles when long title is null and only short exists (run before updating the subjectID to foreign key)
UPDATE tempCourses
SET courseTitle = Title_Short_Description
FROM (
SELECT t.CourseID, Title_Short_Description, t.courseTitle
FROM tempCourses t
	INNER JOIN RAWCourseCatalog	
		ON t.CourseNumber = RAWcourseCatalog.Course_Number
		AND t.SubjectID = RAWcourseCatalog.Subject) AS tt
WHERE (tempCourses.courseTitle IS NULL) AND (tt.CourseID = tempCourses.CourseID)