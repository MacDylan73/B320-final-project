CREATE TABLE tempCourseSections(
	CourseSectionID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	CourseID INT  NULL,
	AcademicPeriod VARCHAR(50)  NULL,
	SubAcademicPeriod VARCHAR(50)  NULL,
	CRN INT,
	Section VARCHAR(10),
	MaxEnrolled INT,
	ActualEnrolled INT,
	StatusID VARCHAR(50)  NULL,
	IsWeb VARCHAR(50));



WITH j1 AS (
SELECT DISTINCT c.CourseID, r.*
FROM Courses c
	INNER JOIN Subjects s
		ON c.SubjectID = s.SubjectID
	INNER JOIN RAWcourseOfferings r
		ON c.CourseNumber = r.Course
		AND s.SubjectAbrev = r.Subject
WHERE r.MEETING_TYPE_DESC != 'Exam')
SELECT CourseID, Title, ACADEMIC_PERIOD_DESC, Sub_Academic_Term, CRN, Section, Max_Enrollment, Actual_Enrolled, ACADEMIC_PERIOD_DESC, Building 
FROM j1



SELECT * FROM RAWcourseOfferings
WHERE Subject = NULL

SELECT * FROM Courses

SELECT DISTINCT ACADEMIC_PERIOD_DESC
FROM RAWcourseOfferings
ORDER BY ACADEMIC_PERIOD_DESC