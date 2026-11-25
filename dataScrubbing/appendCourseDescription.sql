/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	appendCourseDescriptions.sql
	Purpose:	Testing trying to separate pre/coreq info from course desc info
	Created On:	11/18/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


WITH SplitDescription AS (
SELECT DISTINCT 
Course_Description,
	LEFT(Course_Description, PATINDEX('%[)}]%', Course_Description)) as Prereq,
	RIGHT(Course_Description, LEN(Course_Description) - PATINDEX('%[)}]%', Course_Description)) AS SecondPart
FROM RAWcourseOfferings
INNER JOIN RAWcourseCatalog
ON RAWcourseOfferings.Course = RAWcourseCatalog.Course_Number
)
SELECT Course_Description,
	CONCAT(Prereq, LEFT(SecondPart, PATINDEX('%[)}]%', SecondPart))) AS NewPreReq,
	Right(SecondPart, LEN(SecondPart) - PATINDEX('%[)}]%', SecondPart)) as CourseDescription
FROM SplitDescription

