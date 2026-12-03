/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	createISATStudent.sql
	Purpose:	    Automatically create and populate a ISAT mock student
	Created On:	    11/30/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


DROP PROCEDURE IF EXISTS CreatePSYCHStudent
GO

CREATE PROCEDURE CreatePSYCHStudent 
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

    -- Decide cognate and pick pool ID
    -- 0 = ANTH, 1 = SOCY, 2 = COMM
    DECLARE @Cog INT = ABS(CHECKSUM(NEWID())) % 3
    DECLARE @CogPoolID INT = CASE @Cog
        WHEN 0 THEN 2 
        WHEN 1 THEN 18 
        ELSE 3 END  

    -- PSYCH (MajorID 2)
    INSERT INTO tempDegreePlanTemplate
        (MajorID, SemesterNumber,
         Req1Type, Req1Value, Req2Type, Req2Value, Req3Type, Req3Value,
         Req4Type, Req4Value, Req5Type, Req5Value)
    VALUES
        -- First Year - Fall:   U101, PSYCH 101, ENGL B101, Nat Sci W/Lab, Foreign Language I
        (4, 1, 'COURSE', 13,   'COURSE', 25,  'COURSE', 29,  'POOL', 13,   'COURSE', @Lang1),
        -- First Year - Spring: ENG 102, MATH B101, NAT SCI W/O Lab, HIST+Reachor global, Foreign Language II
        (4, 2, 'COURSE', 37,   'COURSE', 20,  'POOL', 12, 'POOL', 21, 'COURSE', @Lang2),
        -- Second Year - Fall:  COMM 140, PYSCH B200, PSYCH 311, PSYCH B321, Fine Arts
        (4, 3, 'COURSE', 121,  'COURSE', 156,  'COURSE', 441, 'COURSE', 501,  'POOL', 4),
        -- Second Year - Spring: PSYCH STAT group, PSYCH B341, PSYCH Elective 200+, Liberal arts, Global/Reach
        (4, 4, 'POOL', 22,  'COURSE', 576,  'POOL', 14, 'POOL', 11, 'POOL', 21),
        -- Third Year - Fall:   PSYCH 302, PSYCH Elective 200+, Social Behavioral Group, Cognate, Cognate
        (4, 5, 'COURSE', 384,  'POOL', 11,  'POOL', 17, 'POOL', @CogPoolID,  'POOL', @CogPoolID),
        -- Third Year - Spring: PSYCH B361, PSYCH Elective 400+, Liberal Arts, Cognate, Cognate
        (4, 6, 'COURSE', 642,  'POOL', 15,  'POOL', 11, 'POOL', @CogPoolID,  'POOL', @CogPoolID),
        -- Fourth Year - Fall:  PSYCH B494, PSYCH Elective 400+, Free Elective, Free Elective, Free Elective
        (4, 7, 'COURSE', 1104,  'POOL', 15,  'POOL', 7,    'POOL', 7,  'POOL', 14),
        -- Fourth Year - Spring: Only electives
        (4, 8, 'POOL', 7, 'POOL', 15, 'POOL', 14,    'POOL', 15,  'POOL', 7);
    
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
