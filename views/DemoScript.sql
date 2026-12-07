-- Random first name
DECLARE @RandomFName VARCHAR(100)
SELECT TOP 1 @RandomFName = PersonFName FROM tempStudentNames ORDER BY NEWID();
-- Random middle initial
DECLARE @RandomMInit VARCHAR(5)
SELECT TOP 1 @RandomMInit = PersonMInitial FROM tempStudentNames ORDER BY NEWID();
-- Random last name
DECLARE @RandomLName VARCHAR(100)
SELECT TOP 1 @RandomLName = PersonLName FROM tempStudentNames ORDER BY NEWID();

-- createStudent procedure usage
EXEC createStudent
    @FName                  = @RandomFName,
	@MInit					= @RandomMInit,
	@LName					= @RandomLName,
	@StartAcademicPeriod	= 31,			-- This is Fall 2024
	@MajorID				= 2				-- This is ISAT Major

-- See the student and their classes
SELECT TOP 1 * FROM Students ORDER BY PersonID DESC		-- See the most recent generated student

SELECT * FROM EnrolledStudents WHERE StudentID = 1152	-- See new student classes (check ID above)

-- Example 
UPDATE Persons
SET PersonLName = 'Example'
WHERE PersonID = 1152

-- Show Old/New Name
SELECT * FROM HistoricalNames 
	INNER JOIN Persons
		ON Persons.PersonID = HistoricalNames.PersonID