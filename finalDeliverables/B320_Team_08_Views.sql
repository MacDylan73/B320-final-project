/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	B320_Team_08_Views.sql
	Purpose:	    Create views used for the B320 Final Project
	Created On:	    12/3/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	Notes:			Most views (if not a matrix) may be filtered using DepartmentID 
					and/or AcademicPeriodID. This allows the same views to work for other 
					department chairs (ex: PSYC) and views with unspecified time periods
					can filter academic periods.
					File also contains function for calculating GPA which is used in several views.
	To Use:			Run entire file to create and populate all tables.
					File may be run repeatedly. 
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


------------------------------------------ GPA Calculation Function --------------------------------------------
CREATE OR ALTER FUNCTION dbo.fn_GetStudentGPAs()
RETURNS TABLE
AS
RETURN
(
    WITH SemesterGrades AS (
        SELECT
            es.StudentID,
            cs.AcademicPeriodID,
            SUM(g.QualityPoints * es.CreditHours) AS TotalPoints,
            SUM(es.CreditHours) AS TotalCredits
        FROM EnrolledStudents es
        INNER JOIN CourseSections cs
            ON es.CourseSectionID = cs.CourseSectionID
        INNER JOIN Grades g
            ON es.StudentGradeID = g.GradeID
        WHERE g.QualityPoints IS NOT NULL
        GROUP BY es.StudentID, cs.AcademicPeriodID
    )
    SELECT
        StudentID,
        AcademicPeriodID,
        TotalPoints / NULLIF(TotalCredits, 0)  AS SemesterGPA,
        SUM(TotalPoints) OVER (
            PARTITION BY StudentID
            ORDER BY AcademicPeriodID
        ) /
        NULLIF(SUM(TotalCredits) OVER (
            PARTITION BY StudentID
            ORDER BY AcademicPeriodID
        ), 0) AS CumulativeGPA
    FROM SemesterGrades
);
GO
-------------------------------------------------------- END GPA Calculation Function ----------------------------------------------------------


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	VIEW 1 - Completion Report

	View 1 Requirements:
	Requirement: At the beginning of each academic year, Dr. Canada must report the current 
	number of Computer Science students and alumni by student classification and major 
	(i.e., 1st year CSCI, 2nd year CSCI, 3rd year CSCI, 4th year CSCI, alumni 
	CSCI, 1st year ISAT, 2nd year ISAT, etc.).

	Display:
	Results for all departments in matrix
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
DROP VIEW IF EXISTS dbo.v1_Completion_Report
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
--------------------------------------------------- END View 1 ----------------------------------------------------------


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	VIEW 2A - Student Progress Report (Good Standing)
	
	View 2a Requirements:
	Each semester, Dr. Canada must report the number of current Computer Science students that have a semester GPA of 2.0 or better. 
	This information needs to be broken out by student classification and major. 
	This information should be broken out by student classification and major (i.e., 1st year CSCI, 2nd year CSCI, 3rd year CSCI, 4th year CSCI, 1st year ISAT, etc.).

	Display: Can filter semesters using AcademicPeriodID in where clause
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
DROP VIEW IF EXISTS dbo.v2a_Student_Progress_Report_GoodStanding
GO
CREATE VIEW dbo.v2a_Student_Progress_Report_GoodStanding
AS
WITH Freshmen AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
     INNER JOIN dbo.fn_GetStudentGPAs() AS GPA
            ON Students.PersonID = GPA.StudentID
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID
    )
      
         INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID
                )
    WHERE GPA.SemesterGPA >= 2.0
        AND Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND (
            Students.EndAcademicPeriodID IS NULL
            OR Students.EndAcademicPeriodID >= GPA.AcademicPeriodID )
    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID
    HAVING   
        SUM (
			CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END ) <= (
        SELECT FreshmanCreditHoursMax
        FROM ConfigSettings
    )
), Sophomores AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
        INNER JOIN dbo.fn_GetStudentGPAs() AS GPA
            ON Students.PersonID = GPA.StudentID
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID -- Identifies the earlier courses used to calculate the student's classification entering that semester.
            ) -- For each student's semester GPA, what was their academic classification when that semester began?
        INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID -- checks that the student had already started that major by the semester being evaluated
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL -- The major has not ended
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID -- The major was still active during the semester being evaluated
            ) -- These two lines ensure that the major hadnt ended before the semester we're evaluating.
    WHERE GPA.SemesterGPA >= 2.0
        AND Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND (
            Students.EndAcademicPeriodID IS NULL
            OR Students.EndAcademicPeriodID >= GPA.AcademicPeriodID
        ) -- Checks to see if the student was enrolled at the university during the semester being evaluated
    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID
    HAVING SUM(
        CASE
            WHEN StudentGradeID IN (1, 2, 3, 4, 5)
            THEN CreditHours
            ELSE 0
        END
    ) <= (
        SELECT SophomoreCreditHoursMax
        FROM ConfigSettings)
     AND    
        SUM (
			CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END ) > (
        SELECT FreshmanCreditHoursMax
        FROM ConfigSettings
    )
), Juniors AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
        INNER JOIN dbo.fn_GetStudentGPAs() AS GPA
            ON Students.PersonID = GPA.StudentID
        
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID
    )
        INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID -- checks that the student had already started that major by the semester being evaluated
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL -- The major has not ended
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID -- The major was still active during the semester being evaluated
            ) -- These two lines ensure that the major hadnt ended before the semester we're evaluating.
    WHERE GPA.SemesterGPA >= 2.0
        AND Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND (
            Students.EndAcademicPeriodID IS NULL
            OR Students.EndAcademicPeriodID >= GPA.AcademicPeriodID
        ) -- Checks to see if the student was enrolled at the university during the semester being evaluated
    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID
    HAVING SUM(
        CASE
            WHEN StudentGradeID IN (1, 2, 3, 4, 5)
            THEN CreditHours
            ELSE 0
        END
    ) <= (
        SELECT JuniorCreditHoursMax
        FROM ConfigSettings)
     AND    
        SUM (
			CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END ) > (
        SELECT SophomoreCreditHoursMax
        FROM ConfigSettings
    )
), Seniors AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
    INNER JOIN dbo.fn_GetStudentGPAs() AS GPA
            ON Students.PersonID = GPA.StudentID
        
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID
    )
          INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID -- checks that the student had already started that major by the semester being evaluated
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL -- The major has not ended
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID -- The major was still active during the semester being evaluated
            ) -- These two lines ensure that the major hadnt ended before the semester we're evaluating.
    WHERE GPA.SemesterGPA >= 2.0
        AND Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND (
            Students.EndAcademicPeriodID IS NULL
            OR Students.EndAcademicPeriodID >= GPA.AcademicPeriodID
        ) -- Checks to see if the student was enrolled at the university during the semester being evaluated


    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID
    HAVING SUM(
        CASE
            WHEN StudentGradeID IN (1, 2, 3, 4, 5)
            THEN CreditHours
            ELSE 0
        END
    ) > (
        SELECT JuniorCreditHoursMax
        FROM ConfigSettings
    )
)
SELECT
    AllStudents.AcademicPeriodID,
    SeasonName + ' ' + CAST(AcademicPeriods.AcademicYear AS VARCHAR) AS [Semester],
    Classification,
    COUNT(CASE WHEN MajorID = 1 THEN 1 END) AS CSCI,
    COUNT(CASE WHEN MajorID = 2 THEN 1 END) AS ISAT,
    COUNT(CASE WHEN MajorID = 3 THEN 1 END) AS MATH,
    COUNT(CASE WHEN MajorID = 4 THEN 1 END) AS PSYC
FROM (
    SELECT AcademicPeriodID, MajorID, '1st Year' AS Classification
    FROM Freshmen

    UNION ALL

    SELECT AcademicPeriodID, MajorID, '2nd Year'
    FROM Sophomores

    UNION ALL

    SELECT AcademicPeriodID, MajorID, '3rd Year'
    FROM Juniors

    UNION ALL

    SELECT AcademicPeriodID, MajorID, '4th Year'
    FROM Seniors
) AS AllStudents
INNER JOIN AcademicPeriods
ON Allstudents.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
INNER JOIN SeasonKeys
ON SeasonKeys.SeasonID = AcademicPeriods.SeasonID

GROUP BY AllStudents.AcademicPeriodID, SeasonName, AcademicYear, Classification;
GO
--------------------------------------------------- END View 2a ----------------------------------------------------------


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	VIEW 2B - Student Progress Report (Academic Probation)
	
	View 2b Requirements:
	Each semester, Dr. Canada must report the number of current Computer Science students that have a semester GPA 
    less than 2.0. This information needs to be broken out by student classification and major. 
    This information should be broken out by student classification and major (i.e., 1st year CSCI, 
    2nd year CSCI, 3rd year CSCI, 4th year CSCI, 1st year ISAT, etc.).

    Display: 
    Can filter semesters using AcademicPeriodID in where clause
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
DROP VIEW IF EXISTS dbo.v2b_Student_Progress_Report_AcademicProbation
GO
CREATE VIEW dbo.v2b_Student_Progress_Report_AcademicProbation
AS
WITH Freshmen AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
     INNER JOIN dbo.fn_GetStudentGPAs() AS GPA
            ON Students.PersonID = GPA.StudentID
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID
    )
      
         INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID
                )
    WHERE GPA.SemesterGPA < 2.0
        AND Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND (
            Students.EndAcademicPeriodID IS NULL
            OR Students.EndAcademicPeriodID >= GPA.AcademicPeriodID )
    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID
    HAVING   
        SUM (
			CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END ) <= (
        SELECT FreshmanCreditHoursMax
        FROM ConfigSettings
    )
), Sophomores AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
        INNER JOIN dbo.fn_GetStudentGPAs() AS GPA
            ON Students.PersonID = GPA.StudentID
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID -- Identifies the earlier courses used to calculate the student's classification entering that semester.
            ) -- For each student's semester GPA, what was their academic classification when that semester began?
        INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID -- checks that the student had already started that major by the semester being evaluated
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL -- The major has not ended
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID -- The major was still active during the semester being evaluated
            ) -- These two lines ensure that the major hadnt ended before the semester we're evaluating.
    WHERE GPA.SemesterGPA < 2.0
        AND Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND (
            Students.EndAcademicPeriodID IS NULL
            OR Students.EndAcademicPeriodID >= GPA.AcademicPeriodID
        ) -- Checks to see if the student was enrolled at the university during the semester being evaluated
    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID
    HAVING SUM(
        CASE
            WHEN StudentGradeID IN (1, 2, 3, 4, 5)
            THEN CreditHours
            ELSE 0
        END
    ) <= (
        SELECT SophomoreCreditHoursMax
        FROM ConfigSettings)
     AND    
        SUM (
			CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END ) > (
        SELECT FreshmanCreditHoursMax
        FROM ConfigSettings
    )
), Juniors AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
        INNER JOIN dbo.fn_GetStudentGPAs() AS GPA
            ON Students.PersonID = GPA.StudentID
        
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID
    )
        INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID -- checks that the student had already started that major by the semester being evaluated
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL -- The major has not ended
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID -- The major was still active during the semester being evaluated
            ) -- These two lines ensure that the major hadnt ended before the semester we're evaluating.
    WHERE GPA.SemesterGPA < 2.0
        AND Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND (
            Students.EndAcademicPeriodID IS NULL
            OR Students.EndAcademicPeriodID >= GPA.AcademicPeriodID
        ) -- Checks to see if the student was enrolled at the university during the semester being evaluated
    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID
    HAVING SUM(
        CASE
            WHEN StudentGradeID IN (1, 2, 3, 4, 5)
            THEN CreditHours
            ELSE 0
        END
    ) <= (
        SELECT JuniorCreditHoursMax
        FROM ConfigSettings)
     AND    
        SUM (
			CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END ) > (
        SELECT SophomoreCreditHoursMax
        FROM ConfigSettings
    )
), Seniors AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
    INNER JOIN dbo.fn_GetStudentGPAs() AS GPA
            ON Students.PersonID = GPA.StudentID
        
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID
    )
          INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID -- checks that the student had already started that major by the semester being evaluated
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL -- The major has not ended
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID -- The major was still active during the semester being evaluated
            ) -- These two lines ensure that the major hadnt ended before the semester we're evaluating.
    WHERE GPA.SemesterGPA < 2.0
        AND Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND (
            Students.EndAcademicPeriodID IS NULL
            OR Students.EndAcademicPeriodID >= GPA.AcademicPeriodID
        ) -- Checks to see if the student was enrolled at the university during the semester being evaluated


    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID
    HAVING SUM(
        CASE
            WHEN StudentGradeID IN (1, 2, 3, 4, 5)
            THEN CreditHours
            ELSE 0
        END
    ) > (
        SELECT JuniorCreditHoursMax
        FROM ConfigSettings
    )
)
SELECT
    AllStudents.AcademicPeriodID,
    SeasonName + ' ' + CAST(AcademicPeriods.AcademicYear AS VARCHAR) AS [Semester],
    Classification,
    COUNT(CASE WHEN MajorID = 1 THEN 1 END) AS CSCI,
    COUNT(CASE WHEN MajorID = 2 THEN 1 END) AS ISAT,
    COUNT(CASE WHEN MajorID = 3 THEN 1 END) AS MATH,
    COUNT(CASE WHEN MajorID = 4 THEN 1 END) AS PSYC
FROM (
    SELECT AcademicPeriodID, MajorID, '1st Year' AS Classification
    FROM Freshmen

    UNION ALL

    SELECT AcademicPeriodID, MajorID, '2nd Year'
    FROM Sophomores

    UNION ALL

    SELECT AcademicPeriodID, MajorID, '3rd Year'
    FROM Juniors

    UNION ALL

    SELECT AcademicPeriodID, MajorID, '4th Year'
    FROM Seniors
) AS AllStudents
INNER JOIN AcademicPeriods
ON Allstudents.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
INNER JOIN SeasonKeys
ON SeasonKeys.SeasonID = AcademicPeriods.SeasonID

GROUP BY AllStudents.AcademicPeriodID, SeasonName, AcademicYear, Classification;
GO
------------------------------------------------------- End View 2b -------------------------------------------------------------


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	VIEW 3 - Student GPA Report
	
	View 3 Requirements:
	Each semester, Dr. Canada must report the number of current Computer Science students by "GPA range". 
	That is, the number of students with their overall GPA in the A range, the number with a GPA in the B+ range, the number with a GPA in the B range, etc. 
	This information should be broken out by student classification and major (i.e., 1st year CSCI, 2nd year CSCI, 3rd year CSCI, 4th year CSCI, 1st year ISAT, etc.).
	Be sure to limit the results to current students (i.e., do NOT include alumni). 

    Display:
    Can filter using AcademicPeriodID in where clause
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
DROP VIEW IF EXISTS dbo.v3_Student_GPA_Report
GO
CREATE VIEW dbo.v3_Student_GPA_Report
AS


WITH Freshmen AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        GPA.CumulativeGPA,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
     INNER JOIN dbo.fn_GetStudentGPAs() AS GPA
            ON Students.PersonID = GPA.StudentID
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID
    )
      
         INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID
                )
    WHERE Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND Students.EndAcademicPeriodID IS NULL
    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID, GPA.CumulativeGPA
    HAVING   
        SUM (
			CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END ) <= (
        SELECT FreshmanCreditHoursMax
        FROM ConfigSettings
    )
), Sophomores AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        GPA.CumulativeGPA,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
        INNER JOIN dbo.fn_GetStudentGPAs() AS GPA
            ON Students.PersonID = GPA.StudentID
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID -- Identifies the earlier courses used to calculate the student's classification entering that semester.
            ) -- For each student's semester GPA, what was their academic classification when that semester began?
        INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID -- checks that the student had already started that major by the semester being evaluated
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL -- The major has not ended
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID -- The major was still active during the semester being evaluated
            ) -- These two lines ensure that the major hadnt ended before the semester we're evaluating.
        WHERE Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND Students.EndAcademicPeriodID IS NULL 
    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID, GPA.CumulativeGPA
    HAVING SUM(
        CASE
            WHEN StudentGradeID IN (1, 2, 3, 4, 5)
            THEN CreditHours
            ELSE 0
        END
    ) <= (
        SELECT SophomoreCreditHoursMax
        FROM ConfigSettings)
     AND    
        SUM (
			CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END ) > (
        SELECT FreshmanCreditHoursMax
        FROM ConfigSettings
    )
), Juniors AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        GPA.CumulativeGPA,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
        INNER JOIN dbo.fn_GetStudentGPAs() AS GPA
            ON Students.PersonID = GPA.StudentID
        
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID
    )
        INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID -- checks that the student had already started that major by the semester being evaluated
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL -- The major has not ended
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID -- The major was still active during the semester being evaluated
            ) -- These two lines ensure that the major hadnt ended before the semester we're evaluating.
    WHERE Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND Students.EndAcademicPeriodID IS NULL 
    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID, GPA.CumulativeGPA
    HAVING SUM(
        CASE
            WHEN StudentGradeID IN (1, 2, 3, 4, 5)
            THEN CreditHours
            ELSE 0
        END
    ) <= (
        SELECT JuniorCreditHoursMax
        FROM ConfigSettings)
     AND    
        SUM (
			CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END ) > (
        SELECT SophomoreCreditHoursMax
        FROM ConfigSettings
    )
), Seniors AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        GPA.CumulativeGPA,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
    INNER JOIN dbo.fn_GetStudentGPAs() AS GPA
            ON Students.PersonID = GPA.StudentID
        
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID
    )
          INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID -- checks that the student had already started that major by the semester being evaluated
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL -- The major has not ended
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID -- The major was still active during the semester being evaluated
            ) -- These two lines ensure that the major hadnt ended before the semester we're evaluating.
    WHERE Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND  Students.EndAcademicPeriodID IS NULL 


    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID, GPA.CumulativeGPA
    HAVING SUM(
        CASE
            WHEN StudentGradeID IN (1, 2, 3, 4, 5)
            THEN CreditHours
            ELSE 0
        END
    ) > (
        SELECT JuniorCreditHoursMax
        FROM ConfigSettings
    )
)
SELECT
    RangedStudents.AcademicPeriodID,
    SeasonName + ' ' + CAST(AcademicPeriods.AcademicYear AS VARCHAR) AS [Semester],
    Classification,
    GPARange AS [GPA Range],
    COUNT(CASE WHEN MajorID = 1 THEN 1 END) AS CSCI,
    COUNT(CASE WHEN MajorID = 2 THEN 1 END) AS ISAT,
    COUNT(CASE WHEN MajorID = 3 THEN 1 END) AS MATH,
    COUNT(CASE WHEN MajorID = 4 THEN 1 END) AS PSYC
FROM (
    SELECT
        PersonID,
        MajorID,
        AcademicPeriodID,
        Classification,
        CumulativeGPA,
        CASE
            WHEN CumulativeGPA >= 3.75 THEN 'A'
            WHEN CumulativeGPA >= 3.25 THEN 'B+'
            WHEN CumulativeGPA >= 2.75 THEN 'B'
            WHEN CumulativeGPA >= 2.25 THEN 'C+'
            WHEN CumulativeGPA >= 1.75 THEN 'C'
            WHEN CumulativeGPA >= 1.25 THEN 'D+'
            WHEN CumulativeGPA >= 0.50 THEN 'D'
            ELSE 'F'
        END AS GPARange
    FROM (
        SELECT PersonID, MajorID, AcademicPeriodID,
               CumulativeGPA, '1st Year' AS Classification
        FROM Freshmen

        UNION ALL

        SELECT PersonID, MajorID, AcademicPeriodID,
               CumulativeGPA, '2nd Year'
        FROM Sophomores

        UNION ALL

        SELECT PersonID, MajorID, AcademicPeriodID,
               CumulativeGPA, '3rd Year'
        FROM Juniors

        UNION ALL

        SELECT PersonID, MajorID, AcademicPeriodID,
               CumulativeGPA, '4th Year'
        FROM Seniors
    ) AS AllStudents
    ) AS Rangedstudents
INNER JOIN AcademicPeriods
ON Rangedstudents.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
INNER JOIN SeasonKeys
ON SeasonKeys.SeasonID = AcademicPeriods.SeasonID
GROUP BY Rangedstudents.AcademicPeriodID, SeasonName, AcademicYear, Classification, GPARange;
GO
--------------------------------------------------- END View 3 ----------------------------------------------------------


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	VIEW 4 - Student Academic Probation Report
	
	View 4 Requirements:
	To better assist their students, academic departments (such as Computer Science and Mathematics) need to know which of their students are struggling. 
    Each semester, Dr. Canada must identify the students who went on academic probation that semester (i.e., their GPA fell below 2.0 at the end of the prior semester). 
    For each student, include: their name, major, classification, semester GPA, and overall GPA.

    Display:
    Can filter using AcademicPeriodID in where clause
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */

/* The purpose of the classification CTEs is to determine whether a student was a freshman, sophomore, junior, or senior at the beginning of a specific semester, 
  based on the credit hours they had earned before that semester. */

DROP VIEW IF EXISTS v4_Student_Academic_Probation_Report
GO
CREATE VIEW dbo.v4_Student_Academic_Probation_Report
AS

WITH GPAHistory AS (
    SELECT
        StudentID,
        AcademicPeriodID,
        SemesterGPA,
        CumulativeGPA,
        LAG(SemesterGPA) OVER (
            PARTITION BY StudentID
            ORDER BY AcademicPeriodID
        ) AS PreviousSemesterGPA,
        LAG(CumulativeGPA) OVER (
            PARTITION BY StudentID
            ORDER BY AcademicPeriodID
        ) AS PreviousCumulativeGPA
    FROM dbo.fn_GetStudentGPAs()
), Freshmen AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
     INNER JOIN GPAHistory AS GPA
            ON Students.PersonID = GPA.StudentID
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID
    )
      
         INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID
                )
    WHERE GPA.PreviousCumulativeGPA < 2.0
        AND Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND (
            Students.EndAcademicPeriodID IS NULL
            OR Students.EndAcademicPeriodID >= GPA.AcademicPeriodID )
    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID
    HAVING   
        SUM (
			CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END ) <= (
        SELECT FreshmanCreditHoursMax
        FROM ConfigSettings
    )
), Sophomores AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
        INNER JOIN GpaHistory AS GPA
            ON Students.PersonID = GPA.StudentID
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID -- Identifies the earlier courses used to calculate the student's classification entering that semester.
            ) -- For each student's semester GPA, what was their academic classification when that semester began?
        INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID -- checks that the student had already started that major by the semester being evaluated
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL -- The major has not ended
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID -- The major was still active during the semester being evaluated
            ) -- These two lines ensure that the major hadnt ended before the semester we're evaluating.
    WHERE GPA.PreviousCumulativeGPA < 2.0
        AND Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND (
            Students.EndAcademicPeriodID IS NULL
            OR Students.EndAcademicPeriodID >= GPA.AcademicPeriodID
        ) -- Checks to see if the student was enrolled at the university during the semester being evaluated
    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID
    HAVING SUM(
        CASE
            WHEN StudentGradeID IN (1, 2, 3, 4, 5)
            THEN CreditHours
            ELSE 0
        END
    ) <= (
        SELECT SophomoreCreditHoursMax
        FROM ConfigSettings)
     AND    
        SUM (
			CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END ) > (
        SELECT FreshmanCreditHoursMax
        FROM ConfigSettings
    )
), Juniors AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
        INNER JOIN GPAHistory AS GPA
            ON Students.PersonID = GPA.StudentID
        
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID
    )
        INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID -- checks that the student had already started that major by the semester being evaluated
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL -- The major has not ended
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID -- The major was still active during the semester being evaluated
            ) -- These two lines ensure that the major hadnt ended before the semester we're evaluating.
    WHERE GPA.PreviousCumulativeGPA < 2.0
        AND Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND (
            Students.EndAcademicPeriodID IS NULL
            OR Students.EndAcademicPeriodID >= GPA.AcademicPeriodID
        ) -- Checks to see if the student was enrolled at the university during the semester being evaluated
    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID
    HAVING SUM(
        CASE
            WHEN StudentGradeID IN (1, 2, 3, 4, 5)
            THEN CreditHours
            ELSE 0
        END
    ) <= (
        SELECT JuniorCreditHoursMax
        FROM ConfigSettings)
     AND    
        SUM (
			CASE	
					WHEN StudentGradeID IN (1, 2, 3, 4, 5)
					THEN CreditHours
					ELSE 0
				END ) > (
        SELECT SophomoreCreditHoursMax
        FROM ConfigSettings
    )
), Seniors AS (
    SELECT
        Students.PersonID,
        PersonMajors.MajorID,
        GPA.AcademicPeriodID,
        SUM(
            CASE
                WHEN StudentGradeID IN (1, 2, 3, 4, 5)
                THEN CreditHours
                ELSE 0
            END
        ) AS TotalHours
    FROM Students
    INNER JOIN GPAHistory AS GPA
            ON Students.PersonID = GPA.StudentID
        
        LEFT JOIN EnrolledStudents
            ON Students.PersonID = EnrolledStudents.StudentID
            AND EnrolledStudents.CourseSectionID IN (
            SELECT CourseSectionID
            FROM CourseSections
            WHERE AcademicPeriodID < GPA.AcademicPeriodID
    )
          INNER JOIN PersonMajors
            ON Students.PersonID = PersonMajors.PersonID
            AND PersonMajors.StartAcademicPeriodID <= GPA.AcademicPeriodID -- checks that the student had already started that major by the semester being evaluated
            AND (
                PersonMajors.EndAcademicPeriodID IS NULL -- The major has not ended
                OR PersonMajors.EndAcademicPeriodID >= GPA.AcademicPeriodID -- The major was still active during the semester being evaluated
            ) -- These two lines ensure that the major hadnt ended before the semester we're evaluating.
    WHERE GPA.PreviousCumulativeGPA < 2.0
        AND Students.StartAcademicPeriodID <= GPA.AcademicPeriodID
        AND (
            Students.EndAcademicPeriodID IS NULL
            OR Students.EndAcademicPeriodID >= GPA.AcademicPeriodID
        ) -- Checks to see if the student was enrolled at the university during the semester being evaluated


    GROUP BY Students.PersonID, PersonMajors.MajorID, GPA.AcademicPeriodID
    HAVING SUM(
        CASE
            WHEN StudentGradeID IN (1, 2, 3, 4, 5)
            THEN CreditHours
            ELSE 0
        END
    ) > (
        SELECT JuniorCreditHoursMax
        FROM ConfigSettings
    )
)
SELECT
    AllStudents.AcademicPeriodID,
    SeasonName + ' ' + CAST(AcademicPeriods.AcademicYear AS VARCHAR) AS [Semester],
    AllStudents.PersonID AS StudentID,
    CONCAT_WS( -- concatenate with seperator,  joins two or more strings into a single string using a specified separator as the first argument.
    ' ',
    Persons.PersonFName,
    NULLIF(TRIM(Persons.PersonMInitial), ''),
    Persons.PersonLName
    ) AS [Student Name],
    MajorName AS [Major Name],
    CAST(GPA.PreviousSemesterGPA AS Decimal(5,2)) AS [Semester GPA],
    CAST(GPA.PreviousCumulativeGPA AS Decimal(5,2)) AS [Overall GPA],
    Classification
FROM (
    SELECT PersonID, AcademicPeriodID, MajorID, '1st Year' AS Classification
    FROM Freshmen

    UNION ALL

    SELECT PersonID, AcademicPeriodID, MajorID, '2nd Year'
    FROM Sophomores

    UNION ALL

    SELECT PersonID, AcademicPeriodID, MajorID, '3rd Year'
    FROM Juniors

    UNION ALL

    SELECT PersonID, AcademicPeriodID, MajorID, '4th Year'
    FROM Seniors
) AS AllStudents
INNER JOIN AcademicPeriods
ON Allstudents.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
INNER JOIN SeasonKeys
ON SeasonKeys.SeasonID = AcademicPeriods.SeasonID
INNER JOIN Persons
    ON AllStudents.PersonID = Persons.PersonID
INNER JOIN GPAHistory AS GPA
    ON AllStudents.PersonID = GPA.StudentID
    AND AllStudents.AcademicPeriodID = GPA.AcademicPeriodID -- ensures you're retrieving their GPA from the correct semester.
INNER JOIN Majors
    ON Majors.MajorID = AllStudents.MajorID
GO
------------------------------------------------- End View 4 --------------------------------------------------------------------------


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
    VIEW 5 - Student Repeating Courses Report
    
	View 5 Requirements:
	To better assist their students, academic departments (such as Computer Science and Mathematics) need to know which of their students have and/or are repeating courses. 
    At the beginning of each semester, Dr. Canada needs a list of students that have and/or are currently repeating courses. The course, the semesters in which it was taken, 
    as well as the two respective grades are important, and need to be included. You should think of these as the initial attempt and the final attempt at the course. 
    If the student is currently re-taking the course, instead of a grade for the final attempt display 'in progress'.
    Note: to test this view, you will likely need to mock-up additional student data.

    Display:
    Can filter using InitialAcademicPeriodID, FinalAcademicPeriodID, and/or DepartmentID
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
DROP VIEW IF EXISTS dbo.v5_Student_Repeating_Courses_Report
GO
CREATE VIEW dbo.v5_Student_Repeating_Courses_Report
AS

WITH CourseAttempts AS (
    SELECT
        EnrolledStudents.StudentID,
        CourseSections.CourseID,
        CourseSections.AcademicPeriodID,
        StudentGradeID,
        ROW_NUMBER() OVER (
                PARTITION BY EnrolledStudents.StudentID, CourseSections.CourseID
                ORDER BY CourseSections.AcademicPeriodID ASC,
                         CourseSections.CourseSectionID ASC
            ) AS InitialAttempt,

            ROW_NUMBER() OVER (
                PARTITION BY EnrolledStudents.StudentID, CourseSections.CourseID
                ORDER BY CourseSections.AcademicPeriodID DESC,
                         CourseSections.CourseSectionID DESC
            ) AS FinalAttempt,
           
        COUNT(*) OVER (
                PARTITION BY EnrolledStudents.StudentID, CourseSections.CourseID
            )   AS TotalAttempts

    FROM EnrolledStudents
    INNER JOIN CourseSections
        ON EnrolledStudents.CourseSectionID = CourseSections.CourseSectionID
        )

SELECT -- to get one row per student and course
    Persons.PersonID,
    CONCAT_WS( -- concatenate with seperator,  joins two or more strings into a single string using a specified separator as the first argument.
    ' ',
    Persons.PersonFName,
    NULLIF(TRIM(Persons.PersonMInitial), ''),
    Persons.PersonLName
    ) AS [Student Name],
    CONCAT(Subjects.SubjectAbrev, ' ', Courses.CourseNumber) AS Course,
    Initial.AcademicPeriodID AS InitialAcademicPeriodID,
    CONCAT(InitialSeason.SeasonName, ' ', InitialPeriod.AcademicYear) AS [Initial Semester],
    InitialGrades.Grade AS [Initial Grade],
    Final.AcademicPeriodID AS FinalAcademicPeriodID,
    CONCAT(FinalSeason.SeasonName, ' ', FinalPeriod.AcademicYear) AS [Final Semester],
    CASE
        WHEN Final.StudentGradeID = 20 THEN 'in progress'
        ELSE FinalGrades.Grade
    END AS [Final Grade],
    Departments.DepartmentID,
    Departments.DepartmentName AS [Department Name]

FROM CourseAttempts AS Initial
INNER JOIN CourseAttempts AS Final
    ON Initial.StudentID = Final.StudentID
    AND Initial.CourseID = Final.CourseID
    AND Initial.InitialAttempt = 1
    AND Final.FinalAttempt = 1
LEFT JOIN Grades AS InitialGrades
ON Initial.StudentGradeID = InitialGrades.GradeID
LEFT JOIN Grades AS FinalGrades
ON Final.StudentGradeID = FinalGrades.GradeID
INNER JOIN AcademicPeriods AS InitialPeriod
ON Initial.AcademicPeriodID = InitialPeriod.AcademicPeriodID
INNER JOIN AcademicPeriods AS FinalPeriod
ON Final.AcademicPeriodID = FinalPeriod.AcademicPeriodID
INNER JOIN Courses
ON Initial.CourseID = Courses.CourseID
INNER JOIN Subjects
ON Courses.SubjectID = Subjects.SubjectID
INNER JOIN Persons
ON Persons.PersonID = Initial.StudentID
INNER JOIN SeasonKeys AS InitialSeason
ON InitialPeriod.SeasonID = InitialSeason.SeasonID
INNER JOIN SeasonKeys AS FinalSeason
ON FinalPeriod.SeasonID = FinalSeason.SeasonID
INNER JOIN PersonMajors
ON Persons.PersonID = PersonMajors.PersonID
INNER JOIN Majors
ON PersonMajors.MajorID = Majors.MajorID
INNER JOIN Departments
ON Majors.MajorDepartmentID = Departments.DepartmentID


WHERE Initial.TotalAttempts >= 2;

GO
------------------------------------------------- End View 5 --------------------------------------------------------------------------


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	VIEW 6 - Course Completion Report
	
	View 6 Requirements:
	Requirement: Each semester, Dr. Canada has to report all classes offered by the Department of Computer Science and Mathematics.
	For each of these courses, the number and percentage of computer science students who successfully complete the course with 
	a grade of C or better must be listed. Also required are the number and percentage of computer science students who do 
	NOT successfully complete the course with a grade of C or better.

    Note:
    Current courses are IP grades and will show 0s
    Courses with no mocked up students will also show 0s

    Display:
    Can filter using DepartmentID and/or AcademicPeriodID in where clause
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
DROP VIEW IF EXISTS dbo.v6_Course_Completion_Report
GO
CREATE VIEW dbo.v6_Course_Completion_Report 
AS
SELECT	AcademicPeriods.AcademicPeriodID,
		SeasonName + ' ' + CAST(AcademicPeriods.AcademicYear AS VARCHAR) AS [Semester],
		Departments.DepartmentID,
		DepartmentName AS [Department Name],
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
GO
------------------------------------------------- End View 6 --------------------------------------------------------------------------


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	VIEW 7 - Course GPA Bottom Report
	
	View 7 Requirements:
	The Department of Computer Science often needs to assess the quality of instruction as well as the resources allocated to assist students in classes. 
	To do this, we must know in which classes students require assistance.
	Determine in which classes students historically received lower grades. 
	For each, display the average point value of the grades earned in the course (i.e., the average GPA of the class). 
	Limit the results to the bottom 5 classes offered by the Department of Computer Science. 

    Display:
    Can filter using DepartmentID
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
DROP VIEW IF EXISTS dbo.v7_Course_GPA_Bottom_Report
GO
CREATE VIEW dbo.v7_Course_GPA_Bottom_Report
AS
WITH CourseGPAs AS (
    SELECT
        Subjects.DepartmentID,
        Courses.CourseID,
        CONCAT(Subjects.SubjectAbrev, ' ', Courses.CourseNumber) AS Course,
        AVG(Grades.QualityPoints) AS [Average GPA] -- the average is taking the average gpa point value(quality points) of all grades earned by students in a particular course.

    FROM EnrolledStudents
    INNER JOIN CourseSections -- need to get the courseid to get the course, so we have to join course sections
        ON EnrolledStudents.CourseSectionID = CourseSections.CourseSectionID
    INNER JOIN Courses
        ON CourseSections.CourseID = Courses.CourseID
    INNER JOIN Subjects
        ON Courses.SubjectID = Subjects.SubjectID
    INNER JOIN Grades
        ON EnrolledStudents.StudentGradeID = Grades.GradeID

    WHERE Grades.QualityPoints IS NOT NULL

    GROUP BY
        Subjects.DepartmentID,
        Courses.CourseID,
        Subjects.SubjectAbrev,
        Courses.CourseNumber
),

RankedCourses AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY DepartmentID
            ORDER BY [Average GPA] ASC, CourseID ASC
        ) AS CourseRank
    FROM CourseGPAs
)

SELECT
    RankedCourses.DepartmentID,
    DepartmentName AS [Department Name],
    Course,
    CAST(RankedCourses.[Average GPA] AS DECIMAL(5,2)) AS [Average GPA]
FROM RankedCourses
INNER JOIN Departments
ON Departments.DepartmentID = RankedCourses.DepartmentID
WHERE CourseRank <= 5
GO
------------------------------------------------- End View 7 --------------------------------------------------------------------------


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
   	VIEW 8 - Classroom Usage Report
    
	View 8 Requirements:
	Classrooms at USCB require periodic upgrades and regular
	maintenance. Prioritization and scheduling of upgrades and
	maintenance require an understanding of classroom usage though.
	For each classroom, determine the number of classes taught in it by
	semester. Limit your results to the past 3 academic years. If no
	classes were taught in a classroom during a given semester, display
	the number zero (0) (i.e., do not leave it NULL). 

    Display:
    Can filter using AcademicPeriodID
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
DROP VIEW IF EXISTS dbo.v8_Classroom_Usage_Report
GO
CREATE VIEW dbo.v8_Classroom_Usage_Report
AS
SELECT	AcademicPeriods.AcademicPeriodID, 
		SeasonName + ' ' + CAST(AcademicPeriods.AcademicYear AS VARCHAR) AS [Semester],
		BuildingName + ' ' + RoomName AS [Room],
		(SELECT COUNT(DISTINCT csm.CourseSectionID)
		FROM CourseSectionMeetings csm
			INNER JOIN CourseSections cs
				ON csm.CourseSectionID = cs.CourseSectionID
		WHERE csm.RoomID = Rooms.RoomID AND cs.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
		) AS [Classes Used By]
FROM Rooms	
	CROSS JOIN (SELECT * FROM AcademicPeriods 
				WHERE AcademicPeriodID >= (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9 
					AND AcademicPeriodID <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings)) AS AcademicPeriods
	INNER JOIN SeasonKeys	
		ON SeasonKeys.SeasonID = AcademicPeriods.SeasonID
	INNER JOIN Buildings
		ON Rooms.BuildingID = Buildings.BuildingID
WHERE AcademicPeriods.AcademicPeriodID >= (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9
GROUP BY Rooms.RoomID, AcademicPeriods.AcademicPeriodID, SeasonName, AcademicYear, BuildingName, RoomName
GO
------------------------------------------------- End View 8 --------------------------------------------------------------------------


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	VIEW 9A - Instructor Teaching Load Report (Classes)
	
	View 9a Requirements:
	Requirement: Dr. Canada is responsible for balancing the instructional workload of those 
	teaching courses in the Department of Computer Science and Mathematics.
	For each instructor teaching CSCI, ISAT, or MATH courses, determine the number of 
	courses taught by semester. Limit your results to the past 3 academic years. If no 
	classes were taught during a given semester, display the number zero (0) (i.e., do not leave it NULL).
	Note: displaying a grand-total value for each instructor, to supplement the 
	individual semester values, is an easy means to add valuable information to this report. 

    Display:
    Can filter using AcademicPeriodID and/or DepartmentID
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
DROP VIEW IF EXISTS v9a_Instructor_Teaching_Load_Classes_Report
GO
CREATE VIEW dbo.v9a_Instructor_Teaching_Load_Classes_Report
AS
SELECT	AcademicPeriods.AcademicPeriodID,
		SeasonName + ' ' + CAST(AcademicPeriods.AcademicYear AS VARCHAR) AS [Semester],
		Departments.DepartmentID,
		DepartmentName AS [Department Name],
		PersonFName + ' ' + ISNULL(PersonMInitial + ' ', '') + PersonLName AS [Instructor Name],
		ISNULL((SELECT Num
		FROM (
			SELECT InstructorID AS id, CourseSections.AcademicPeriodID AS ap, COUNT(*) AS Num
			FROM SectionInstructors
				INNER JOIN CourseSections	
					ON SectionInstructors.CourseSectionID = CourseSections.CourseSectionID
				INNER JOIN AcademicPeriods
					ON CourseSections.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
			GROUP BY InstructorID, CourseSections.AcademicPeriodID) AS CoursesPerSemester
		WHERE ap = AcademicPeriods.AcademicPeriodID AND id = SectionInstructors.InstructorID
		), 0) AS [Courses Taught (Semester Only)],
		ISNULL(
			(SELECT COUNT(*)
			FROM SectionInstructors si
				INNER JOIN CourseSections	
					ON si.CourseSectionID = CourseSections.CourseSectionID
				INNER JOIN AcademicPeriods
					ON CourseSections.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
			WHERE AcademicPeriods.AcademicPeriodID >= (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9
				AND si.InstructorID = SectionInstructors.InstructorID
		), 0) AS [Total Courses Taught (Last 3 Years)]
FROM SectionInstructors
	CROSS JOIN (SELECT * 
				FROM AcademicPeriods
				WHERE AcademicPeriodID >= (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9
					AND AcademicPeriodID <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings)) AS AcademicPeriods
	INNER JOIN CourseSections	
		ON SectionInstructors.CourseSectionID = CourseSections.CourseSectionID
	INNER JOIN SeasonKeys	
		ON SeasonKeys.SeasonID = AcademicPeriods.SeasonID
	INNER JOIN Persons	
		ON SectionInstructors.InstructorID = Persons.PersonID
	INNER JOIN Courses c
		ON c.CourseID = CourseSections.CourseID
	INNER JOIN Subjects
		ON Subjects.SubjectID = c.SubjectID
	INNER JOIN Departments
		ON Subjects.DepartmentID = Departments.DepartmentID
WHERE CourseSections.AcademicPeriodID >= (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9
GROUP BY InstructorID, AcademicPeriods.AcademicPeriodID, SeasonName, AcademicYear, Departments.DepartmentID, DepartmentName, PersonFName, PersonMInitial, PersonLname
GO
------------------------------------------------- End View 9a --------------------------------------------------------------------------


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	VIEW 9b - Instructor Teaching Load Report (Students)
	
	View 9b Requirements:
	Requirement: Dr. Canada is responsible for balancing the instructional workload of those 
	teaching courses in the Department of Computer Science and Mathematics.
	For each instructor teaching CSCI, ISAT, or MATH courses, determine the number of 
	students taught by semester. Limit your results to the past 3 academic years. 
	If no classes were taught during a given semester, display the number zero (0) 
	(i.e., do not leave it NULL).
	Note: displaying a grand-total value for each instructor, to supplement the 
	individual semester values, is an easy means to add valuable information to this report.

    Display:
    Can filter using AcademicPeriodID and/or DepartmentID
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
DROP VIEW IF EXISTS v9b_Instructor_Teaching_Load_Students_Report
GO
CREATE VIEW dbo.v9b_Instructor_Teaching_Load_Students_Report
AS
SELECT	AcademicPeriods.AcademicPeriodID,
		SeasonName + ' ' + CAST(AcademicPeriods.AcademicYear AS VARCHAR) AS [Semester],
		Departments.DepartmentID,
		DepartmentName AS [Department Name],
		PersonFName + ' ' + ISNULL(PersonMInitial + ' ', '') + PersonLName AS [Instructor Name],
		ISNULL((SELECT Num
		FROM (
			SELECT InstructorID AS id, CourseSections.AcademicPeriodID AS ap, SUM(ActualEnrolled) AS Num
			FROM SectionInstructors
				INNER JOIN CourseSections	
					ON SectionInstructors.CourseSectionID = CourseSections.CourseSectionID
				INNER JOIN AcademicPeriods
					ON CourseSections.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
			GROUP BY InstructorID, CourseSections.AcademicPeriodID) AS CoursesPerSemester
		WHERE ap = AcademicPeriods.AcademicPeriodID AND id = SectionInstructors.InstructorID
		), 0) AS [Students Taught (Semester Only)],
		ISNULL(
			(SELECT SUM(ActualEnrolled)
			FROM SectionInstructors si
				INNER JOIN CourseSections	
					ON si.CourseSectionID = CourseSections.CourseSectionID
				INNER JOIN AcademicPeriods
					ON CourseSections.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
			WHERE AcademicPeriods.AcademicPeriodID >= (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9
				AND si.InstructorID = SectionInstructors.InstructorID
		), 0) AS [Total Students Taught (Last 3 Years)]
FROM SectionInstructors
	CROSS JOIN (SELECT * 
				FROM AcademicPeriods
				WHERE AcademicPeriodID >= (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9
					AND AcademicPeriodID <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings)) AS AcademicPeriods
	INNER JOIN CourseSections	
		ON SectionInstructors.CourseSectionID = CourseSections.CourseSectionID
	INNER JOIN SeasonKeys	
		ON SeasonKeys.SeasonID = AcademicPeriods.SeasonID
	INNER JOIN Persons	
		ON SectionInstructors.InstructorID = Persons.PersonID
	INNER JOIN Courses c
		ON c.CourseID = CourseSections.CourseID
	INNER JOIN Subjects
		ON Subjects.SubjectID = c.SubjectID
	INNER JOIN Departments
		ON Subjects.DepartmentID = Departments.DepartmentID
WHERE CourseSections.AcademicPeriodID >= (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9
GROUP BY InstructorID, AcademicPeriods.AcademicPeriodID, SeasonName, AcademicYear, Departments.DepartmentID, DepartmentName, PersonFName, PersonMInitial, PersonLname
GO
------------------------------------------------- End View 9b --------------------------------------------------------------------------


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	VIEW 10 - Name Change Report
	
	View 10 Requirements:
	Requirement: Members of the USCB community often find themselves in situations where 
	they opt to change their name. For example: it is extremely common for a name change to 
	occur when someone gets married or divorced.
	Identify all members of the USCB community who have changed their name in the past 3 academic 
	years. For each, display their current name, their prior name, approximately when the 
	change occurred, and whether they are a student, professor or both.

    Display:
    No filtering suggested
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
DROP VIEW IF EXISTS v10_Name_Change_Report
GO
CREATE VIEW dbo.v10_Name_Change_Report
AS
SELECT	PersonFName + ' ' + ISNULL(PersonMInitial + ' ', '') + PersonLName AS [Current Name],
		HistoricFName + ' ' + ISNULL(HistoricMInitial + ' ', '') + HistoricLName AS [Historic Name],
		SeasonName + ' ' + CAST(AcademicPeriods.AcademicYear AS VARCHAR) AS [Semester Changed],
		(SELECT 
			CASE	
				WHEN Persons.PersonID IN (SELECT PersonID FROM Students) 
						AND Persons.PersonID IN (SELECT InstructorID FROM SectionInstructors)
				THEN 'Both'
				WHEN Persons.PersonID IN (SELECT PersonID FROM Students)
				THEN 'Student'
				ELSE 'Professor'
			END) AS [Professor/Student]
FROM Persons
	INNER JOIN HistoricalNames
		ON Persons.PersonID = HistoricalNames.PersonID
	INNER JOIN AcademicPeriods
		ON HistoricalNames.LastUsedAcademicPeriodID = AcademicPeriods.AcademicPeriodID
	INNER JOIN SeasonKeys 
		ON SeasonKeys.SeasonID = AcademicPeriods.SeasonID
WHERE LastUsedAcademicPeriodID >= (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9			
GO
------------------------------------------------- End View 10 --------------------------------------------------------------------------


