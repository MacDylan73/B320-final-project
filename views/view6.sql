/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	view6.sql
	Purpose:	    Create view 6
	Created On:	    12/2/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	View 6 Requirements:
	Requirement: Each semester, Dr. Canada has to report all classes offered by the Department of Computer Science and Mathematics.
	For each of these courses, the number and percentage of computer science students who successfully complete the course with 
	a grade of C or better must be listed. Also required are the number and percentage of computer science students who do 
	NOT successfully complete the course with a grade of C or better.
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


DROP VIEW IF EXISTS v6_Course_Completion_Report
GO
CREATE VIEW dbo.v6_Course_Completion_Report 
AS


SELECT	SeasonName + ' ' + CAST(AcademicPeriods.AcademicYear AS VARCHAR) AS [Semester],
		SubjectAbrev + CourseNumber AS [Course No],
		Section, 
		(SELECT ISNULL(COUNT(StudentID), 0)
		FROM EnrolledStudents
		WHERE StudentGradeID <= 5 AND CourseSections.CourseSectionID = EnrolledStudents.CourseSectionID
		) AS [# Of Students Scoring C Or Above],
		CAST(ISNULL(((SELECT ISNULL(COUNT(StudentID), 0)
		FROM EnrolledStudents
		WHERE StudentGradeID <= 5 AND CourseSections.CourseSectionID = EnrolledStudents.CourseSectionID
		) * 100.0 / NULLIF((SELECT ISNULL(COUNT(StudentID), 0)
		FROM EnrolledStudents
		WHERE StudentGradeID != 20 AND  CourseSections.CourseSectionID = EnrolledStudents.CourseSectionID), 0)), 0) AS DECIMAL(5,2))
		AS [% Of Students Scoring C Or Above],
		(SELECT ISNULL(COUNT(StudentID), 0)
		FROM EnrolledStudents
		WHERE (StudentGradeID > 5 AND StudentGradeID != 20) AND CourseSections.CourseSectionID = EnrolledStudents.CourseSectionID
		) AS [# Of Students Scoring Below C],
		CAST(ISNULL(((SELECT ISNULL(COUNT(StudentID), 0)
		FROM EnrolledStudents
		WHERE (StudentGradeID > 5 AND StudentGradeID != 20) AND CourseSections.CourseSectionID = EnrolledStudents.CourseSectionID
		) * 100.0 / NULLIF((SELECT ISNULL(COUNT(StudentID), 0)
		FROM EnrolledStudents
		WHERE StudentGradeID != 20 AND CourseSections.CourseSectionID = EnrolledStudents.CourseSectionID), 0)), 0) AS DECIMAL(5,2))
		AS [% Of Students Scoring Below C]
FROM CourseSections
	INNER JOIN Courses c
		ON c.CourseID = CourseSections.CourseID
	INNER JOIN AcademicPeriods
		ON CourseSections.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
	INNER JOIN SeasonKeys 
		ON AcademicPeriods.SeasonID = SeasonKeys.SeasonID
	INNER JOIN Subjects
		ON Subjects.SubjectID = c.SubjectID
	INNER JOIN Departments
		ON Subjects.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentID = 2																					-- CONFIG: Department
	AND CourseSections.AcademicPeriodID = (SELECT CurrentAcademicPeriodID FROM ConfigSettings)						-- CONFIG: SEMESTER





GO
SELECT * FROM v6_Course_Completion_Report