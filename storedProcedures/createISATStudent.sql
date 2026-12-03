/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	createISATStudent.sql
	Purpose:	    Automatically create and populate a ISAT mock student
	Created On:	    11/30/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


DROP PROCEDURE IF EXISTS CreateISATStudent
GO

CREATE PROCEDURE CreateISATStudent 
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

    -- ISAT (MajorID 2)
    INSERT INTO tempDegreePlanTemplate
        (MajorID, SemesterNumber,
         Req1Type, Req1Value, Req2Type, Req2Value, Req3Type, Req3Value,
         Req4Type, Req4Value, Req5Type, Req5Value)
    VALUES
        -- First Year - Fall:   ISAT B102, MATH B115, ENGL B101, History+reach or global, Foreign Language I
        (2, 1, 'COURSE', 41,   'COURSE', 102,  'COURSE', 13,  'POOL', 21,   'COURSE', @Lang1),
        -- First Year - Spring: ISAT B104, MATH B141, ISAT B150, ENGL B102, Foreign Language II
        (2, 2, 'COURSE', 53,   'COURSE', 123,  'COURSE', 135, 'COURSE', 37, 'COURSE', @Lang2),
        -- Second Year - Fall:  ISAT B145, ISAT B201, ISAT B211, Natural Science Lab, Fine Arts
        (2, 3, 'COURSE', 127,  'COURSE', 167,  'COURSE', 218, 'POOL', 13,  'POOL', 4),
        -- Second Year - Spring: ISAT B146, ISAT B207, ISAT B212, STAT B240, Natural Science
        (2, 4, 'COURSE', 130,  'COURSE', 197,  'COURSE', 225, 'COURSE', 281, 'POOL', 12),
        -- Third Year - Fall:   ISAT B320, MGMT B371, ISAT B350, Speech, ISAT/CSCI/Free Elective
        (2, 5, 'COURSE', 488,  'COURSE', 668,  'COURSE', 597, 'POOL', 19,  'POOL', 10),
        -- Third Year - Spring: ISAT B321, ISAT B416, ENGL B262 (also counts as Liberal Arts),
        --                      Social/Behavioral Sciences, ISAT/CSCI/Free Elective
        (2, 6, 'COURSE', 500,  'COURSE', 858,  'COURSE', 308, 'POOL', 17,  'POOL', 10),
        -- Fourth Year - Fall:  ISAT B401, ISAT B437, Liberal Arts, ISAT/CSCI/Free Elective
        (2, 7, 'COURSE', 782,  'COURSE', 950,  'POOL', 11,    'POOL', 21,  NULL, NULL),
        -- Fourth Year - Spring: ISAT B470, ISAT B499, Liberal Arts, ISAT/CSCI/Free Elective x2
        (2, 8, 'COURSE', 1048, 'COURSE', 1132, 'POOL', 11,    'POOL', 10,  'POOL', 10);
    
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
