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

    -- 80 students per major, excluding Mathematics
    SET @MajorID = CASE (@Counter - 1) / 80
            WHEN 0 THEN 1  -- Computer Science
            WHEN 1 THEN 2  -- Information Science & Technology
            WHEN 2 THEN 4  -- Psychology
        END;

    -- 10 students per starting cohort
    SET @StartAcademicPeriod = 40 - (((@Counter - 1) % 80) / 10) * 3;

    -- Generate student
    EXEC createStudent
        @FName = @FName,
        @MInit = @MInit,
        @LName = @LName,
        @StartAcademicPeriod = @StartAcademicPeriod,
        @MajorID = @MajorID;

    SET @Counter = @Counter + 1;
END;
