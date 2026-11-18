



WITH SplitDescription AS (
SELECT DISTINCT 
Course_Description,
	LEFT(Course_Description, CHARINDEX(')', Course_Description)) as Prereq,
	RIGHT(Course_Description, LEN(Course_Description) - CHARINDEX(')', Course_Description)) AS SecondPart
FROM RAWcourseOfferings
INNER JOIN RAWcourseCatalog
ON RAWcourseOfferings.Course = RAWcourseCatalog.Course_Number
)
SELECT Course_Description, Prereq,
	LEFT(SecondPart, CHARINDEX(')', SecondPart)) AS PreReqAppend,
	Right(SecondPart, LEN(SecondPart) - CHARINDEX(')', SecondPart)) as CourseDescription
FROM SplitDescription

