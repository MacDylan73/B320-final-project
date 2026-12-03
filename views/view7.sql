/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	view7.sql
	Purpose:	    Create view 7
	Created On:	    12/2/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	View 7 Requirements:
	The Department of Computer Science often needs to assess the quality of instruction as well as the resources allocated to assist students in classes. 
	To do this, we must know in which classes students require assistance.
	Determine in which classes students historically received lower grades. 
	For each, display the average point value of the grades earned in the course (i.e., the average GPA of the class). 
	Limit the results to the bottom 5 classes offered by the Department of Computer Science. 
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
    DepartmentName,
    Course,
    CAST(RankedCourses.[Average GPA] AS DECIMAL(5,2)) AS [Average GPA]
FROM RankedCourses
INNER JOIN Departments
ON Departments.DepartmentID = RankedCourses.DepartmentID
WHERE CourseRank <= 5

GO
