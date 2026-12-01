/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	createCOMPSCIStudent.sql
	Purpose:	    Automatically create and populate a COMPSCI mock student
	Created On:	    12/1/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


DROP PROCEDURE IF EXISTS CreateCOMPSCIStudent
GO

CREATE PROCEDURE CreateCOMPSCIStudent 
    @PersonFName VARCHAR(100),
    @PersonMInitial VARCHAR(5) = NULL,
    @PersonLName VARCHAR(100),
	@AcademicPeriodCounter INT ,
    @MajorID INT
AS BEGIN
    DROP TABLE IF EXISTS tempDegreePlanTemplate;

	CREATE TABLE tempDegreePlanTemplate (
        MajorID        INT NOT NULL,
        SemesterNumber INT NOT NULL,
        Req1Type VARCHAR(6) NULL, Req1Value INT NULL, Req1Section INT NULL,
        Req2Type VARCHAR(6) NULL, Req2Value INT NULL, Req2Section INT NULL,
        Req3Type VARCHAR(6) NULL, Req3Value INT NULL, Req3Section INT NULL,
        Req4Type VARCHAR(6) NULL, Req4Value INT NULL, Req4Section INT NULL,
        Req5Type VARCHAR(6) NULL, Req5Value INT NULL, Req5Section INT NULL,
        PRIMARY KEY (MajorID, SemesterNumber)
    );

    -- Decide foreign language
    -- 0 = French, 1 = German, 2 = Spanish
    DECLARE @Lang INT = ABS(CHECKSUM(NEWID())) % 3
    DECLARE @Lang1 INT = CASE @Lang 
        WHEN 0 THEN 15 
        WHEN 1 THEN 16 
        ELSE 28 END  -- FREN / GERM / SPAN B101
    DECLARE @Lang2 INT = CASE @Lang 
        WHEN 0 THEN 38 
        WHEN 1 THEN 39 
        ELSE 47 END  -- FREN / GERM / SPAN B102

    -- COMPSCI (MajorID 1)
    INSERT INTO tempDegreePlanTemplate
        (MajorID, SemesterNumber,
         Req1Type, Req1Value, Req2Type, Req2Value, Req3Type, Req3Value,
         Req4Type, Req4Value, Req5Type, Req5Value)
    VALUES
        -- First Year - Fall:   CSCI B104, MATH B115, ENGL B101, History, Foreign Language I
        (1, 1, 'COURSE', 52,   'COURSE', 102,  'COURSE', 13,  'POOL', 9,     'COURSE', @Lang1),
        -- First Year - Spring: CSCI B150, MATH B141, ENGL B102, Foreign Language II, Fine Arts
        (1, 2, 'COURSE', 134,  'COURSE', 123,  'COURSE', 37,  'COURSE', @Lang2,     'POOL', 4),
        -- Second Year - Fall:  CSCI B145, MATH B142, CSCI B102, Speech
        (1, 3, 'COURSE', 126,  'COURSE', 124,  'COURSE', 36,  'POOL', 19,    NULL, NULL),
        -- Second Year - Spring: CSCI B146, MATH B240, CSCI B240, CSCI B280
        (1, 4, 'COURSE', 129,  'COURSE', 280,  'COURSE', 277, 'COURSE', 321, NULL, NULL),
        -- Third Year - Fall:   CSCI B350, CSCI B320, STAT B340, Natural Science Lab, Social/Behavioral Sciences
        (1, 5, 'COURSE', 595,  'COURSE', 481,  'COURSE', 571, 'POOL', 13,    'POOL', 17),
        -- Third Year - Spring: CSCI B416, CSCI B365, CSCI B422, ENGL B262, Natural Science
        (1, 6, 'COURSE', 857,  'COURSE', 654,  'COURSE', 884, 'COURSE', 308, 'POOL', 12),
        -- Fourth Year - Fall:  CSCI B466, CSCI B450, Advanced Free Elective x2, Liberal Arts
        (1, 7, 'COURSE', 1034, 'COURSE', 986,  'POOL', 1,     'POOL', 1,     'POOL', 11),
        -- Fourth Year - Spring: CSCI B469, CSCI B470, Liberal Arts, Advanced Free Elective, Free Elective
        (1, 8, 'COURSE', 1038, 'COURSE', 1045, 'POOL', 11,    'POOL', 1,     'POOL', 7);
    
    DECLARE @SemesterNumber INT = 1
    DECLARE @Row INT

    DECLARE @StartSemester INT = @AcademicPeriodCounter
    DECLARE @EndSemester INT
    WHILE EXISTS (
    SELECT *
       FROM tempDegreePlanTemplate
       WHERE ((Req1Type IS NOT NULL AND Req1Section IS NULL)
            OR (Req2Type IS NOT NULL AND Req2Section IS NULL)
            OR (Req3Type IS NOT NULL AND Req3Section IS NULL)
            OR (Req4Type IS NOT NULL AND Req4Section IS NULL)
            OR (Req5Type IS NOT NULL AND Req5Section IS NULL))
            AND @AcademicPeriodCounter <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings))
    BEGIN 
        SET @Row = 1
        WHILE @Row <= @SemesterNumber AND @Row <= 8
        BEGIN
            EXEC FindCourse
                @AcademicPeriodID = @AcademicPeriodCounter,
                @SemesterNumber = @Row
            SET @Row = @Row + 1
        END
        SET @SemesterNumber = @SemesterNumber + 1

        SET @EndSemester = @AcademicPeriodCounter
        -- Move to the next academic period
        SET @AcademicPeriodCounter = CASE 
                                        WHEN ((@AcademicPeriodCounter + 1) % 3 = 0)
                                        THEN @AcademicPeriodCounter + 2
                                        ELSE @AcademicPeriodCounter + 1
                                     END
    END
    -- Assume first no graduation
    DECLARE @EndReason INT = NULL
    DECLARE @EndSemesterr INT = NULL

    -- Check if they have graduated or not
    IF NOT EXISTS ( SELECT *
                    FROM tempDegreePlanTemplate
                    WHERE (Req1Type IS NOT NULL AND Req1Section IS NULL)
                        OR (Req2Type IS NOT NULL AND Req2Section IS NULL)
                        OR (Req3Type IS NOT NULL AND Req3Section IS NULL)
                        OR (Req4Type IS NOT NULL AND Req4Section IS NULL)
                        OR (Req5Type IS NOT NULL AND Req5Section IS NULL))
                        AND (@EndSemester < (SELECT CurrentAcademicPeriodID FROM ConfigSettings)) -- this means that the person finished all classes before the fall of 2026, they graduated
    BEGIN
        SET @EndSemesterr = @EndSemester -- because they graduated here
        SET @EndReason = 1 -- id for graduated
    END


    -- Add new person, student, enrolledstudents
    INSERT INTO Persons(PersonFName, PersonMInitial, PersonLName) VALUES (@PersonFName, @PersonMInitial, @PersonLName)
    DECLARE @PersonID INT = SCOPE_IDENTITY() -- this gets the most recent identity value inserted into identity column

    INSERT INTO Students(PersonID, StartAcademicPeriodID, EndAcademicPeriodID, EndReasonID) VALUES (
                @PersonID, @StartSemester, @EndSemesterr, @EndReason)

    INSERT INTO PersonMajors(PersonID, MajorID, StartAcademicPeriodID, EndAcademicPeriodID) VALUES (
                @PersonID, @MajorID, @StartSemester, @EndSemesterr)

    INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
    SELECT
        @PersonID,                         
        s.CourseSectionID,                  
        ((ABS(CHECKSUM(NEWID()))) % 5 + 1),     -- random grade c or above
        c.MinCredits,                       
        0                                   
    FROM (
            SELECT Req1Section AS CourseSectionID FROM tempDegreePlanTemplate   
        UNION
            SELECT Req2Section AS CourseSectionID FROM tempDegreePlanTemplate        
        UNION
            SELECT Req3Section AS CourseSectionID FROM tempDegreePlanTemplate                      
        UNION
            SELECT Req4Section AS CourseSectionID FROM tempDegreePlanTemplate                      
        UNION
            SELECT Req5Section AS CourseSectionID FROM tempDegreePlanTemplate                      
    ) AS s              
    INNER JOIN CourseSections cs 
        ON cs.CourseSectionID = s.CourseSectionID
    INNER JOIN Courses c 
        ON c.CourseID = cs.CourseID
    -- Done inserting     
               
END

-- To use:
/*
EXEC CreateISATStudent
    @PersonFName = 'Dylan',
    @PersonLName = 'Folscroft',
    @MajorID = 2,
    @AcademicPeriodCounter = 33
    */
