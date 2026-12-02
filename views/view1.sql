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


DECLARE @MajorID INT = 1;
  
WITH Freshman AS (
	SELECT	Students.PersonID, 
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
	WHERE	MajorID = @MajorID 
			AND Students.StartAcademicPeriodID <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings)
			AND Students.EndReasonID IS NULL
	GROUP BY Students.PersonID
	HAVING SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
				) <= (SELECT FreshmanCreditHoursMax FROM ConfigSettings)
), Sophomore AS (
	SELECT	Students.PersonID, 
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
	WHERE	MajorID = @MajorID 
			AND Students.StartAcademicPeriodID <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings)
			AND Students.EndReasonID IS NULL
	GROUP BY Students.PersonID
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
	SELECT	Students.PersonID, 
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
	WHERE	MajorID = @MajorID 
			AND Students.StartAcademicPeriodID <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings)
			AND Students.EndReasonID IS NULL
	GROUP BY Students.PersonID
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
	SELECT	Students.PersonID, 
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
	WHERE	MajorID = @MajorID 
			AND Students.StartAcademicPeriodID <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings)
			AND Students.EndReasonID IS NULL
	GROUP BY Students.PersonID
	HAVING SUM(
				CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END
				) > (SELECT JuniorCreditHoursMax FROM ConfigSettings)
), Incoming AS (
	SELECT	Students.PersonID, 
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
	WHERE	MajorID = @MajorID
			AND Students.StartAcademicPeriodID > (SELECT CurrentAcademicPeriodID FROM ConfigSettings)
	GROUP BY Students.PersonID
), Alumni AS (
	SELECT	Students.PersonID, 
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
	WHERE	MajorID = @MajorID 
			AND EndReasonID = 1
	GROUP BY Students.PersonID
)
	SELECT COUNT(*) AS [Incoming Students]
	FROM Incoming
UNION ALL
	SELECT COUNT(*) AS [1st Year Students]
	FROM Freshman
UNION ALL
	SELECT COUNT(*) AS [2nd Year Students]
	FROM Sophomore
UNION ALL
	SELECT COUNT(*) AS [3rd Year Students]
	FROM Juniors
UNION ALL
	SELECT COUNT(*) AS [4th Year Students]
	FROM Seniors
UNION ALL
	SELECT COUNT(*) AS [Alumni]
	FROM Alumni



