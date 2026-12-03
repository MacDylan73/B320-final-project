/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	view5.sql
	Purpose:	    Create view 5
	Created On:	    12/2/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	View 5 Requirements:
	To better assist their students, academic departments (such as Computer Science and Mathematics) need to know which of their students have and/or are repeating courses. 
    At the beginning of each semester, Dr. Canada needs a list of students that have and/or are currently repeating courses. The course, the semesters in which it was taken, 
    as well as the two respective grades are important, and need to be included. You should think of these as the initial attempt and the final attempt at the course. 
    If the student is currently re-taking the course, instead of a grade for the final attempt display 'in progress'.
    
    Note: to test this view, you will likely need to mock-up additional student data.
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


