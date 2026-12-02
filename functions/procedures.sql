/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	procedures.sql
	Purpose:	    Master procedures script for B320 Final Project
	Created On:	    12/1/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	Note:			Student creation
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


------------------- Elective Pool Tables (Needed by create students procedures) ----------------------
DROP TABLE IF EXISTS tempPoolCourses;
GO
DROP TABLE IF EXISTS tempPools;
GO
CREATE TABLE tempPools (
    PoolID   INT PRIMARY KEY,
    PoolName VARCHAR(50) NOT NULL UNIQUE   
);
GO

INSERT INTO tempPools (PoolID, PoolName)
VALUES
    (1,  'Advanced Free Elective'),
    (2,  'ANTH Cognate'),
    (3,  'COMM Cognate'),
    (4,  'Fine Arts'),
    (5,  'Foreign Language I'),
    (6,  'Foreign Language II'),
    (7,  'Free Elective'),
    (8,  'Global Citizenship'),
    (9,  'History'),
    (10, 'ISAT/CSCI/Free Elective'),
    (11, 'Liberal Arts'),
    (12, 'Natural Science'),
    (13, 'Natural Science Lab'),
    (14, 'PSYC Elective 204+'),
    (15, 'PSYC Elective 400+'),
    (16, 'REACH Act'),
    (17, 'Social/Behavioral Sciences'),
    (18, 'SOCY Cognate'),
    (19, 'Speech'),
    (20, 'Upper-Level MATH'),
    (21, 'REACH-HIST-Global'),
    (22, 'PSYCH STAT Req');
GO

CREATE TABLE tempPoolCourses (
    PoolID   INT NOT NULL REFERENCES tempPools(PoolID),
    CourseID INT NOT NULL REFERENCES Courses(CourseID),
    PRIMARY KEY (PoolID, CourseID)
);
GO

INSERT INTO tempPoolCourses (PoolID, CourseID)
VALUES
    -- 1 Advanced Free Elective
    (1, 163),   -- CSCI B201
    (1, 181),   -- CSCI B202
    (1, 215),   -- CSCI B211
    (1, 293),   -- CSCI B250
    (1, 301),   -- CSCI B255
    (1, 496),   -- CSCI B321
    (1, 197),   -- ISAT B207
    (1, 875),   -- ISAT B420
    (1, 269),   -- MATH B230
    (1, 283),   -- MATH B242
    (1, 783),   -- MATH B401
    (1, 868),   -- MATH B419
    (1, 883),   -- MATH B421
    (1, 1004),  -- MATH B452
    (1, 281),   -- STAT B240
    -- 2 ANTH Cognate
    (2, 443),   -- ANTH B312
    (2, 475),   -- ANTH B319
    (2, 604),   -- ANTH B351
    (2, 609),   -- ANTH B352
    (2, 1002),  -- ANTH B452
    -- 3 COMM Cognate
    (3, 401),   -- COMM B305
    (3, 407),   -- COMM B306
    (3, 409),   -- COMM B307
    (3, 412),   -- COMM B308
    (3, 517),   -- COMM B325
    (3, 579),   -- COMM B342
    (3, 586),   -- COMM B345
    (3, 594),   -- COMM B350
    (3, 709),   -- COMM B390
    (3, 731),   -- COMM B398
    (3, 767),   -- COMM B400
    (3, 790),   -- COMM B402
    (3, 985),   -- COMM B450
    -- 4 Fine Arts
    (4, 1),     -- ART B100
    (4, 7),     -- ART B101
    (4, 33),    -- ART B102
    (4, 50),    -- ART B103
    (4, 51),    -- ART B104
    (4, 55),    -- ARTH B105
    (4, 61),    -- ARTH B106
    (4, 143),   -- ENGL B180
    -- 5 Foreign Language I
    (5, 15),    -- FREN B101
    (5, 16),    -- GERM B101
    (5, 28),    -- SPAN B101
    -- 6 Foreign Language II
    (6, 38),    -- FREN B102
    (6, 39),    -- GERM B102
    (6, 47),    -- SPAN B102
    -- 7 Free Elective
    (7, 5),     -- ANTH B101
    (7, 32),    -- ANTH B102
    (7, 55),    -- ARTH B105
    (7, 61),    -- ARTH B106
    (7, 133),   -- BADM B150
    (7, 107),   -- BIOL B120
    (7, 151),   -- BIOL B200
    (7, 121),   -- COMM B140
    (7, 143),   -- ENGL B180
    (7, 109),   -- GEOG B121
    (7, 17),    -- HIST B101
    (7, 40),    -- HIST B102
    (7, 95),    -- HIST B112
    (7, 101),   -- HIST B115
    (7, 74),    -- HRTM B110
    (7, 207),   -- HRTM B210
    (7, 234),   -- HRTM B215
    (7, 268),   -- HRTM B230
    (7, 275),   -- HRTM B230
    (7, 208),   -- MART B210
    (7, 326),   -- MART B281
    (7, 58),    -- NURS B105
    (7, 45),    -- PHIL B102
    (7, 76),    -- PHIL B110
    (7, 87),    -- PHIL B111
    (7, 447),   -- PHIL 312
    (7, 451),   -- PHIL 313
    (7, 24),    -- PHYS B101
    (7, 25),    -- PSYC B101
    (7, 210),   -- PSYC B210
    (7, 228),   -- PSYC B212
    (7, 230),   -- PSYC B214
    (7, 238),   -- PSYC B216
    (7, 240),   -- PSYC B218
    (7, 246),   -- PSYC B220
    (7, 259),   -- PSYC B224
    (7, 265),   -- PSYC B229
    (7, 26),    -- PUBH B101
    (7, 27),    -- SOCY B101

    -- 8 Global Citizenship
    (8, 32),    -- ANTH B102
    (8, 109),   -- GEOG B121
    (8, 69),    -- HIST B109
    (8, 101),   -- HIST B115
    (8, 103),   -- HIST B116
    -- 9 History
    (9, 17),    -- HIST B101
    (9, 40),    -- HIST B102
    (9, 95),    -- HIST B112
    (9, 101),   -- HIST B115
    (9, 103),   -- HIST B116
    -- 10 ISAT/CSCI/Free Elective
    (10, 181),  -- CSCI B202
    (10, 293),  -- CSCI B250
    (10, 301),  -- CSCI B255
    (10, 471),  -- ISAT B317
    (10, 474),  -- ISAT B318
    (10, 269),  -- MATH B230
    (10, 783),  -- MATH B401
    (10, 883),  -- MATH B421
    (10, 11),   -- CSCI B101
    (10, 277),  -- CSCI B240
    (10, 1034), -- CSCI B466
    (10, 1071), -- CSCI B479
    (10, 826),  -- ISAT B409
    -- 11 Liberal Arts
    (11, 5),    -- ANTH B101
    (11, 32),   -- ANTH B102
    (11, 55),   -- ARTH B105
    (11, 61),   -- ARTH B106
    (11, 121),  -- COMM B140
    (11, 143),  -- ENGL B180
    (11, 109),  -- GEOG B121
    (11, 17),   -- HIST B101
    (11, 40),   -- HIST B102
    (11, 95),   -- HIST B112
    (11, 101),  -- HIST B115
    (11, 45),   -- PHIL B102
    (11, 76),   -- PHIL B110
    (11, 87),   -- PHIL B111
    (11, 25),   -- PSYC B101
    (11, 27),   -- SOCY B101
    -- 12 Natural Science
    (12, 5),    -- ANTH B101
    (12, 107),  -- BIOL B120
    (12, 151),  -- BIOL B200
    (12, 24),   -- PHYS B101
    (12, 315),  -- BIOL 270
    (12, 235),  -- MSCI B215
    -- 13 Natural Science Lab
    (13, 9),    -- BIOL B101
    (13, 34),   -- BIOL B102
    (13, 71),   -- BIOL B110
    (13, 209),  -- MSCI B210
    (13, 272),  -- BIOL B232
    (13, 285),  -- BIOL B243
    -- 14 PSYC Elective 204+
    (14, 200),  -- PSYC B209
    (14, 210),  -- PSYC B210
    (14, 228),  -- PSYC B212
    (14, 230),  -- PSYC B214
    (14, 238),  -- PSYC B216
    (14, 240),  -- PSYC B218
    (14, 246),  -- PSYC B220
    (14, 259),  -- PSYC B224
    (14, 265),  -- PSYC B229
    -- 15 PSYC Elective 400+
    (15, 786),  -- PSYC B401
    (15, 819),  -- PSYC B406
    (15, 827),  -- PSYC B409
    (15, 845),  -- PSYC B411
    (15, 850),  -- PSYC B413
    (15, 855),  -- PSYC B415
    (15, 864),  -- PSYC B418
    (15, 898),  -- PSYC B425
    (15, 969),  -- PSYC B441
    (15, 1001), -- PSYC B451
    (15, 1024), -- PSYC B462
    (15, 1033), -- PSYC B465
    -- 16 REACH Act
    (16, 84),   -- HIST B111
    -- 17 Social/Behavioral Sciences
    (17, 5),    -- ANTH B101
    (17, 32),   -- ANTH B102
    (17, 109),  -- GEOG B121
    (17, 25),   -- PSYC B101
    (17, 27),   -- SOCY B101
    -- 18 SOCY Cognate
    (18, 373),  -- SOCY B301
    (18, 397),  -- SOCY B303
    (18, 406),  -- SOCY B305
    (18, 416),  -- SOCY B309
    (18, 452),  -- SOCY B313
    (18, 462),  -- SOCY B315
    (18, 492),  -- SOCY B320
    (18, 511),  -- SOCY B323
    (18, 521),  -- SOCY B325
    (18, 570),  -- SOCY B340
    (18, 577),  -- SOCY B341
    (18, 592),  -- SOCY B349
    (18, 617),  -- SOCY B353
    (18, 625),  -- SOCY B355
    (18, 640),  -- SOCY B360
    -- 19 Speech
    (19, 121),  -- COMM B140
    (19, 162),  -- COMM B201
    -- 20 Upper-Level MATH
    (20, 868),  -- MATH B419
    (20, 883),  -- MATH B421
    (20, 909),  -- MATH B427
    (20, 1004), -- MATH B452
    (20, 1014), -- MATH B460
    -- 21 REACH and global and HIST
    (21, 103),  -- HIST 116
    (21, 84),   -- HIST 111
    -- 22 PSYCH Stat Requirement
    (22, 188), -- PSYCH B202
    (22, 177), -- STAT B201
    (22, 247); -- SOCY B220
GO
------------------- End Elective Pool Tables (Needed by create students Procedures) ----------------------


----------------------------- ISAT Student Generator Procedure ---------------------------------------------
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
        -- First Year - Fall:   ISAT B102, MATH B115, ENGL B101, History, Foreign Language I
        (2, 1, 'COURSE', 41,   'COURSE', 102,  'COURSE', 13,  'POOL', 21,   'COURSE', @Lang1),
        -- First Year - Spring: ISAT B104, MATH B141, ISAT B150, ENGL B102, Foreign Language II
        (2, 2, 'COURSE', 53,   'COURSE', 123,  'COURSE', 135, 'COURSE', 37, 'COURSE', @Lang2),
        -- Second Year - Fall:  ISAT B145, ISAT B201, ISAT B211, Natural Science Lab, Fine Arts
        (2, 3, 'COURSE', 127,  'COURSE', 167,  'COURSE', 218, 'POOL', 13,  'POOL', 4),
        -- Second Year - Spring: ISAT B146, ISAT B207, ISAT B212, STAT B240, Natural Science
        (2, 4, 'COURSE', 130,  'COURSE', 197,  'COURSE', 225, 'COURSE', 281, 'POOL', 12),
        -- Third Year - Fall:   ISAT B320, MGMT B371, ISAT B350, Speech, ISAT/CSCI/Free Elective
        (2, 5, 'COURSE', 488,  'COURSE', 668,  'COURSE', 597, 'POOL', 19,  'POOL', 10),
        -- Third Year - Spring: ISAT B321, ISAT B416, ENGL B262 (also counts as Liberal Arts), Social/Behavioral Sciences, ISAT/CSCI/Free Elective
        (2, 6, 'COURSE', 500,  'COURSE', 858,  'COURSE', 308, 'POOL', 17,  'POOL', 10),
        -- Fourth Year - Fall:  ISAT B401, ISAT B437, Liberal Arts, Hist+global or reach
        (2, 7, 'COURSE', 782,  'COURSE', 950,  'POOL', 11,    'POOL', 21,  'POOL',7),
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
GO
--------------------------------------- END ISAT Student Generator Procedure -------------------------------------


--------------------------------------- COMPSCI Student Generator Procedure -------------------------------------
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
        (1, 1, 'COURSE', 52,   'COURSE', 102,  'COURSE', 13,  'POOL', 21,     'COURSE', @Lang1),
        -- First Year - Spring: CSCI B150, MATH B141, ENGL B102, Foreign Language II, Fine Arts
        (1, 2, 'COURSE', 134,  'COURSE', 123,  'COURSE', 37,  'COURSE', @Lang2,     'POOL', 4),
        -- Second Year - Fall:  CSCI B145, MATH B142, CSCI B102, Speech
        (1, 3, 'COURSE', 126,  'COURSE', 124,  'COURSE', 36,  'POOL', 19,    'POOL',21),
        -- Second Year - Spring: CSCI B146, MATH B240, CSCI B240, CSCI B280
        (1, 4, 'COURSE', 129,  'COURSE', 280,  'COURSE', 277, 'COURSE', 321, 'POOL', 7),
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
GO
--------------------------------------- END COMPSCI Student Generator Procedure -------------------------------------


-------------------------------------- MATH Student Generator ------------------------------------------------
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
        (3, 1, 'COURSE', 13,   'COURSE', 102,  'COURSE', 52,  'POOL', 21,       'COURSE', @Lang1),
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
        (3, 7, 'COURSE', 843,  'POOL', 20,     'POOL', 21,     'POOL', 7,        'POOL', 7),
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
GO
-------------------------------------- END MATH Student Generator ------------------------------------------------


---------------------------------------- PSYCH Student Generator ---------------------------------------------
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

    -- PSYCH (MajorID 4)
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
        (4, 5, 'COURSE', 384,  'POOL', 14,  'POOL', 17, 'POOL', @CogPoolID,  'POOL', @CogPoolID),
        -- Third Year - Spring: PSYCH B361, PSYCH Elective 400+, Liberal Arts, Cognate, Cognate
        (4, 6, 'COURSE', 642,  'POOL', 15,  'POOL', 11, 'POOL', @CogPoolID,  'POOL', @CogPoolID),
        -- Fourth Year - Fall:  PSYCH B494, PSYCH Elective 400+, PSYCH B331, Free Elective, Free Elective
        (4, 7, 'COURSE', 1104,  'POOL', 15,  'COURSE', 549,    'POOL', 7,  'POOL', 15),
        -- Fourth Year - Spring: Only electives
        (4, 8, 'POOL', 7, 'POOL', 15, 'POOL', 15,    'POOL', 15,  'POOL', 7);
    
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
GO
---------------------------------------- END PSYCH Student Generator -------------------------------------------


--------------------------------- Find Courses Procedure ----------------------------------------------------
DROP PROCEDURE IF EXISTS FindCourse
GO
CREATE PROCEDURE FindCourse
    @AcademicPeriodID INT,
    @SemesterNumber INT
AS
BEGIN
    -- UPDATE R1
    -- Course
    UPDATE tempDegreePlanTemplate
        SET Req1Section = (
            SELECT TOP(1) CourseSectionID 
            FROM CourseSections 
            WHERE CourseSections.CourseID = tempDegreePlanTemplate.Req1Value 
                AND CourseSections.AcademicPeriodID = @AcademicPeriodID
                AND NOT EXISTS (
                SELECT *
                FROM CourseSectionMeetings csm
                    INNER JOIN CourseSectionMeetings csm2
                        ON csm.DayID = csm2.DayID
                        AND csm.MeetingTypeiD = csm2.MeetingTypeID
                        AND csm.MeetingStartTime < csm2.MeetingEndTime -- meetings times collide
                        AND csm.MeetingEndTime > csm2.MeetingStartTime
                    INNER JOIN CourseSections cs2
                        ON cs2.CourseSectionID = csm2.CourseSectionID
                    INNER JOIN tempDegreePlanTemplate t
                        ON cs2.CourseSectionID = t.Req1Section 
                        OR cs2.CourseSectionID = t.Req2Section
                        OR cs2.CourseSectionID = t.Req3Section   -- check all of the columns in the tempalte
                        OR cs2.CourseSectionID = t.Req4Section
                        OR cs2.CourseSectionID = t.Req5Section
                WHERE csm.CourseSectionID = CourseSections.CourseSectionID
                    AND cs2.AcademicPeriodID = @AcademicPeriodID)
            ORDER BY NEWID())
        WHERE Req1Type = 'COURSE' AND Req1Section IS NULL
            AND SemesterNumber = @SemesterNumber
            

            
        -- Pool
        UPDATE tempDegreePlanTemplate 
        SET Req1Section = (
            SELECT TOP(1) CourseSectionID
            FROM CourseSections 
                INNER JOIN tempPoolCourses
                    ON CourseSections.CourseID = tempPoolCourses.CourseID
            WHERE tempPoolCourses.PoolID = tempDegreePlanTemplate.Req1Value
                  AND CourseSections.AcademicPeriodID = @AcademicPeriodID
                  AND NOT EXISTS (
                SELECT *
                FROM CourseSectionMeetings csm
                    INNER JOIN CourseSectionMeetings csm2
                        ON csm.DayID = csm2.DayID
                        AND csm.MeetingTypeiD = csm2.MeetingTypeID
                        AND csm.MeetingStartTime < csm2.MeetingEndTime -- meetings times collide
                        AND csm.MeetingEndTime > csm2.MeetingStartTime
                    INNER JOIN CourseSections cs2
                        ON cs2.CourseSectionID = csm2.CourseSectionID
                    INNER JOIN tempDegreePlanTemplate t
                        ON cs2.CourseSectionID = t.Req1Section 
                        OR cs2.CourseSectionID = t.Req2Section
                        OR cs2.CourseSectionID = t.Req3Section   -- check all of the columns in the tempalte
                        OR cs2.CourseSectionID = t.Req4Section
                        OR cs2.CourseSectionID = t.Req5Section
                WHERE csm.CourseSectionID = CourseSections.CourseSectionID
                    AND cs2.AcademicPeriodID = @AcademicPeriodID)
                  AND CourseSections.CourseID NOT IN (
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req1Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req2Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req3Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req4Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req5Section)
            ORDER BY NEWID())
        WHERE Req1Type = 'POOL' AND Req1Section IS NULL
            AND SemesterNumber = @SemesterNumber

    -- UPDATE R2
    -- Course
    UPDATE tempDegreePlanTemplate
        SET Req2Section = (
            SELECT TOP(1) CourseSectionID 
            FROM CourseSections 
            WHERE CourseSections.CourseID = tempDegreePlanTemplate.Req2Value 
                AND CourseSections.AcademicPeriodID = @AcademicPeriodID
                AND NOT EXISTS (
                SELECT *
                FROM CourseSectionMeetings csm
                    INNER JOIN CourseSectionMeetings csm2
                        ON csm.DayID = csm2.DayID
                        AND csm.MeetingTypeiD = csm2.MeetingTypeID
                        AND csm.MeetingStartTime < csm2.MeetingEndTime -- meetings times collide
                        AND csm.MeetingEndTime > csm2.MeetingStartTime
                    INNER JOIN CourseSections cs2
                        ON cs2.CourseSectionID = csm2.CourseSectionID
                    INNER JOIN tempDegreePlanTemplate t
                        ON cs2.CourseSectionID = t.Req1Section 
                        OR cs2.CourseSectionID = t.Req2Section
                        OR cs2.CourseSectionID = t.Req3Section   -- check all of the columns in the tempalte
                        OR cs2.CourseSectionID = t.Req4Section
                        OR cs2.CourseSectionID = t.Req5Section
                WHERE csm.CourseSectionID = CourseSections.CourseSectionID
                    AND cs2.AcademicPeriodID = @AcademicPeriodID)
            ORDER BY NEWID())
        WHERE Req2Type = 'COURSE' AND Req2Section IS NULL
            AND SemesterNumber = @SemesterNumber
        -- Pool
        UPDATE tempDegreePlanTemplate 
        SET Req2Section = (
            SELECT TOP(1) CourseSectionID
            FROM CourseSections 
                INNER JOIN tempPoolCourses
                    ON CourseSections.CourseID = tempPoolCourses.CourseID
            WHERE tempPoolCourses.PoolID = tempDegreePlanTemplate.Req2Value
                  AND CourseSections.AcademicPeriodID = @AcademicPeriodID
                  AND NOT EXISTS (
                SELECT *
                FROM CourseSectionMeetings csm
                    INNER JOIN CourseSectionMeetings csm2
                        ON csm.DayID = csm2.DayID
                        AND csm.MeetingTypeiD = csm2.MeetingTypeID
                        AND csm.MeetingStartTime < csm2.MeetingEndTime -- meetings times collide
                        AND csm.MeetingEndTime > csm2.MeetingStartTime
                    INNER JOIN CourseSections cs2
                        ON cs2.CourseSectionID = csm2.CourseSectionID
                    INNER JOIN tempDegreePlanTemplate t
                        ON cs2.CourseSectionID = t.Req1Section 
                        OR cs2.CourseSectionID = t.Req2Section
                        OR cs2.CourseSectionID = t.Req3Section   -- check all of the columns in the tempalte
                        OR cs2.CourseSectionID = t.Req4Section
                        OR cs2.CourseSectionID = t.Req5Section
                WHERE csm.CourseSectionID = CourseSections.CourseSectionID
                    AND cs2.AcademicPeriodID = @AcademicPeriodID)
                  AND CourseSections.CourseID NOT IN (
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req1Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req2Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req3Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req4Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req5Section)
            ORDER BY NEWID())
        WHERE Req2Type = 'POOL' AND Req2Section IS NULL
            AND SemesterNumber = @SemesterNumber

    -- UPDATE R3
    -- Course
    UPDATE tempDegreePlanTemplate
        SET Req3Section = (
            SELECT TOP(1) CourseSectionID 
            FROM CourseSections 
            WHERE CourseSections.CourseID = tempDegreePlanTemplate.Req3Value 
                AND CourseSections.AcademicPeriodID = @AcademicPeriodID
                AND NOT EXISTS (
                SELECT *
                FROM CourseSectionMeetings csm
                    INNER JOIN CourseSectionMeetings csm2
                        ON csm.DayID = csm2.DayID
                        AND csm.MeetingTypeiD = csm2.MeetingTypeID
                        AND csm.MeetingStartTime < csm2.MeetingEndTime -- meetings times collide
                        AND csm.MeetingEndTime > csm2.MeetingStartTime
                    INNER JOIN CourseSections cs2
                        ON cs2.CourseSectionID = csm2.CourseSectionID
                    INNER JOIN tempDegreePlanTemplate t
                        ON cs2.CourseSectionID = t.Req1Section 
                        OR cs2.CourseSectionID = t.Req2Section
                        OR cs2.CourseSectionID = t.Req3Section   -- check all of the columns in the tempalte
                        OR cs2.CourseSectionID = t.Req4Section
                        OR cs2.CourseSectionID = t.Req5Section
                WHERE csm.CourseSectionID = CourseSections.CourseSectionID
                    AND cs2.AcademicPeriodID = @AcademicPeriodID)
            ORDER BY NEWID())
        WHERE Req3Type = 'COURSE' AND Req3Section IS NULL
            AND SemesterNumber = @SemesterNumber
        -- Pool
        UPDATE tempDegreePlanTemplate 
        SET Req3Section = (
            SELECT TOP(1) CourseSectionID
            FROM CourseSections 
                INNER JOIN tempPoolCourses
                    ON CourseSections.CourseID = tempPoolCourses.CourseID
            WHERE tempPoolCourses.PoolID = tempDegreePlanTemplate.Req3Value
                  AND CourseSections.AcademicPeriodID = @AcademicPeriodID
                  AND NOT EXISTS (
                SELECT *
                FROM CourseSectionMeetings csm
                    INNER JOIN CourseSectionMeetings csm2
                        ON csm.DayID = csm2.DayID
                        AND csm.MeetingTypeiD = csm2.MeetingTypeID
                        AND csm.MeetingStartTime < csm2.MeetingEndTime -- meetings times collide
                        AND csm.MeetingEndTime > csm2.MeetingStartTime
                    INNER JOIN CourseSections cs2
                        ON cs2.CourseSectionID = csm2.CourseSectionID
                    INNER JOIN tempDegreePlanTemplate t
                        ON cs2.CourseSectionID = t.Req1Section 
                        OR cs2.CourseSectionID = t.Req2Section
                        OR cs2.CourseSectionID = t.Req3Section   -- check all of the columns in the tempalte
                        OR cs2.CourseSectionID = t.Req4Section
                        OR cs2.CourseSectionID = t.Req5Section
                WHERE csm.CourseSectionID = CourseSections.CourseSectionID
                    AND cs2.AcademicPeriodID = @AcademicPeriodID)
                  AND CourseSections.CourseID NOT IN (
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req1Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req2Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req3Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req4Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req5Section)
            ORDER BY NEWID())
        WHERE Req3Type = 'POOL' AND Req3Section IS NULL
            AND SemesterNumber = @SemesterNumber

    -- UPDATE R4
    -- Course
    UPDATE tempDegreePlanTemplate
        SET Req4Section = (
            SELECT TOP(1) CourseSectionID 
            FROM CourseSections 
            WHERE CourseSections.CourseID = tempDegreePlanTemplate.Req4Value 
                AND CourseSections.AcademicPeriodID = @AcademicPeriodID
                AND NOT EXISTS (
                SELECT *
                FROM CourseSectionMeetings csm
                    INNER JOIN CourseSectionMeetings csm2
                        ON csm.DayID = csm2.DayID
                        AND csm.MeetingTypeiD = csm2.MeetingTypeID
                        AND csm.MeetingStartTime < csm2.MeetingEndTime -- meetings times collide
                        AND csm.MeetingEndTime > csm2.MeetingStartTime
                    INNER JOIN CourseSections cs2
                        ON cs2.CourseSectionID = csm2.CourseSectionID
                    INNER JOIN tempDegreePlanTemplate t
                        ON cs2.CourseSectionID = t.Req1Section 
                        OR cs2.CourseSectionID = t.Req2Section
                        OR cs2.CourseSectionID = t.Req3Section   -- check all of the columns in the tempalte
                        OR cs2.CourseSectionID = t.Req4Section
                        OR cs2.CourseSectionID = t.Req5Section
                WHERE csm.CourseSectionID = CourseSections.CourseSectionID
                    AND cs2.AcademicPeriodID = @AcademicPeriodID)
            ORDER BY NEWID())
        WHERE Req4Type = 'COURSE' AND Req4Section IS NULL
            AND SemesterNumber = @SemesterNumber
        -- Pool
        UPDATE tempDegreePlanTemplate 
        SET Req4Section = (
            SELECT TOP(1) CourseSectionID
            FROM CourseSections 
                INNER JOIN tempPoolCourses
                    ON CourseSections.CourseID = tempPoolCourses.CourseID
            WHERE tempPoolCourses.PoolID = tempDegreePlanTemplate.Req4Value
                  AND CourseSections.AcademicPeriodID = @AcademicPeriodID
                  AND NOT EXISTS (
                SELECT *
                FROM CourseSectionMeetings csm
                    INNER JOIN CourseSectionMeetings csm2
                        ON csm.DayID = csm2.DayID
                        AND csm.MeetingTypeiD = csm2.MeetingTypeID
                        AND csm.MeetingStartTime < csm2.MeetingEndTime -- meetings times collide
                        AND csm.MeetingEndTime > csm2.MeetingStartTime
                    INNER JOIN CourseSections cs2
                        ON cs2.CourseSectionID = csm2.CourseSectionID
                    INNER JOIN tempDegreePlanTemplate t
                        ON cs2.CourseSectionID = t.Req1Section 
                        OR cs2.CourseSectionID = t.Req2Section
                        OR cs2.CourseSectionID = t.Req3Section   -- check all of the columns in the tempalte
                        OR cs2.CourseSectionID = t.Req4Section
                        OR cs2.CourseSectionID = t.Req5Section
                WHERE csm.CourseSectionID = CourseSections.CourseSectionID
                    AND cs2.AcademicPeriodID = @AcademicPeriodID)
                  AND CourseSections.CourseID NOT IN (
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req1Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req2Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req3Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req4Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req5Section)
            ORDER BY NEWID())
        WHERE Req4Type = 'POOL' AND Req4Section IS NULL
            AND SemesterNumber = @SemesterNumber

    -- UPDATE R5
    -- Course
    UPDATE tempDegreePlanTemplate
        SET Req5Section = (
            SELECT TOP(1) CourseSectionID 
            FROM CourseSections 
            WHERE CourseSections.CourseID = tempDegreePlanTemplate.Req5Value 
                AND CourseSections.AcademicPeriodID = @AcademicPeriodID
                AND NOT EXISTS (
                SELECT *
                FROM CourseSectionMeetings csm
                    INNER JOIN CourseSectionMeetings csm2
                        ON csm.DayID = csm2.DayID
                        AND csm.MeetingTypeiD = csm2.MeetingTypeID
                        AND csm.MeetingStartTime < csm2.MeetingEndTime -- meetings times collide
                        AND csm.MeetingEndTime > csm2.MeetingStartTime
                    INNER JOIN CourseSections cs2
                        ON cs2.CourseSectionID = csm2.CourseSectionID
                    INNER JOIN tempDegreePlanTemplate t
                        ON cs2.CourseSectionID = t.Req1Section 
                        OR cs2.CourseSectionID = t.Req2Section
                        OR cs2.CourseSectionID = t.Req3Section   -- check all of the columns in the tempalte
                        OR cs2.CourseSectionID = t.Req4Section
                        OR cs2.CourseSectionID = t.Req5Section
                WHERE csm.CourseSectionID = CourseSections.CourseSectionID
                    AND cs2.AcademicPeriodID = @AcademicPeriodID)
            ORDER BY NEWID())
        WHERE Req5Type = 'COURSE' AND Req5Section IS NULL
            AND SemesterNumber = @SemesterNumber
        -- Pool
        UPDATE tempDegreePlanTemplate 
        SET Req5Section = (
            SELECT TOP(1) CourseSectionID
            FROM CourseSections 
                INNER JOIN tempPoolCourses
                    ON CourseSections.CourseID = tempPoolCourses.CourseID
            WHERE tempPoolCourses.PoolID = tempDegreePlanTemplate.Req5Value
                  AND CourseSections.AcademicPeriodID = @AcademicPeriodID
                  AND NOT EXISTS (
                SELECT *
                FROM CourseSectionMeetings csm
                    INNER JOIN CourseSectionMeetings csm2
                        ON csm.DayID = csm2.DayID
                        AND csm.MeetingTypeiD = csm2.MeetingTypeID
                        AND csm.MeetingStartTime < csm2.MeetingEndTime -- meetings times collide
                        AND csm.MeetingEndTime > csm2.MeetingStartTime
                    INNER JOIN CourseSections cs2
                        ON cs2.CourseSectionID = csm2.CourseSectionID
                    INNER JOIN tempDegreePlanTemplate t
                        ON cs2.CourseSectionID = t.Req1Section 
                        OR cs2.CourseSectionID = t.Req2Section
                        OR cs2.CourseSectionID = t.Req3Section   -- check all of the columns in the tempalte
                        OR cs2.CourseSectionID = t.Req4Section
                        OR cs2.CourseSectionID = t.Req5Section
                WHERE csm.CourseSectionID = CourseSections.CourseSectionID
                    AND cs2.AcademicPeriodID = @AcademicPeriodID)
                  AND CourseSections.CourseID NOT IN (
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req1Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req2Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req3Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req4Section
                                    UNION
                                    SELECT CourseID
                                    FROM tempDegreePlanTemplate
                                        INNER JOIN CourseSections
                                            ON CourseSections.CourseSectionID = tempDegreePlanTemplate.Req5Section)
            ORDER BY NEWID())
        WHERE Req5Type = 'POOL' AND Req5Section IS NULL
            AND SemesterNumber = @SemesterNumber
END;
GO
-------------------------------------- End Find Courses Procedure ----------------------------------------------------


-------------------------------------- Master createStudent Procedure ----------------------------------------------------
DROP PROCEDURE IF EXISTS createStudent
GO
CREATE PROCEDURE createStudent
    @FName VARCHAR(100),
    @MInit VARCHAR(5) = NULL,
    @LName VARCHAR(100),
    @StartAcademicPeriod INT,
    @MajorID INT 
AS
BEGIN
    IF @MajorID = 1
        EXEC CreateCOMPSCIStudent
            @PersonFName = @FName,
            @PersonMInitial = @MInit,
            @PersonLName = @LName,
	        @AcademicPeriodCounter = @StartAcademicPeriod,
            @MajorID = @MajorID
    ELSE IF @MajorID = 2
        EXEC CreateISATStudent
            @PersonFName = @FName,
            @PersonMInitial = @MInit,
            @PersonLName = @LName,
	        @AcademicPeriodCounter = @StartAcademicPeriod,
            @MajorID = @MajorID
    ELSE IF @MajorID = 3
        EXEC CreateMATHStudent
            @PersonFName = @FName,
            @PersonMInitial = @MInit,
            @PersonLName = @LName,
	        @AcademicPeriodCounter = @StartAcademicPeriod,
            @MajorID = @MajorID
    ELSE IF @MajorID = 4
        EXEC CreatePSYCHStudent
            @PersonFName = @FName,
            @PersonMInitial = @MInit,
            @PersonLName = @LName,
	        @AcademicPeriodCounter = @StartAcademicPeriod,
            @MajorID = @MajorID
    ELSE 
        THROW 2147483647, 'The MajorID provided is invalid or not yet a Major which supports automatic student generation', 0;
END
GO
-------------------------------------- End Master createStudent Procedure ----------------------------------------------------
