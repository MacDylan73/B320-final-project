/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	view9a.sql
	Purpose:	    Create view 9a
	Created On:	    12/2/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	View 3 Requirements:
	Requirement: Dr. Canada is responsible for balancing the instructional workload of those 
	teaching courses in the Department of Computer Science and Mathematics.
	For each instructor teaching CSCI, ISAT, or MATH courses, determine the number of 
	courses taught by semester. Limit your results to the past 3 academic years. If no 
	classes were taught during a given semester, display the number zero (0) (i.e., do not leave it NULL).
	Note: displaying a grand-total value for each instructor, to supplement the 
	individual semester values, is an easy means to add valuable information to this report. 
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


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
		), 0) AS [Courses Taught]
FROM SectionInstructors
	CROSS JOIN (SELECT * 
				FROM AcademicPeriods
				WHERE AcademicPeriodID > (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9) AS AcademicPeriods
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
ORDER BY AcademicPeriodID, [Instructor Name]