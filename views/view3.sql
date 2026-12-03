/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	view3.sql
	Purpose:	    Create view 3
	Created On:	    12/2/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	View 3 Requirements:
	Each semester, Dr. Canada must report the number of current Computer Science students by "GPA range". 
	That is, the number of students with their overall GPA in the A range, the number with a GPA in the B+ range, the number with a GPA in the B range, etc. 
	This information should be broken out by student classification and major (i.e., 1st year CSCI, 2nd year CSCI, 3rd year CSCI, 4th year CSCI, 1st year ISAT, etc.).
	Be sure to limit the results to current students (i.e., do NOT include alumni). 
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */

-------------------------------------------------------- FUNCTION --------------------------------------------------------------------------------------------------------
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
-------------------------------------------------------- END FUNCTION --------------------------------------------------------------------------------------------------------
DROP VIEW IF EXISTS v3_Student_GPA_Report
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

