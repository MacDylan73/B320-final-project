-- Delete student majors
DELETE FROM PersonMajors
WHERE PersonID >= 641;

-- Delete student records
DELETE FROM Students
WHERE PersonID >= 641;

DELETE FROM SemestersOnProbation
WHERE PersonID BETWEEN 641 AND 880;

DELETE FROM HistoricalNames
WHERE PersonID BETWEEN 641 AND 880;

DELETE FROM EnrolledStudents
WHERE StudentID BETWEEN 641 AND 880;

-- Delete people
DELETE FROM Persons
WHERE PersonID >= 641;


-- Original 640 people remain
DBCC CHECKIDENT ('dbo.Persons', RESEED, 640);
-- All old PersonMajors records were deleted
DBCC CHECKIDENT ('dbo.PersonMajors', RESEED, 0);
-- All probation records were deleted
DBCC CHECKIDENT ('dbo.SemestersOnProbation', RESEED, 0);
-- HistoricalNames still has IDs 1 and 2
DBCC CHECKIDENT ('dbo.HistoricalNames', RESEED, 2);
-- Enrolledstudents
DBCC CHECKIDENT ('dbo.EnrolledStudents', RESEED, 0);


DECLARE @Counter INT = 1;

DECLARE @FName VARCHAR(100);
DECLARE @MInit VARCHAR(5);
DECLARE @LName VARCHAR(100);

DECLARE @MajorID INT;
DECLARE @StartAcademicPeriod INT;

WHILE @Counter <= 240
BEGIN
    -- Random first name
    SELECT TOP 1
        @FName = PersonFName
    FROM tempStudentNames
    ORDER BY NEWID();

    -- Random middle initial
    SELECT TOP 1
        @MInit = CASE
            WHEN PersonMInitial IS NULL THEN NULL
            ELSE LEFT(PersonMInitial, 1) + '.'
        END
    FROM tempStudentNames
    ORDER BY NEWID();

    -- Random last name
    SELECT TOP 1
        @LName = PersonLName
    FROM tempStudentNames
    ORDER BY NEWID();

    -- 60 students per major
    SET @MajorID = ((@Counter - 1) / 60) + 1;

    -- 10 students per starting cohort
    SET @StartAcademicPeriod =
        CASE ((@Counter - 1) % 60) / 10
            WHEN 0 THEN 40  -- Fall 2026
            WHEN 1 THEN 37  -- Fall 2025
            WHEN 2 THEN 34  -- Fall 2024
            WHEN 3 THEN 31  -- Fall 2023
            WHEN 4 THEN 28  -- Fall 2022
            WHEN 5 THEN 25  -- Fall 2021
        END;
    -- 6 group of 10 math starting at academic id 4 
    -- math starts earlier so they will all graduate 
    IF @MajorID = 3
        SET @StartAcademicPeriod = 1 + (((@Counter - 1) % 60) / 10) * 3;
 

    -- Generate student
    EXEC createStudent
        @FName = @FName,
        @MInit = @MInit,
        @LName = @LName,
        @StartAcademicPeriod = @StartAcademicPeriod,
        @MajorID = @MajorID;

    SET @Counter = @Counter + 1;
END;

SELECT * FROM Students ORDER BY StartAcademicPeriodID
SELECT * FROM PersonMajors
------------------------------------------------------------------------- PROFESSORES -------------------------------------------
INSERT INTO EnrolledStudents
    (StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
SELECT
    v.StudentID,
    cs.CourseSectionID,
    v.StudentGradeID,
    c.MinCredits,
    0
FROM (VALUES
    (56, 2660, 3),   -- ISAT B104
    (56, 4653, 3),   -- ISAT B145
    (56, 9501, 3),   -- ISAT B320
    (617, 1518, 3),  -- SPAN B101
    (617, 2415, 20)  -- SPAN B102 (current semester)
) v(StudentID, CourseSectionID, StudentGradeID)
inner JOIN CourseSections cs
    ON v.CourseSectionID = cs.CourseSectionID
inner JOIN Courses c
    ON cs.CourseID = c.CourseID
WHERE NOT EXISTS (
    SELECT 1
    FROM EnrolledStudents es
    WHERE es.StudentID = v.StudentID
      AND es.CourseSectionID = v.CourseSectionID
);

SELECT * FROM ENROLLEDSTUDENTS WHERE STUDENTID IN (56, 617)
------------------------------------------------------------------------------------- TRANSFER STUDENTS ---------------------------------------------------------------------------------
--651
DECLARE @TransferReasonID INT = 2;
-- delete any enrollments after the transfer term
DELETE es
FROM EnrolledStudents es
INNER JOIN CourseSections cs
    ON es.CourseSectionID = cs.CourseSectionID
WHERE es.StudentID = 651
  AND cs.AcademicPeriodID > 38;

-- update Students
UPDATE Students
SET EndAcademicPeriodID = 38,
    EndReasonID = @TransferReasonID
WHERE PersonID = 651;

-- update PersonMajors
UPDATE PersonMajors
SET EndAcademicPeriodID = 38
WHERE PersonID = 651;


--721
DELETE es
FROM EnrolledStudents es
INNER JOIN CourseSections cs
    ON es.CourseSectionID = cs.CourseSectionID
WHERE es.StudentID = 721
  AND cs.AcademicPeriodID > 35;

UPDATE Students
SET EndAcademicPeriodID = 35,
    EndReasonID = @TransferReasonID
WHERE PersonID = 721;

UPDATE PersonMajors
SET EndAcademicPeriodID = 35
WHERE PersonID = 721;

-- 791
DELETE es
FROM EnrolledStudents es
INNER JOIN CourseSections cs
    ON es.CourseSectionID = cs.CourseSectionID
WHERE es.StudentID = 791
  AND cs.AcademicPeriodID > 11;

UPDATE Students
SET EndAcademicPeriodID = 11,
    EndReasonID = @TransferReasonID
WHERE PersonID = 791;

UPDATE PersonMajors
SET EndAcademicPeriodID = 11
WHERE PersonID = 791;


-- 861
DELETE es
FROM EnrolledStudents es
INNER JOIN CourseSections cs
    ON es.CourseSectionID = cs.CourseSectionID
WHERE es.StudentID = 861
  AND cs.AcademicPeriodID > 29;

UPDATE Students
SET EndAcademicPeriodID = 29,
    EndReasonID = @TransferReasonID
WHERE PersonID = 861;

UPDATE PersonMajors
SET EndAcademicPeriodID = 29
WHERE PersonID = 861;



-- 752
DELETE es
FROM EnrolledStudents es
INNER JOIN CourseSections cs
    ON es.CourseSectionID = cs.CourseSectionID
WHERE es.StudentID = 752
  AND cs.AcademicPeriodID > 26;

UPDATE Students
SET EndAcademicPeriodID = 26,
    EndReasonID = @TransferReasonID
WHERE PersonID = 752;

UPDATE PersonMajors
SET EndAcademicPeriodID = 26
WHERE PersonID = 752;

SELECT * FROM Students WHERE PersonID IN (752, 651, 721, 791, 861)
---------------------------------------------------------------- AXL NAME CHANGE PERSON
SELECT * FROM PERsonMajors WHERE PersonID = 750
UPDATE Persons
SET PersonFName = 'Axl', PersonLName = 'Heimdallson'
WHERE PersonID = 750
SELECT * FROM Persons
SELECT * FROM HistoricalNames

-------------------------------------------------------------------------------------- PROBATION STUDENTS ----------------------------------------------------------------------------


-- 652 : 37, 38 1st sem
-- 722 : 34, 35 1st sem
-- 792 : 10, 11 1st sem 
-- 862 : 28, 29 1st sem
-- 753 : 25, 26 1st sem

-- 731 : 37, 38 5th sem
-- 742 : 34, 35 5th sem
-- 754 : 31, 32 5th sem
-- 767 : 7, 8   5th sem

SELECT *
FROM PersonMajors
WHERE PersonID IN ('652', '722', '792', '862', '753', '731', '742', '754')

select *
from grades

DECLARE @PersonID INT = 767;
DECLARE @ProblemPeriod INT = 7;
DECLARE @RecoveryPeriod INT = 8;

-- Problem semester: all D grades
UPDATE es
SET StudentGradeID = 7
FROM EnrolledStudents es
JOIN CourseSections cs
    ON es.CourseSectionID = cs.CourseSectionID
WHERE es.StudentID = @PersonID
    AND cs.AcademicPeriodID = @ProblemPeriod;

-- Recovery semester: all B+ grades
UPDATE es
SET StudentGradeID = 2
FROM EnrolledStudents es
JOIN CourseSections cs
    ON es.CourseSectionID = cs.CourseSectionID
WHERE es.StudentID = @PersonID
    AND cs.AcademicPeriodID = @RecoveryPeriod;

-- Record probation during recovery semester
INSERT INTO SemestersOnProbation
    (PersonID, AcademicPeriodID)
VALUES
    (@PersonID, @RecoveryPeriod);

SELECT * FROM SemestersOnProbation



SELECT
    p.PersonID,
    p.PersonFName,
    p.PersonLName,
    m.MajorName,
    s.StartAcademicPeriodID
FROM Students s
INNER JOIN Persons p ON s.PersonID = p.PersonID
INNER JOIN PersonMajors pm ON s.PersonID = pm.PersonID
INNER JOIN Majors m ON pm.MajorID = m.MajorID
WHERE s.PersonID IN (652, 722, 792, 862, 753, 731, 742, 754)
ORDER BY p.PersonID;

SELECT * FROM SemestersOnProbation



-- To check the cumulative GPA of these students specifically, we should turn this into a procedure.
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
    WHERE es.StudentID IN (
        731, 742, 754, 767
    )
    AND g.QualityPoints IS NOT NULL
    GROUP BY es.StudentID, cs.AcademicPeriodID
)
SELECT
    StudentID,
    AcademicPeriodID,
    CAST(TotalPoints / NULLIF(TotalCredits, 0)
        AS DECIMAL(5,2)) AS SemesterGPA,
    CAST(
        SUM(TotalPoints) OVER (
            PARTITION BY StudentID
            ORDER BY AcademicPeriodID
        )
        /
        NULLIF(SUM(TotalCredits) OVER (
            PARTITION BY StudentID
            ORDER BY AcademicPeriodID
        ), 0)
        AS DECIMAL(5,2)
    ) AS CumulativeGPA
FROM SemesterGrades
ORDER BY StudentID, AcademicPeriodID;

-- Courses failed
SELECT StudentID, CourseSections.CourseSectionID, CourseID, AcademicPeriodID, StudentGradeID
FROM EnrolledStudents
    INNER JOIN CourseSections
        ON EnrolledStudents.CourseSectionID = CourseSections.CourseSectionID
WHERE StudentGradeID = 7

SELECT * FROM Students WHERE StartAcademicPeriodID = 1

-- See the student schedule for a semester 
SELECT StudentID, CourseSections.CourseSectionID, CourseID, AcademicPeriodID, SubAcademicPeriodID, DayID, MeetingStartTime, MeetingEndTime, MeetingTypeID
FROM EnrolledStudents
    INNER JOIN CourseSections
        ON EnrolledStudents.CourseSectionID = CourseSections.CourseSectionID
    INNER JOIN CourseSectionMeetings
        ON CourseSections.CourseSectionID = CourseSectionMeetings.CourseSectionID
WHERE AcademicPeriodiD = 37 AND StudentID = 748
ORDER BY DayID, MeetingStartTime

-- See avaiable sections after the failure
select CourseSections.*, MeetingStartTime, MeetingEndTime, DayID, MeetingTypeID from CourseSections INNER JOIN CourseSectionMeetings ON CourseSections.CourseSectionID = CourseSectionMeetings.CourseSectionID WHERE CourseID = 15 AND AcademicPeriodID > 37 order by AcademicPeriodID, DayID

SELECT * FROM Students WHERE PersonID = 767






















-- PROBLEM, A student may be in Good Standing with a cumulative average of 2.0 or higher, on Academic Probation with a cumulative average below a 2.0. 
-- There are some students with a cumulative gpa of higher than 2.0 here, so they never went on probation, there are also students here who are still on probation after recovering.
-- I will fix it here

UPDATE es
SET StudentGradeID = 2 -- B+
FROM EnrolledStudents es
JOIN CourseSections cs
    ON es.CourseSectionID = cs.CourseSectionID
WHERE
    (es.StudentID = 792 AND cs.AcademicPeriodID = 32)
    OR
    (es.StudentID = 862 AND cs.AcademicPeriodID = 29);

-- These students recovered now. Now I need to fix the ones who have above probation in their problem semester. I will have to change the grade manually to c in each semester before the problem, then bump em up.
-- Change first four semesters to C
UPDATE es
SET StudentGradeID = 5
FROM EnrolledStudents es
JOIN CourseSections cs
    ON es.CourseSectionID = cs.CourseSectionID
WHERE
    (es.StudentID = 731 AND cs.AcademicPeriodID IN (31,32,34,35))
    OR
    (es.StudentID = 742 AND cs.AcademicPeriodID IN (28,29,31,32))
    OR
    (es.StudentID = 754 AND cs.AcademicPeriodID IN (25,26,28,29))
    OR
    (es.StudentID = 767 AND cs.AcademicPeriodID IN (1,2,4,5));

-- Change recovery semester to B+
UPDATE es
SET StudentGradeID = 1
FROM EnrolledStudents es
JOIN CourseSections cs
    ON es.CourseSectionID = cs.CourseSectionID
WHERE
    (es.StudentID = 767 AND cs.AcademicPeriodID = 8)
    OR
    (es.StudentID = 742 AND cs.AcademicPeriodID = 35)
    OR
    (es.StudentID = 754 AND cs.AcademicPeriodID = 32);


SELECT *
FROM SemestersOnProbation
WHERE PersonID IN (652, 722, 753, 792, 862, 731, 742, 754)
ORDER BY PersonID;

-------------------------------------------------------------------- PROBATION DONE --------------------------------------------------------------------------------
-------------------------------------------------------------------- GPA CALCULATION ----------------------------------------------------------------------------------------
WITH SemesterGPA AS (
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
    CAST(TotalPoints / NULLIF(TotalCredits, 0) AS DECIMAL(4,2)) AS SemesterGPA,
    CAST(
        SUM(TotalPoints) OVER (
            PARTITION BY StudentID
            ORDER BY AcademicPeriodID
        ) /
        NULLIF(SUM(TotalCredits) OVER (
            PARTITION BY StudentID
            ORDER BY AcademicPeriodID
        ), 0)
        AS DECIMAL(4,2)
    ) AS CumulativeGPA
FROM SemesterGPA
WHERE StudentID IN (652, 722, 792, 862, 753)
ORDER BY StudentID, AcademicPeriodID;
-------------------------------------------------------------------- GPA CALCULATION DONE ----------------------------------------------------------------------------------------


SELECT
    es.StudentID,
    c.CourseID,
    sub.SubjectAbrev,
    c.CourseNumber,
    cs.AcademicPeriodID,
    cs.CourseSectionID
FROM EnrolledStudents es
JOIN CourseSections oldcs
    ON es.CourseSectionID = oldcs.CourseSectionID
JOIN Courses c
    ON oldcs.CourseID = c.CourseID
JOIN Subjects sub
    ON c.SubjectID = sub.SubjectID
JOIN CourseSections cs
    ON c.CourseID = cs.CourseID
WHERE es.StudentGradeID = 7
    AND es.StudentID IN (753, 754, 742)
    AND cs.AcademicPeriodID > oldcs.AcademicPeriodID
    AND cs.AcademicPeriodID <= CASE
        WHEN es.StudentID IN (753, 754) THEN 35
        WHEN es.StudentID = 742 THEN 38
    END
ORDER BY
    es.StudentID,
    c.CourseID,
    cs.AcademicPeriodID;




