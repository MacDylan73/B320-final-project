/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *
	Schedule algorithm setup: every table the GenerateStudentSchedule loop needs.
	Run AFTER tempDegreePlans.sql (tempElectivePool must exist).
	Safe to re-run: it drops and rebuilds everything.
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
    PoolName VARCHAR(50) NOT NULL UNIQUE   -- matches tempElectivePool.ElectiveType
);
GO

-- PoolIDs are typed out (not IDENTITY) so they never shift if tempElectivePool changes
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

-- Which courses are in which pool (copied from tempElectivePool by pool name)
CREATE TABLE tempPoolCourses (
    PoolID   INT NOT NULL REFERENCES tempPools(PoolID),
    CourseID INT NOT NULL REFERENCES Courses(CourseID),
    PRIMARY KEY (PoolID, CourseID)
);
GO

INSERT INTO tempPoolCourses (PoolID, CourseID)
SELECT p.PoolID, ep.CourseID
FROM tempElectivePool ep
INNER JOIN tempPools p
    ON p.PoolName = ep.ElectiveType;
GO

-- Check: any ElectiveType in tempElectivePool without a pool row? (expected: 0 rows)
SELECT DISTINCT ep.ElectiveType AS MissingPool
FROM tempElectivePool ep
WHERE NOT EXISTS (SELECT 1 FROM tempPools p WHERE p.PoolName = ep.ElectiveType);

-- Check: courses per pool (expected: 20 pools, 198 links as of 11/30)
SELECT p.PoolID, p.PoolName, COUNT(pc.CourseID) AS Courses
FROM tempPools p
LEFT JOIN tempPoolCourses pc
    ON pc.PoolID = p.PoolID
GROUP BY p.PoolID, p.PoolName
ORDER BY p.PoolID;
GO


------------------------------------------------------------------------------------------
-- 2. Degree plan template: one row per major per semester, 5 requirement pairs
------------------------------------------------------------------------------------------
--   ReqNType  : 'COURSE' or 'POOL'  (NULL = no requirement in that slot)
--   ReqNValue : CourseID when ReqNType = 'COURSE', PoolID when ReqNType = 'POOL'
CREATE TABLE tempDegreePlanTemplate (
    MajorID        INT NOT NULL,
    SemesterNumber INT NOT NULL,
    Req1Type VARCHAR(6) NULL, Req1Value INT NULL,
    Req2Type VARCHAR(6) NULL, Req2Value INT NULL,
    Req3Type VARCHAR(6) NULL, Req3Value INT NULL,
    Req4Type VARCHAR(6) NULL, Req4Value INT NULL,
    Req5Type VARCHAR(6) NULL, Req5Value INT NULL,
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

-- TODO: add CSCI (1), MATH (3) and PSYC (4) rows the same way.


------------------------------------------------------------------------------------------
-- 3. Prerequisites: one row per "course X needs course Y"
------------------------------------------------------------------------------------------
--   IsCorequisite = 1: Y may be in the SAME period as X; 0: Y must be in an EARLIER one.
CREATE TABLE tempCoursePrereqs (
    CourseID        INT NOT NULL REFERENCES Courses(CourseID),
    PrereqCourseID  INT NOT NULL REFERENCES Courses(CourseID),
    IsCorequisite   BIT NOT NULL DEFAULT 0,
    PRIMARY KEY (CourseID, PrereqCourseID)
);
GO

-- TODO: insert prereq rows. Example: SPAN B102 (47) needs SPAN B101 (28)
-- INSERT INTO tempCoursePrereqs (CourseID, PrereqCourseID) VALUES (47, 28);


------------------------------------------------------------------------------------------
-- 4. Output: the schedule the loop generates
------------------------------------------------------------------------------------------
CREATE TABLE tempGeneratedSchedules (
    StudentID        INT NOT NULL,
    AcademicPeriodID INT NOT NULL,
    CourseSectionID  INT NOT NULL,
    CourseID         INT NOT NULL,
    ReqType          VARCHAR(6) NOT NULL,   -- 'COURSE' or 'POOL'
    ReqValue         INT NOT NULL,          -- the CourseID or PoolID it satisfied
    PlannedSemester  INT NOT NULL,          -- template semester the requirement came from
    PRIMARY KEY (StudentID, CourseID)       -- a student can't get the same course twice
);
GO


------------------------------------------------------------------------------------------
-- 5. Check the template: every pair resolved to its course or pool name
------------------------------------------------------------------------------------------
SELECT
    t.MajorID,
    t.SemesterNumber,
    r.SlotNumber,
    r.ReqType,
    r.ReqValue,
    CASE
        WHEN r.ReqType = 'COURSE' THEN s.SubjectAbrev + ' ' + c.CourseNumber
        ELSE p.PoolName
    END AS RequirementName       -- NULL here means a bad CourseID or PoolID
FROM tempDegreePlanTemplate t
CROSS APPLY (VALUES
    (1, t.Req1Type, t.Req1Value),
    (2, t.Req2Type, t.Req2Value),
    (3, t.Req3Type, t.Req3Value),
    (4, t.Req4Type, t.Req4Value),
    (5, t.Req5Type, t.Req5Value)
) r(SlotNumber, ReqType, ReqValue)
LEFT JOIN Courses c
    ON r.ReqType = 'COURSE' AND c.CourseID = r.ReqValue
LEFT JOIN Subjects s
    ON s.SubjectID = c.SubjectID
LEFT JOIN tempPools p
    ON r.ReqType = 'POOL' AND p.PoolID = r.ReqValue
WHERE r.ReqType IS NOT NULL
ORDER BY t.MajorID, t.SemesterNumber, r.SlotNumber;
GO
