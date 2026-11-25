/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	cleanCourseSections.sql
	Purpose:	    Cleaning and preparation of CourseSections table data
	Created On:	    11/20/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


-- Crtte table
DROP TABLE IF EXISTS tempCourseSections
CREATE TABLE tempCourseSections(
	CourseSectionID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	CourseID INT  NULL,
	CourseTitle VARCHAR(500) NULL,
	AcademicPeriod VARCHAR(50)  NULL,
	SubAcademicPeriod VARCHAR(50)  NULL,
	CRN INT,
	Section VARCHAR(10),
	MaxEnrolled INT,
	ActualEnrolled INT,
	StatusID VARCHAR(50)  NULL,
	IsWeb VARCHAR(50));


-- Raw populate
/*
WITH q1 AS (
SELECT ACADEMIC_PERIOD, CRN
FROM RAWcourseOfferings r
WHERE r.MEETING_TYPE_DESC != 'Exam'
GROUP BY r.CRN, r.ACADEMIC_PERIOD)
SELECT *
FROM Courses c
	INNER JOIN Subjects s
		ON c.SubjectID = s.SubjectID
	INNER JOIN q1 
		ON c.CourseNumber = r.Course
		AND */


WITH j1 AS (
SELECT	c.CourseID, 
		r.Title,	
		r.ACADEMIC_PERIOD_DESC, 
		r.Sub_Academic_Term, 
		r.CRN, 
		r.Section,
		MIN(r.Max_Enrollment) AS maxEnrollment,
		MIN(r.Actual_Enrolled) AS Actual_Enrolled,
		MAX(
			CASE
				WHEN r.Building IN ('WEB', 'WEB2', '2WEB') 
				THEN 1
				ELSE 0
				END) 
		AS Building
FROM Courses c
	INNER JOIN Subjects s
		ON c.SubjectID = s.SubjectID
	INNER JOIN RAWcourseOfferings r
		ON c.CourseNumber = r.Course
		AND s.SubjectAbrev = r.Subject
WHERE r.MEETING_TYPE_DESC != 'Exam'
GROUP BY	c.CourseID, 
			r.Title, 
			r.ACADEMIC_PERIOD_DESC, 
			r.Sub_Academic_Term, 
			r.CRN, 
			r.Section)
INSERT INTO tempCourseSections (CourseID, CourseTitle, AcademicPeriod, SubAcademicPeriod, CRN, Section, MaxEnrolled, ActualEnrolled, StatusID, IsWeb)
SELECT CourseID, Title, ACADEMIC_PERIOD_DESC, Sub_Academic_Term, CRN, Section, maxEnrollment, Actual_Enrolled, ACADEMIC_PERIOD_DESC, Building 
FROM j1



SELECT * FROM tempCourseSections

-- Fix subacademic periods
UPDATE t 
SET t.SubAcademicPeriod = s.SubAcademicPeriodsID
FROM tempCourseSections t
	INNER JOIN SubAcademicPeriods s
		ON s.SubAcademicPeriodDescription = t.SubAcademicPeriod


-- Fix academic periods
WITH j1 AS (
SELECT	CourseSectionID, 
		SUBSTRING(AcademicPeriod, 0,CHARINDEX(' ', AcademicPeriod)) AS seasonName1, 
		SUBSTRING(AcademicPeriod, CHARINDEX(' ', AcademicPeriod) +1) AS yearName,
		AcademicPeriod
FROM tempCourseSections), j2 AS (
SELECT * 
FROM (
	SELECT AcademicPeriods.*, SeasonKeys.SeasonName
	FROM AcademicPeriods 
		INNER JOIN SeasonKeys
			ON AcademicPeriods.SeasonID = SeasonKeys.SeasonID) AS ff
	INNER JOIN j1 
		ON j1.yearName = ff.AcademicYear
		AND j1.seasonName1 = ff.SeasonName)
UPDATE tempCourseSections
SET AcademicPeriod = j2.AcademicPeriodID
FROM j2
WHERE tempCourseSections.CourseSectionID = j2.CourseSectionID


-- Fix statuses
UPDATE tempCourseSections
SET StatusID = 3
WHERE StatusID != 'Fall 2026'

UPDATE tempCourseSections
SET StatusID = 1
WHERE StatusID = 'Fall 2026'



-- Fix web ____Dated, no longer needed
/*
UPDATE tempCourseSections
SET IsWeb = '1'
WHERE (IsWeb = 'WEB2') OR (IsWeb = 'WEB') OR (IsWeb = '2WEB')

UPDATE tempCourseSections
SET IsWeb = '0'
WHERE (IsWeb != '1') */




SELECT * FROM RAWcourseOfferings WHERE Building is null

SELECT *
FROM tempCourseSections



SELECT * FROM Buildings



SELECT * FROM tempCourseSections WHERE STATUSID != 1
ORDER BY StatusID 




SELECT * FROM RAWcourseOfferings WHERE MEETING_TYPE_DESC != 'Exam'

SELECT DISTINCT * FROM RAWcourseOfferings WHERE MEETING_TYPE_DESC IS NOT NULL AND MEETING_TYPE_DESC != 'Exam' AND MEETING_TYPE_DESC != 'Class'