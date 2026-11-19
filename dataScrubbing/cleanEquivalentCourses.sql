SELECT Equivalent_Courses 
FROM RAWcourseCatalog;

WITH j1 AS (
SELECT DISTINCT Courses.*, Equivalent_Courses
FROM Courses	
	INNER JOIN Subjects 
		ON Courses.SubjectID = Subjects.SubjectID
	INNER JOIN RAWcourseCatalog 
		ON Subjects.SubjectAbrev = RAWcourseCatalog.Subject
		AND RAWcourseCatalog.Course_Number = Courses.CourseNumber), j2 AS (
SELECT CourseID, Equivalent_Courses
FROM j1
WHERE Equivalent_Courses IS NOT NULL), j3 AS (
SELECT CourseID, ltrim(rtrim(value)) AS EquivCourses
FROM j2
CROSS APPLY STRING_SPLIT(j2.Equivalent_Courses, ';'))
INSERT INTO EquivalentCourses (CourseID, EquivalentCourse)
SELECT * 
FROM j3

SELECT * FROM EquivalentCourses





-- https://stackoverflow.com/questions/11018076/splitting-delimited-values-in-a-sql-column-into-multiple-rows