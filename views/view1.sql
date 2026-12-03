/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	view1.sql
	Purpose:	    Create view 1
	Created On:	    12/2/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	View 1 Requirements:
	Requirement: At the beginning of each academic year, Dr. Canada must report the current 
	number of Computer Science students and alumni by student classification and major 
	(i.e., 1st year CSCI, 2nd year CSCI, 3rd year CSCI, 4th year CSCI, alumni 
	CSCI, 1st year ISAT, 2nd year ISAT, etc.).
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


DROP VIEW IF EXISTS v1_Completion_Report
GO
CREATE VIEW dbo.v1_Completion_Report 
AS
WITH Freshman AS (
	SELECT	Students.PersonID, MajorID,
			SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
			) AS TotalHours
	FROM Students
		LEFT JOIN EnrolledStudents
			ON Students.PersonID = EnrolledStudents.StudentID
		INNER JOIN PersonMajors
			ON Students.PersonID = PersonMajors.PersonID
	WHERE	Students.StartAcademicPeriodID <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings)
			AND Students.EndReasonID IS NULL
			AND PersonMajors.StartAcademicPeriodID = (
			SELECT MAX(pm2.StartAcademicPeriodID)
			FROM PersonMajors pm2
			WHERE pm2.PersonID = Students.PersonID)
	GROUP BY Students.PersonID, MajorID
	HAVING SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
				) <= (SELECT FreshmanCreditHoursMax FROM ConfigSettings)
), Sophomore AS (
	SELECT	Students.PersonID, MajorID,
			SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
			) AS TotalHours
	FROM Students
		LEFT JOIN EnrolledStudents
			ON Students.PersonID = EnrolledStudents.StudentID
		INNER JOIN PersonMajors
			ON Students.PersonID = PersonMajors.PersonID
	WHERE	Students.StartAcademicPeriodID <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings)
			AND Students.EndReasonID IS NULL
			AND PersonMajors.StartAcademicPeriodID = (
			SELECT MAX(pm2.StartAcademicPeriodID)
			FROM PersonMajors pm2
			WHERE pm2.PersonID = Students.PersonID)
	GROUP BY Students.PersonID, MajorID
	HAVING SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
				) <= (SELECT SophomoreCreditHoursMax FROM ConfigSettings) AND 
			SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
				) > (SELECT FreshmanCreditHoursMax FROM ConfigSettings)
), Juniors AS (
	SELECT	Students.PersonID, MajorID, 
			SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
			) AS TotalHours
	FROM Students
		LEFT JOIN EnrolledStudents
			ON Students.PersonID = EnrolledStudents.StudentID
		INNER JOIN PersonMajors
			ON Students.PersonID = PersonMajors.PersonID
	WHERE	Students.StartAcademicPeriodID <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings)
			AND Students.EndReasonID IS NULL
			AND PersonMajors.StartAcademicPeriodID = (
			SELECT MAX(pm2.StartAcademicPeriodID)
			FROM PersonMajors pm2
			WHERE pm2.PersonID = Students.PersonID)
	GROUP BY Students.PersonID, MajorID
	HAVING SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
				) <= (SELECT JuniorCreditHoursMax FROM ConfigSettings) AND 
			SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
				) > (SELECT SophomoreCreditHoursMax FROM ConfigSettings)
), Seniors AS (
	SELECT	Students.PersonID, MajorID,
			SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
			) AS TotalHours
	FROM Students
		LEFT JOIN EnrolledStudents
			ON Students.PersonID = EnrolledStudents.StudentID
		INNER JOIN PersonMajors
			ON Students.PersonID = PersonMajors.PersonID
	WHERE	Students.StartAcademicPeriodID <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings)
			AND Students.EndReasonID IS NULL
			AND PersonMajors.StartAcademicPeriodID = (
			SELECT MAX(pm2.StartAcademicPeriodID)
			FROM PersonMajors pm2
			WHERE pm2.PersonID = Students.PersonID)
	GROUP BY Students.PersonID, MajorID
	HAVING SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
				) > (SELECT JuniorCreditHoursMax FROM ConfigSettings)
), Incoming AS (
	SELECT	Students.PersonID, MajorID, 
			SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
			) AS TotalHours
	FROM Students
		LEFT JOIN EnrolledStudents
			ON Students.PersonID = EnrolledStudents.StudentID
		INNER JOIN PersonMajors
			ON Students.PersonID = PersonMajors.PersonID
	WHERE	Students.StartAcademicPeriodID > (SELECT CurrentAcademicPeriodID FROM ConfigSettings)
		AND PersonMajors.StartAcademicPeriodID = (
			SELECT MAX(pm2.StartAcademicPeriodID)
			FROM PersonMajors pm2
			WHERE pm2.PersonID = Students.PersonID)
	GROUP BY Students.PersonID, MajorID
), Alumni AS (
	SELECT	Students.PersonID, MajorID, 
			SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
			) AS TotalHours
	FROM Students
		LEFT JOIN EnrolledStudents
			ON Students.PersonID = EnrolledStudents.StudentID
		INNER JOIN PersonMajors
			ON Students.PersonID = PersonMajors.PersonID
	WHERE	EndReasonID = 1
		AND PersonMajors.StartAcademicPeriodID = (
			SELECT MAX(pm2.StartAcademicPeriodID)
			FROM PersonMajors pm2
			WHERE pm2.PersonID = Students.PersonID)
	GROUP BY Students.PersonID, MajorID
)
	SELECT 'Alumni:' AS ' ', 
			(SELECT COUNT(*) 
			FROM Alumni
			WHERE MajorID = 1) AS 'CSCI',
			(SELECT COUNT(*) 
			FROM Alumni
			WHERE MajorID = 2) AS 'ISAT',
			(SELECT COUNT(*) 
			FROM Alumni
			WHERE MajorID = 3) AS 'MATH',
			(SELECT COUNT(*) 
			FROM Alumni
			WHERE MajorID = 4) AS 'PSYC'
UNION ALL
	SELECT '4th+ Year Students:' AS ' ', 
			(SELECT COUNT(*) 
			FROM Seniors
			WHERE MajorID = 1) AS 'CSCI',
			(SELECT COUNT(*) 
			FROM Seniors
			WHERE MajorID = 2) AS 'ISAT',
			(SELECT COUNT(*) 
			FROM Seniors
			WHERE MajorID = 3) AS 'MATH',
			(SELECT COUNT(*) 
			FROM Seniors
			WHERE MajorID = 4) AS 'PSYC'
UNION ALL
	SELECT '3rd Year Students:' AS ' ', 
			(SELECT COUNT(*) 
			FROM Juniors
			WHERE MajorID = 1) AS 'CSCI',
			(SELECT COUNT(*) 
			FROM Juniors
			WHERE MajorID = 2) AS 'ISAT',
			(SELECT COUNT(*) 
			FROM Juniors
			WHERE MajorID = 3) AS 'MATH',
			(SELECT COUNT(*) 
			FROM Juniors
			WHERE MajorID = 4) AS 'PSYC'
UNION ALL
	SELECT '2nd Year Students:' AS ' ', 
			(SELECT COUNT(*) 
			FROM Sophomore
			WHERE MajorID = 1) AS 'CSCI',
			(SELECT COUNT(*) 
			FROM Sophomore
			WHERE MajorID = 2) AS 'ISAT',
			(SELECT COUNT(*) 
			FROM Sophomore
			WHERE MajorID = 3) AS 'MATH',
			(SELECT COUNT(*) 
			FROM Sophomore
			WHERE MajorID = 4) AS 'PSYC'
UNION ALL
	SELECT '1st Year Students:' AS ' ', 
			(SELECT COUNT(*) 
			FROM Freshman
			WHERE MajorID = 1) AS 'CSCI',
			(SELECT COUNT(*) 
			FROM Freshman
			WHERE MajorID = 2) AS 'ISAT',
			(SELECT COUNT(*) 
			FROM Freshman
			WHERE MajorID = 3) AS 'MATH',
			(SELECT COUNT(*) 
			FROM Freshman
			WHERE MajorID = 4) AS 'PSYC'
UNION ALL
	SELECT 'Incoming Students:' AS ' ', 
			(SELECT COUNT(*) 
			FROM Incoming
			WHERE MajorID = 1) AS 'CSCI',
			(SELECT COUNT(*) 
			FROM Incoming
			WHERE MajorID = 2) AS 'ISAT',
			(SELECT COUNT(*) 
			FROM Incoming
			WHERE MajorID = 3) AS 'MATH',
			(SELECT COUNT(*) 
			FROM Incoming
			WHERE MajorID = 4) AS 'PSYC'
GO