DROP TABLE IF EXISTS tempDegreePlans;
GO

CREATE TABLE tempDegreePlans (
    MajorID INT NOT NULL,
    SemesterNumber INT NOT NULL,
    CourseID INT NOT NULL
);
GO

SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
WHERE 
    (SubjectAbrev = 'ISAT' AND CourseNumber IN ('B102', 'B104', 'B150', 'B145', 'B201', 'B211', 'B146', 'B207', 'B212', 'B320', 'B350', 'B321', 'B416', 'B401', 'B437', 'B470', 'B499'))
    OR
    (SubjectAbrev = 'MATH' AND CourseNumber IN ('B115', 'B141'))
    OR
    (SubjectAbrev = 'ENGL' AND CourseNumber IN ('B101', 'B102', 'B262'))
    OR
    (SubjectAbrev = 'MGMT' AND CourseNumber IN ('B371'))
    OR
    (SubjectAbrev = 'STAT' AND CourseNumber IN ('B240'))
ORDER BY SubjectAbrev, CourseNumber

select *
from majors


INSERT INTO tempDegreePlans(MajorID, SemesterNumber, CourseID)
VALUES 

-- First Year - Fall
(2, 1, 41), -- ISAT B102
(2, 1, 102), -- MATH B115
(2, 1, 13), -- ENGL B101

-- First Year - Spring
(2, 2, 53),     -- ISAT B104
(2, 2, 123),    -- MATH B141
(2, 2, 135),    -- ISAT B150
(2, 2, 37),     -- ENGL B102

-- Second Year - Fall
(2, 3, 127),    -- ISAT B145
(2, 3, 167),    -- ISAT B201
(2, 3, 218),    -- ISAT B211

-- Second Year - Spring
(2, 4, 130),    -- ISAT B146
(2, 4, 197),    -- ISAT B207
(2, 4, 225),    -- ISAT B212
(2, 4, 281),    -- STAT B240

-- Third Year - Fall
(2, 5, 488),    -- ISAT B320
(2, 5, 668),    -- MGMT B371
(2, 5, 597),    -- ISAT B350

-- Third Year - Spring
(2, 6, 500),    -- ISAT B321
(2, 6, 858),    -- ISAT B416
(2, 6, 308),    -- ENGL B262

-- Fourth Year - Fall
(2, 7, 782),    -- ISAT B401
(2, 7, 950),    -- ISAT B437

-- Fourth Year - Spring
(2, 8, 1048),   -- ISAT B470
(2, 8, 1132);   -- ISAT B499


select *
from tempDegreePlans

SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
WHERE
    (s.SubjectAbrev = 'CSCI'
        AND c.CourseNumber IN (
            'B104', 'B150', 'B145', 'B102',
            'B146', 'B240', 'B280', 'B350',
            'B320', 'B416', 'B365', 'B422',
            'B466', 'B450', 'B469', 'B470'
        ))
    OR (s.SubjectAbrev = 'MATH'
        AND c.CourseNumber IN (
            'B115', 'B141', 'B142', 'B240'
        ))
    OR (s.SubjectAbrev = 'ENGL'
        AND c.CourseNumber IN (
            'B101', 'B102', 'B262'
        ))
    OR (s.SubjectAbrev = 'STAT'
        AND c.CourseNumber = 'B340')
ORDER BY s.SubjectAbrev, c.CourseNumber;

INSERT INTO tempDegreePlans (MajorID, SemesterNumber, CourseID)
VALUES
-- First Year - Fall
(1, 1, 52),     -- CSCI B104
(1, 1, 102),    -- MATH B115
(1, 1, 13),     -- ENGL B101

-- First Year - Spring
(1, 2, 134),    -- CSCI B150
(1, 2, 123),    -- MATH B141
(1, 2, 37),     -- ENGL B102

-- Second Year - Fall
(1, 3, 126),    -- CSCI B145
(1, 3, 124),    -- MATH B142
(1, 3, 36),     -- CSCI B102

-- Second Year - Spring
(1, 4, 129),    -- CSCI B146
(1, 4, 280),    -- MATH B240
(1, 4, 277),    -- CSCI B240
(1, 4, 321),    -- CSCI B280

-- Third Year - Fall
(1, 5, 595),    -- CSCI B350
(1, 5, 481),    -- CSCI B320
(1, 5, 571),    -- STAT B340

-- Third Year - Spring
(1, 6, 857),    -- CSCI B416
(1, 6, 654),    -- CSCI B365
(1, 6, 884),    -- CSCI B422
(1, 6, 308),    -- ENGL B262

-- Fourth Year - Fall
(1, 7, 1034),   -- CSCI B466
(1, 7, 986),    -- CSCI B450

-- Fourth Year - Spring
(1, 8, 1038),   -- CSCI B469
(1, 8, 1045);   -- CSCI B470


-- For the first semester, I've selected CSCI B104 from the three programming options. For semester 7, I've selected MATH B411 instead of MATH B451. We are going to have to add the ones
-- I didnt include to the elective list.
SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
WHERE
    (s.SubjectAbrev = 'MATH'
        AND c.CourseNumber IN (
            'B115', 'B141', 'B174', 'B142',
            'B230', 'B240', 'B242', 'B300',
            'B331', 'B401', 'B410', 'B450',
            'B411', 'B480'
        ))
    OR (s.SubjectAbrev = 'PHYS'
        AND c.CourseNumber IN ('B211', 'B211L'))
    OR (s.SubjectAbrev = 'STAT'
        AND c.CourseNumber = 'B340')
    OR (s.SubjectAbrev = 'CSCI'
        AND c.CourseNumber = 'B104')
    OR (s.SubjectAbrev = 'ENGL'
        AND c.CourseNumber IN ('B101', 'B102'))
ORDER BY s.SubjectAbrev, c.CourseNumber;

INSERT INTO tempDegreePlans (MajorID, SemesterNumber, CourseID)
VALUES
-- First Year - Fall
(3, 1, 13),     -- ENGL B101
(3, 1, 102),    -- MATH B115
(3, 1, 52),     -- CSCI B104

-- First Year - Spring
(3, 2, 37),     -- ENGL B102
(3, 2, 123),    -- MATH B141
(3, 2, 142),    -- MATH B174

-- Second Year - Fall
(3, 3, 124),    -- MATH B142
(3, 3, 220),    -- PHYS B211
(3, 3, 222),    -- PHYS B211L
(3, 3, 269),    -- MATH B230

-- Second Year - Spring
(3, 4, 280),    -- MATH B240
(3, 4, 283),    -- MATH B242
(3, 4, 357),    -- MATH B300

-- Third Year - Fall
(3, 5, 571),    -- STAT B340
(3, 5, 548),    -- MATH B331
(3, 5, 783),    -- MATH B401

-- Third Year - Spring
(3, 6, 834),    -- MATH B410
(3, 6, 992),    -- MATH B450

-- Fourth Year - Fall
(3, 7, 843),    -- MATH B411

-- Fourth Year - Spring
(3, 8, 1076);   -- MATH B480



-- Psych has many requirements that specify course categories rather than exact courses, going to have to address this. We are going to have to add the ones
-- I didnt include to the elective list.
SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
WHERE
    (s.SubjectAbrev = 'PSYC'
        AND c.CourseNumber IN (
            'B101', 'B200', 'B202', 'B311',
            'B321', 'B341', 'B302', 'B361', 'B494'
        ))
    OR (s.SubjectAbrev = 'MATH'
        AND c.CourseNumber = 'B101')
    OR (s.SubjectAbrev = 'COMM'
        AND c.CourseNumber = 'B140')
    OR (s.SubjectAbrev = 'UNIV'
        AND c.CourseNumber = 'B101')
    OR (s.SubjectAbrev = 'ENGL'
        AND c.CourseNumber IN ('B101', 'B102'))
ORDER BY s.SubjectAbrev, c.CourseNumber;
-- Psychology Degree Plan (MajorID = 4)

INSERT INTO tempDegreePlans (MajorID, SemesterNumber, CourseID)
VALUES
-- First Year - Fall
(4, 1, 13),     -- ENGL B101
(4, 1, 25),     -- PSYC B101
(4, 1, 29),     -- UNIV B101

-- First Year - Spring
(4, 2, 37),     -- ENGL B102
(4, 2, 20),     -- MATH B101

-- Second Year - Fall
(4, 3, 121),    -- COMM B140
(4, 3, 156),    -- PSYC B200
(4, 3, 441),    -- PSYC B311
(4, 3, 501),    -- PSYC B321

-- Second Year - Spring
(4, 4, 188),    -- PSYC B202
(4, 4, 576),    -- PSYC B341

-- Third Year - Fall
(4, 5, 384),    -- PSYC B302

-- Third Year - Spring
(4, 6, 642),    -- PSYC B361

-- Fourth Year - Fall
(4, 7, 1104);   -- PSYC B494



-- Semester number is the corresponding semester they take the course in, not the season.
select *
from tempDegreePlans

select *
from courses

select *
from majors
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------
DROP TABLE IF EXISTS tempElectiveRequirements;
GO


CREATE TABLE tempElectiveRequirements (
    MajorID INT NOT NULL,
    SemesterNumber INT NOT NULL,
    ElectiveType VARCHAR(50) NOT NULL,
    NumberRequired INT NOT NULL
)
GO

INSERT INTO tempElectiveRequirements
    (MajorID, SemesterNumber, ElectiveType, NumberRequired)
VALUES
    -- First Year - Fall
    (2, 1, 'General Education', 2),

    -- First Year - Spring
    (2, 2, 'General Education', 1),

    -- Second Year - Fall
    (2, 3, 'Natural Science Lab', 1),
    (2, 3, 'General Education', 1),

    -- Second Year - Spring
    (2, 4, 'Natural Science', 1),

    -- Third Year - Fall
    (2, 5, 'General Education', 1),
    (2, 5, 'ISAT/CSCI/Free Elective', 1),

    -- Third Year - Spring
    (2, 6, 'General Education', 1),
    (2, 6, 'ISAT/CSCI/Free Elective', 1),

    -- Fourth Year - Fall
    (2, 7, 'General Education', 1),
    (2, 7, 'ISAT/CSCI/Free Elective', 1),

    -- Fourth Year - Spring
    (2, 8, 'GE or ISAT/CSCI/Free', 1),
    (2, 8, 'ISAT/CSCI/Free Elective', 2);


INSERT INTO tempElectiveRequirements
    (MajorID, SemesterNumber, ElectiveType, NumberRequired)
VALUES
    -- First Year - Fall
    (1, 1, 'General Education', 2),

    -- First Year - Spring
    (1, 2, 'General Education', 2),

    -- Second Year - Fall
    (1, 3, 'General Education', 1),

    -- Third Year - Fall
    (1, 5, 'Natural Science Lab', 1),
    (1, 5, 'General Education', 1),

    -- Third Year - Spring
    (1, 6, 'Natural Science', 1),

    -- Fourth Year - Fall
    (1, 7, 'Advanced Free Elective', 2),
    (1, 7, 'General Education', 1),

    -- Fourth Year - Spring
    (1, 8, 'Advanced Free Elective', 1),
    (1, 8, 'GE or Free Elective', 1),
    (1, 8, 'Free Elective', 1);


INSERT INTO tempElectiveRequirements
    (MajorID, SemesterNumber, ElectiveType, NumberRequired)
VALUES
    -- First Year - Fall
    (3, 1, 'General Education', 2),

    -- First Year - Spring
    (3, 2, 'General Education', 2),

    -- Second Year - Fall
    (3, 3, 'General Education', 1),

    -- Second Year - Spring
    (3, 4, 'General Education', 2),

    -- Third Year - Fall
    (3, 5, 'General Education', 2),

    -- Third Year - Spring
    (3, 6, 'Upper-Level MATH', 1),
    (3, 6, 'General Education', 1),
    (3, 6, 'Free Elective', 1),

    -- Fourth Year - Fall
    (3, 7, 'Upper-Level MATH', 1),
    (3, 7, 'Free Elective', 3),

    -- Fourth Year - Spring
    (3, 8, 'Upper-Level MATH', 1),
    (3, 8, 'Free Elective', 3);

INSERT INTO tempElectiveRequirements
    (MajorID, SemesterNumber, ElectiveType, NumberRequired)
VALUES
    -- Freshman Year - Fall
    (4, 1, 'Foreign Language I', 1),
    (4, 1, 'Natural Science Lab', 1),

    -- Freshman Year - Spring
    (4, 2, 'Foreign Language II', 1),
    (4, 2, 'Natural Science', 1),
    (4, 2, 'Fine Arts or History', 1),

    -- Sophomore Year - Fall
    (4, 3, 'Fine Arts or History', 1),

    -- Sophomore Year - Spring
    (4, 4, 'PSYC Elective 204+', 1),
    (4, 4, 'Liberal Arts', 1),
    (4, 4, 'Global Citizenship or PSYC B380', 1),

    -- Junior Year - Fall
    (4, 5, 'PSYC Elective 204+', 1),
    (4, 5, 'Liberal Arts', 1),
    (4, 5, 'Cognate or Minor', 2),

    -- Junior Year - Spring
    (4, 6, 'PSYC Elective 400+', 1),
    (4, 6, 'Liberal Arts', 1),
    (4, 6, 'Cognate or Minor', 2),

    -- Senior Year - Fall
    (4, 7, 'PSYC Elective 400+', 1),
    (4, 7, 'General Elective/Cognate/Minor', 2),
    (4, 7, 'Psychology or General Elective', 1),

    -- Senior Year - Spring
    (4, 8, 'Psychology or General Elective', 5);




SELECT
    MajorID,
    COUNT(*) AS RequirementRows,
    SUM(NumberRequired) AS TotalElectiveSlots
FROM tempElectiveRequirements
GROUP BY MajorID
ORDER BY MajorID;
                                                                                    
select *
from tempElectiveRequirements

select *
from Majors

select *
from courses
inner join subjects
on courses.SubjectID = subjects.subjectid


DROP TABLE IF EXISTS tempElectivePool;
GO

CREATE TABLE tempElectivePool (
    ElectivePoolID INT IDENTITY(1,1) PRIMARY KEY,
    CourseID INT NOT NULL,
    ElectiveType VARCHAR(50) NOT NULL,

    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),

    UNIQUE (CourseID, ElectiveType)
);
GO

SELECT *
FROM Courses

INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(17, 'General Education'),   -- HIST B101
(25, 'General Education'),   -- PSYC B101
(27, 'General Education'),   -- SOCY B101
(109, 'General Education'),  -- GEOG B121
(121, 'General Education'),  -- COMM B140
(101, 'General Education');  -- HIST B115


select *
from tempElectivePool
SELECT *
FROM Courses

-- Check and see if these courses are available as sections
SELECT
    ep.CourseID,
    ep.ElectiveType,
    COUNT(DISTINCT cs.CourseSectionID) AS AvailableSections
FROM tempElectivePool ep
LEFT JOIN CourseSections cs
    ON ep.CourseID = cs.CourseID
GROUP BY ep.CourseID, ep.ElectiveType
ORDER BY ep.ElectiveType, ep.CourseID;


-- Looking for sections of electives that are available, if they are in the catalog but there are no sections the class might be no longer offered
SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    COUNT(DISTINCT cs.CourseSectionID) AS AvailableSections
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
INNER JOIN CourseSections cs
    ON c.CourseID = cs.CourseID
WHERE s.SubjectAbrev IN (
    'ARTH', 'HIST', 'PHIL',
    'ANTH', 'ENGL', 'GEOG'
)
AND c.MinCredits = 3
AND c.CourseNumber LIKE 'B1%'
GROUP BY
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits
ORDER BY s.SubjectAbrev, c.CourseNumber;




