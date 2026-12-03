/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	view4.sql
	Purpose:	    Create view 4
	Created On:	    12/2/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	View 4 Requirements:
	To better assist their students, academic departments (such as Computer Science and Mathematics) need to know which of their students are struggling. 
    Each semester, Dr. Canada must identify the students who went on academic probation that semester (i.e., their GPA fell below 2.0 at the end of the prior semester). 
    For each student, include: their name, major, classification, semester GPA, and overall GPA.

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
    ) AS StudentName,
    MajorName,
    GPA.PreviousSemesterGPA AS SemesterGPA,
    GPA.PreviousCumulativeGPA AS OverallGPA,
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

select *
from v4_Student_Academic_Probation_Report