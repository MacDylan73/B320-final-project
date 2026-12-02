/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	PAINFUL.sql
	Purpose:	    Spearheaded the student creation function effort. Elective pool tables are here.  
	Created On:	    11/13/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


-- Drop children before parents (tempPoolCourses references tempPools)
DROP TABLE IF EXISTS tempGeneratedSchedules;
DROP TABLE IF EXISTS tempCoursePrereqs;
DROP TABLE IF EXISTS tempDegreePlanTemplate;
DROP TABLE IF EXISTS tempPoolCourses;
DROP TABLE IF EXISTS tempPools;
GO


------------------------------------------------------------------------------------------
-- 1. Pools: one row per pool, with a fixed PoolID the template can point at
------------------------------------------------------------------------------------------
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
    (20, 'Upper-Level MATH');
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
    (7, 81),    -- ASTR B111
    (7, 107),   -- BIOL B120
    (7, 151),   -- BIOL B200
    (7, 121),   -- COMM B140
    (7, 163),   -- CSCI B201
    (7, 181),   -- CSCI B202
    (7, 215),   -- CSCI B211
    (7, 293),   -- CSCI B250
    (7, 301),   -- CSCI B255
    (7, 496),   -- CSCI B321
    (7, 143),   -- ENGL B180
    (7, 109),   -- GEOG B121
    (7, 17),    -- HIST B101
    (7, 40),    -- HIST B102
    (7, 84),    -- HIST B111
    (7, 95),    -- HIST B112
    (7, 101),   -- HIST B115
    (7, 103),   -- HIST B116
    (7, 197),   -- ISAT B207
    (7, 471),   -- ISAT B317
    (7, 474),   -- ISAT B318
    (7, 875),   -- ISAT B420
    (7, 269),   -- MATH B230
    (7, 283),   -- MATH B242
    (7, 783),   -- MATH B401
    (7, 868),   -- MATH B419
    (7, 883),   -- MATH B421
    (7, 909),   -- MATH B427
    (7, 1004),  -- MATH B452
    (7, 1014),  -- MATH B460
    (7, 45),    -- PHIL B102
    (7, 76),    -- PHIL B110
    (7, 87),    -- PHIL B111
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
    (7, 27),    -- SOCY B101
    (7, 281),   -- STAT B240
    -- 8 Global Citizenship
    (8, 32),    -- ANTH B102
    (8, 109),   -- GEOG B121
    (8, 69),    -- HIST B109
    (8, 101),   -- HIST B115
    (8, 103),   -- HIST B116
    -- 9 History
    (9, 17),    -- HIST B101
    (9, 40),    -- HIST B102
    (9, 84),    -- HIST B111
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
    (11, 84),   -- HIST B111
    (11, 95),   -- HIST B112
    (11, 101),  -- HIST B115
    (11, 103),  -- HIST B116
    (11, 45),   -- PHIL B102
    (11, 76),   -- PHIL B110
    (11, 87),   -- PHIL B111
    (11, 25),   -- PSYC B101
    (11, 27),   -- SOCY B101
    -- 12 Natural Science
    (12, 5),    -- ANTH B101
    (12, 81),   -- ASTR B111
    (12, 107),  -- BIOL B120
    (12, 151),  -- BIOL B200
    (12, 24),   -- PHYS B101
    -- 13 Natural Science Lab
    (13, 9),    -- BIOL B101
    (13, 34),   -- BIOL B102
    (13, 71),   -- BIOL B110
    (13, 68),   -- CHEM B109
    (13, 82),   -- CHEM B111
    (13, 209),  -- MSCI B210
    -- 14 PSYC Elective 204+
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
    -- 20 Upper-Level MATH
    (20, 868),  -- MATH B419
    (20, 883),  -- MATH B421
    (20, 909),  -- MATH B427
    (20, 1004), -- MATH B452
    (20, 1014); -- MATH B460
GO


------------------------------------------------------------------------------------------
-- 2. Degree plan template
------------------------------------------------------------------------------------------
--   ReqNType  : 'COURSE' or 'POOL'  (NULL = no requirement in that slot)
--   ReqNValue : CourseID when ReqNType = 'COURSE', PoolID when ReqNType = 'POOL'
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
GO

-- ISAT (MajorID 2)
INSERT INTO tempDegreePlanTemplate
    (MajorID, SemesterNumber,
     Req1Type, Req1Value, Req2Type, Req2Value, Req3Type, Req3Value,
     Req4Type, Req4Value, Req5Type, Req5Value)
VALUES
    -- First Year - Fall:   ISAT B102, MATH B115, ENGL B101, History, Foreign Language I
    (2, 1, 'COURSE', 41,   'COURSE', 102,  'COURSE', 13,  'POOL', 9,   'POOL', 5),
    -- First Year - Spring: ISAT B104, MATH B141, ISAT B150, ENGL B102, Foreign Language II
    (2, 2, 'COURSE', 53,   'COURSE', 123,  'COURSE', 135, 'COURSE', 37, 'POOL', 6),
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
    (2, 7, 'COURSE', 782,  'COURSE', 950,  'POOL', 11,    'POOL', 10,  NULL, NULL),
    -- Fourth Year - Spring: ISAT B470, ISAT B499, Liberal Arts, ISAT/CSCI/Free Elective x2
    (2, 8, 'COURSE', 1048, 'COURSE', 1132, 'POOL', 11,    'POOL', 10,  'POOL', 10);
GO

SELECT * FROM tempDegreePlanTemplate;

DECLARE @AcademicPeriodCounter INT = 25;

WHILE EXISTS (
    SELECT *
       FROM tempDegreePlanTemplate
       WHERE ((Req1Type IS NOT NULL AND Req1Section IS NULL)
            OR (Req2Type IS NOT NULL AND Req2Section IS NULL)
            OR (Req3Type IS NOT NULL AND Req3Section IS NULL)
            OR (Req4Type IS NOT NULL AND Req4Section IS NULL)
            OR (Req5Type IS NOT NULL AND Req5Section IS NULL))
            AND @AcademicPeriodCounter <= 40)
    BEGIN 
        EXEC FindCourse
            @AcademicPeriodID = @AcademicPeriodCounter,
            @SemesterNumber = 1;
        EXEC FindCourse
            @AcademicPeriodID = @AcademicPeriodCounter,
            @SemesterNumber = 2;
        EXEC FindCourse
            @AcademicPeriodID = @AcademicPeriodCounter,
            @SemesterNumber = 3;
        EXEC FindCourse
            @AcademicPeriodID = @AcademicPeriodCounter,
            @SemesterNumber = 4;
        EXEC FindCourse
            @AcademicPeriodID = @AcademicPeriodCounter,
            @SemesterNumber = 5;
        EXEC FindCourse
            @AcademicPeriodID = @AcademicPeriodCounter,
            @SemesterNumber = 6;
        EXEC FindCourse
            @AcademicPeriodID = @AcademicPeriodCounter,
            @SemesterNumber = 7;
        EXEC FindCourse
            @AcademicPeriodID = @AcademicPeriodCounter,
            @SemesterNumber = 8;

        -- Move to the next academic period
        SET @AcademicPeriodCounter = CASE 
                                        WHEN ((@AcademicPeriodCounter + 1) % 3 = 0)
                                        THEN @AcademicPeriodCounter + 2
                                        ELSE @AcademicPeriodCounter + 1
                                        END
END



SELECT * FROM tempDegreePlanTemplate

SELECT * FROM courseSections WHERE CourseSectionID = 2342


-------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
/*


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

                    copy paste into all

*/

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------
-- v2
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



/*
SELECT * FROM tempPoolCourses


SELECT *
                    FROM CourseSections 
                        INNER JOIN Courses  
                            ON Courses.CourseID = CourseSections.CourseID
                        INNER JOIN AcademicPeriods  
                            ON AcademicPeriods.AcademicPeriodID = 38


                            CASE
                WHEN (Req1Section IS NULL AND Req1Type IS NOT NULL)
                THEN (
                    UPDATE tempDegreePlanTemplate
                    SET Req1Section = (
                        SELECT TOP(1) CourseSectionID
                        FROM CourseSections 
                            INNER JOIN Courses  
                                ON Courses.CourseID = CourseSections.CourseID
                            INNER JOIN AcademicPeriods  
                                ON AcademicPeriods.AcademicPeriodID = @AcademicPeriodCounter
                        WHERE CourseSections.CourseID = tempDegreePlanTemplate.Req1Value 
                        AND SemesterNumber = 1
                        ORDER BY NEWID()))



                WHEN (Req2Section IS NULL AND Req2Type IS NOT NULL)
                THEN 
                    (SELECT 4)
            END
*/

