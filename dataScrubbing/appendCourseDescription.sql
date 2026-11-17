SELECT DISTINCT 
Course_Description, Course_text_narrative, Corequisite_Text,
	CONCAT(
		Course_Description,
		'	',
		Course_Text_Narrative,
		', Corequisite: 	',
		Corequisite_Text
		) AS CourseDescription
FROM RAWcourseOfferings
INNER JOIN RAWcourseCatalog
ON RAWcourseOfferings.Course = RAWcourseCatalog.Course_Number
WHERE Course_Text_Narrative IS NOT NULL AND Course_Description IS NOT NULL
AND Corequisite_Text IS NOT NULL