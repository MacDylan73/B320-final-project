SELECT * FROM AcademicPeriods

EXEC createStudent
	@FName = 'JJJJJJJJJJJ',
	@MInit = 'f',
	@LName = 'KJJJJJJJJJJ',
	@StartAcademicPeriod = 28,
	@MajorID = 2

SELECT * FROM tempDegreePlanTemplate
SE
SELECT * FROM EnrolledStudents
	INNER JOIN CourseSections ON CourseSections.CourseSectionID = EnrolledStudents.CourseSectionID
	INNER JOIN CourseSectionMeetings ON CourseSectionMeetings.CourseSectionID = CourseSections.coursesectionID
	WHERE StudentID = 882
	ORDER BY AcademicPeriodID, DayID, MeetingStartTime

