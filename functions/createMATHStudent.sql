/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	createMATHStudent.sql
	Purpose:	    Automatically create and populate a MATH mock student
	Created On:	    11/30/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
    Note:           Missing required courses is an extreme problem due to Major being discontinued or thin for 
                    several years prior to this.  
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


DROP PROCEDURE IF EXISTS CreateMathStudent
GO

CREATE PROCEDURE CreateMathStudent 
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

    -- MATH (MajorID 3)
    INSERT INTO tempDegreePlanTemplate
        (MajorID, SemesterNumber,
         Req1Type, Req1Value, Req2Type, Req2Value, Req3Type, Req3Value,
         Req4Type, Req4Value, Req5Type, Req5Value)
    VALUES
        -- First Year - Fall:    ENGL B101, MATH B115, CSCI B104, History, Foreign Language I
        (3, 1, 'COURSE', 13,   'COURSE', 102,  'COURSE', 52,  'POOL', 9,       'COURSE', @Lang1),
        -- First Year - Spring:  ENGL B102, MATH B141, MATH B174, Foreign Language II, Fine Arts
        (3, 2, 'COURSE', 37,   'COURSE', 123,  'COURSE', 142, 'COURSE', @Lang2, 'POOL', 4),
        -- Second Year - Fall:   MATH B142, PHYS B211, PHYS B211L, MATH B230, Speech
        (3, 3, 'COURSE', 124,  'COURSE', 220,  'COURSE', 222, 'COURSE', 269,    'POOL', 19),
        -- Second Year - Spring: MATH B240, MATH B242, MATH B300, Social/Behavioral Sciences, Liberal Arts
        (3, 4, 'COURSE', 280,  'COURSE', 283,  'COURSE', 357, 'POOL', 17,       'POOL', 11),
        -- Third Year - Fall:    STAT B340, MATH B331, MATH B401, Liberal Arts, Free Elective
        (3, 5, 'COURSE', 571,  'COURSE', 548,  'COURSE', 783, 'POOL', 11,       'POOL', 7),
        -- Third Year - Spring:  MATH B410, MATH B450, Upper-Level MATH, Natural Science, Free Elective
        (3, 6, 'COURSE', 834,  'COURSE', 992,  'POOL', 20,    'POOL', 12,       'POOL', 7),
        -- Fourth Year - Fall:   MATH B411, Upper-Level MATH, Free Elective x3
        (3, 7, 'COURSE', 843,  'POOL', 20,     'POOL', 7,     'POOL', 7,        'POOL', 7),
        -- Fourth Year - Spring: MATH B480, Upper-Level MATH, Free Elective x3
        (3, 8, 'COURSE', 1076, 'POOL', 20,     'POOL', 7,     'POOL', 7,        'POOL', 7);
    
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
