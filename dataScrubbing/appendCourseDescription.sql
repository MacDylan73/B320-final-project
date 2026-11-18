



WITH SplitDescription AS (
SELECT DISTINCT 
Course_Description,
	LEFT(Course_Description, PATINDEX('%[)}]%', Course_Description)) as Prereq,
	RIGHT(Course_Description, LEN(Course_Description) - PATINDEX('%[)}]%', Course_Description)) AS SecondPart
FROM RAWcourseOfferings
INNER JOIN RAWcourseCatalog
ON RAWcourseOfferings.Course = RAWcourseCatalog.Course_Number
)
SELECT Course_Description,
	CONCAT(Prereq, LEFT(SecondPart, PATINDEX('%[)}]%', SecondPart))) AS NewPreReq,
	Right(SecondPart, LEN(SecondPart) - PATINDEX('%[)}]%', SecondPart)) as CourseDescription
FROM SplitDescription

