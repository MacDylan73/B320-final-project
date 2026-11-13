/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	courseOfferingsExploration.sql
	Purpose:	Explore raw course offerings data from flat CSV file import
	Created On:	11/07/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
	Notes:		Name raw data dump table "RAWcourseOfferings" for queries to work
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


SELECT * 
FROM RAWcourseOfferings


-- All CAMPUS_DESC entries are duplicates of the STUDENT_CAMPUS_DESC entries
-- EXCEPT 4 from USC Salkehatchie
SELECT *
FROM RAWcourseOfferings 
WHERE CAMPUS_DESC != STUDENT_CAMPUS_DESC


-- Verifies that all SUBJECT_DESC entries are duplicates of the professor entries
SELECT *
FROM RAWcourseOfferings 
WHERE SUBJECT_DESC != Professor


-- Verifies that all SUBJECT_DESC entries are duplicates of the professor entries
SELECT *
FROM RAWcourseOfferings 
WHERE SUBJECT_DESC != Professor


-- Room/Building Relationships
SELECT DISTINCT Room, Building
FROM RAWcourseOfferings


-- All Web Courses have 'Beaufort' Room, however not all web courses have NULL date and time
SELECT *
FROM RAWcourseOfferings
WHERE (Building = 'WEB' OR Building = 'WEB2')
	AND Room NOT LIKE 'BEAUFORT'				


-- CRNs are NOT unique
SELECT CRN, Count(CRN) AS '# of Occurances'
FROM RAWcourseOfferings
GROUP BY CRN


-- Course_Text_Narrative is a lot of random information no standardization
SELECT DISTINCT Course_Text_Narrative
FROM RAWcourseOfferings


-- Academic Period to Description map
SELECT DISTINCT ACADEMIC_PERIOD, ACADEMIC_PERIOD_DESC
FROM RAWcourseOfferings
ORDER BY ACADEMIC_PERIOD_DESC DESC


-- What subacademic terms are there?
SELECT DISTINCT Sub_Academic_Term
FROM RAWcourseOfferings


SELECT *
FROM RAWcourseOfferings
WHERE (MEETING_TYPE_DESC = 'EXAM') AND Days = NULL


SELECT *
FROM RAWcourseOfferings
ORDER BY ACADEMIC_PERIOD_DESC, Subject, Course, Section

SELECT *
FROM RAWcourseOfferings i
WHERE (i.MEETING_TYPE_DESC = 'Class') AND EXISTS (
	SELECT ACADEMIC_PERIOD_DESC, Subject, Course, Section
	FROM RAWcourseOfferings q
	WHERE	(i.ACADEMIC_PERIOD_DESC = q.ACADEMIC_PERIOD_DESC) AND
			(i.Subject = q.Subject) AND
			(i.Course = q.Course) AND
			(i.Section = q.Section) AND
			q.MEETING_TYPE_DESC = 'Class') AND
			q.ROW_NUMBER() != r.ROW_NUMBER()
			