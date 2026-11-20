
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
WITH j1 AS (
SELECT DISTINCT c.CourseID, r.*
FROM Courses c
	INNER JOIN Subjects s
		ON c.SubjectID = s.SubjectID
	INNER JOIN RAWcourseOfferings r
		ON c.CourseNumber = r.Course
		AND s.SubjectAbrev = r.Subject
WHERE r.MEETING_TYPE_DESC != 'Exam')
INSERT INTO tempCourseSections (CourseID, CourseTitle, AcademicPeriod, SubAcademicPeriod, CRN, Section, MaxEnrolled, ActualEnrolled, StatusID, IsWeb)
SELECT CourseID, Title, ACADEMIC_PERIOD_DESC, Sub_Academic_Term, CRN, Section, Max_Enrollment, Actual_Enrolled, ACADEMIC_PERIOD_DESC, Building 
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



-- Fix web

UPDATE tempCourseSections
SET IsWeb = '1'
WHERE (IsWeb = 'WEB2') OR (IsWeb = 'WEB') OR (IsWeb = '2WEB')

UPDATE tempCourseSections
SET IsWeb = '0'
WHERE (IsWeb != '1')




SELECT * FROM RAWcourseOfferings WHERE Building is null

SELECT *
FROM tempCourseSections



SELECT * FROM Buildings



SELECT * FROM tempCourseSections WHERE STATUSID != 1
ORDER BY StatusID 




SELECT * FROM RAWcourseOfferings WHERE MEETING_TYPE_DESC != 'Exam'

SELECT DISTINCT * FROM RAWcourseOfferings WHERE MEETING_TYPE_DESC IS NOT NULL AND MEETING_TYPE_DESC != 'Exam' AND MEETING_TYPE_DESC != 'Class'