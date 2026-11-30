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
-------------------------------------- DEGREE PLAN STUDY DONE -------------------------------------------------------------------------------------------------------------------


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
--------------------------------------- ELECTIVE REQUIREMENTS DONE ----------------------------------------------------------------------------------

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



-------------------------------------------- AFTER CHECKING BULLETIN FOR REQUIRED GE's ------------------------------------------------------------------------------------------------------

-- I added the bulletin to our courseStudies folder, and I figured out that b331 is in the bulletin but not in the degree plan? so I am just going to add it and remove
-- a cognate or minor from their degree plan(psych)
SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
WHERE s.SubjectAbrev = 'PSYC'
    AND c.CourseNumber = 'B331';

-- Add PSYC B331 to the Psychology degree plan
INSERT INTO tempDegreePlans
    (MajorID, SemesterNumber, CourseID)
VALUES
    (4, 5, 549);  -- PSYC B331 Social Psychology


-- This replaces a cognate or minor, so I am going to have to update the requirements table

select *
from tempElectiveRequirements

UPDATE tempElectiveRequirements
SET NumberRequired = 1
WHERE MajorID = 4
    AND SemesterNumber = 5
    AND ElectiveType = 'Cognate or Minor';

-- According to the official USCB Mathematics Bulletin, students must complete PHYS B211 and B211L plus one additional natural science course.

-- I am going to use the free elective slot in semester 6 to fufill it.
UPDATE tempElectiveRequirements
SET ElectiveType = 'Natural Science'
WHERE MajorID = 3
    AND SemesterNumber = 6
    AND ElectiveType = 'Free Elective';

select *
from tempElectiveRequirements


-- this is going to be awful to do, going through courses and each individual course matching them and adding to the elective pool, I still dont know how we are going to generate them but oml -----

select *
from courses
inner join subjects
on courses.SubjectID = subjects.subjectid
where SubjectAbrev = 'HIST' and CourseNumber = 'B116'

/* History Electives
    HIST B101, B102, B111, B112, B115, or B116 .................................................................3
*/


-- History Electives
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
    (17, 'History'),      -- HIST B101
    (40, 'History'),      -- HIST B102
    (84, 'History'),      -- HIST B111
    (95, 'History'),      -- HIST B112
    (101, 'History'),     -- HIST B115
    (103, 'History');     -- HIST B116

/*  Fine Arts Electives
    2
    Courses from: ARTH, ARTS, MUSC, or THEA. ENGL B180 also approved. One-hour credits in MUSC
    and THEA may not be used to fulfill this requirement.
*/ 

-- 105, 106, 180 (recommended from bulletin)
select *
from courses
inner join subjects
on courses.SubjectID = subjects.subjectid
where SubjectAbrev = 'ARTH' or SubjectAbrev = 'ENGL' 
order by SubjectAbrev

-- Fine Arts Electives
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
    (55, 'Fine Arts'),    -- ARTH B105
    (61, 'Fine Arts'),    -- ARTH B106
    (143, 'Fine Arts');   -- ENGL B180

/* Speech Electives
    COMM B140 or B201 ......................................................................................................3
*/

-- 140 recommended from bulletin
select *
from courses
inner join subjects
on courses.SubjectID = subjects.subjectid
where SubjectAbrev = 'COMM'

-- Speech Electives
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
    (121, 'Speech');      -- COMM B140



/*  Social/Behavioral Science
    3
    Courses from: ANTH, ECON, GEOG, GLST, LING, POLI, PSYC, and SOCY.
*/

-- ANTH B101, ANTH B102, PSYC B101, SOCY B101, GEOG B121(I am just picking the early classes, there are probably some other options but I dont know)
select *
from courses
inner join subjects
on courses.SubjectID = subjects.subjectid
where SubjectAbrev = 'ANTH' OR SubjectAbrev = 'PSYC' OR SubjectAbrev = 'SOCY' OR SubjectAbrev = 'GEOG'
order by SubjectAbrev, CourseID

-- Social/Behavioral Sciences
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(5, 'Social/Behavioral Sciences'),    -- ANTH B101
(32, 'Social/Behavioral Sciences'),   -- ANTH B102
(25, 'Social/Behavioral Sciences'),   -- PSYC B101
(27, 'Social/Behavioral Sciences'),   -- SOCY B101
(109, 'Social/Behavioral Sciences');  -- GEOG B121


/*  Liberal Arts Electives
    1
    Courses from the following disciplines: AFAM, ANTH, ARTH, ARTS, ECON, ENGL, FREN, GEOG, GERM,
    HIST, MUSC, PHIL, POLI, PSYC, RELG, SOCY, SPAN, COMM, THEA. IDST B260 may be used to fulfill
    this requirement. One-hour credits in MUSC and THEA may not be used to fulfill this requirement.
*/
-- ANTH B101, ANTH B102, ARTH B105, ARTH B106, ENGL B180, HIST B101, HIST B102, HIST B111, HIST B112, HIST B115, HIST B116(hist from history bulletin)
-- PHIL B102, PHIL B110, PHIL B111, PSYC B101, SOCY B101, GEOG B121, COMM B140
select *
from courses
inner join subjects
on courses.SubjectID = subjects.subjectid
where SubjectAbrev = 'ANTH' OR SubjectAbrev = 'ENGL' OR SubjectAbrev = 'HIST' 
      OR SubjectAbrev = 'PHIL' OR SubjectAbrev = 'PSYC' OR SubjectAbrev = 'SOCY' OR SubjectAbrev = 'GEOG' OR SubjectAbrev = 'COMM'
order by SubjectAbrev, CourseID

-- Liberal Arts Electives
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(5, 'Liberal Arts'),      -- ANTH B101
(32, 'Liberal Arts'),     -- ANTH B102
(55, 'Liberal Arts'),     -- ARTH B105
(61, 'Liberal Arts'),     -- ARTH B106
(143, 'Liberal Arts'),    -- ENGL B180
(17, 'Liberal Arts'),     -- HIST B101
(40, 'Liberal Arts'),     -- HIST B102
(84, 'Liberal Arts'),     -- HIST B111
(95, 'Liberal Arts'),     -- HIST B112
(101, 'Liberal Arts'),    -- HIST B115
(103, 'Liberal Arts'),    -- HIST B116
(45, 'Liberal Arts'),     -- PHIL B102
(76, 'Liberal Arts'),     -- PHIL B110
(87, 'Liberal Arts'),     -- PHIL B111
(25, 'Liberal Arts'),     -- PSYC B101
(27, 'Liberal Arts'),     -- SOCY B101
(109, 'Liberal Arts'),    -- GEOG B121
(121, 'Liberal Arts');    -- COMM B140

/* Global Citizenship
    The following courses have been approved for this requirement: ANTH B102, ANTH B312,
    ANTH B317, ANTH B351, ANTH B352, ANTH B452, COMM B285, EDCI B322, ENGL B270,
    ENGL B291, ENGL B441, GEOG B121, GLST B301, GLST B398, HIST B109, HIST B115, HIST
    B116, HRTM B360, NURS B330, PSYC B380, PUBH B300, PUBH B324, RELG B203, SOCY B315
    and SPAN B380. Non-equivalent transfer credits may be evaluated for approval on a case
    by case basis by the Director of General Education.
*/

select *
from courses
inner join subjects
on courses.SubjectID = subjects.subjectid
where SubjectAbrev = 'ANTH' OR SubjectAbrev = 'GEOG' OR SubjectAbrev = 'HIST' 
order by CourseID

-- Global Citizenship Electives
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(32, 'Global Citizenship'),   -- ANTH B102
(109, 'Global Citizenship'),  -- GEOG B121
(69, 'Global Citizenship'),   -- HIST B109
(101, 'Global Citizenship'),  -- HIST B115
(103, 'Global Citizenship');  -- HIST B116


/* REACH Act “Founding Documents”
    The following courses, as taught at USCB, have been approved for this requirement: HIST B111, HIST
    B430, HIST B442, HIST B469, AFAM B201, POLI B201. 
*/

-- REACH Act Electives
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(84, 'REACH Act');    -- HIST B111


-- Checking natural sciences offered in sections(non labs seperated via credits because you know labs will only have 1 credit)
SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.MaxCredits,
    COUNT(DISTINCT cs.CourseSectionID) AS AvailableSections
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
INNER JOIN CourseSections cs
    ON c.CourseID = cs.CourseID
WHERE s.SubjectAbrev IN (
    'ASTR', 'BIOL', 'CHEM', 'MSCI', 'PHYS'
)
AND c.MinCredits BETWEEN 3 AND 4
GROUP BY
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.MaxCredits
ORDER BY
    s.SubjectAbrev,
    c.CourseNumber
-- Checks to see which course has a lab(ends in L on the course number), I also wanted to see B101 B102 B110 B120 B200 B210 B215 because I think those are
-- the best choices for electives for our mock students.
SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.CourseDescription,
    COUNT(DISTINCT cs.CourseSectionID) AS AvailableSections
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
LEFT JOIN CourseSections cs
    ON c.CourseID = cs.CourseID
WHERE s.SubjectAbrev IN (
    'ASTR', 'BIOL', 'CHEM', 'MSCI', 'PHYS'
)
AND (
    c.CourseNumber LIKE '%L'
    OR c.CourseNumber IN (
        'B101', 'B102', 'B110', 'B120',
        'B200', 'B210', 'B215'
    )
)
GROUP BY
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.CourseDescription
ORDER BY
    s.SubjectAbrev,
    c.CourseNumber;

-- BIOL B101, BIOL B102, BIOL B110, MSCI B210, CHEM B109, CHEM B111, are integrated labs, they are full 4 credits

-- BIOL B120 + B120L, BIOL B200 + B200L, PHYS B101 + B101L, ASTR B111 + B111L, MSCI B215 + B215L, 3 credits with a seperate lab class

-- ANTH B101, BIOL B120, BIOL B200, PHYS B101, ASTR B111, can be taken as additional natural science


----------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Ending off here 11/28/2026, its 8pm and I cannot think clearly enough atm. Next thing to be completed is to insert these somehow.

-- Natural Science Lab Electives, these are integrated labs
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(9, 'Natural Science Lab'),    -- BIOL B101
(34, 'Natural Science Lab'),   -- BIOL B102
(71, 'Natural Science Lab'),   -- BIOL B110
(209, 'Natural Science Lab'),  -- MSCI B210
(68, 'Natural Science Lab'),   -- CHEM B109
(82, 'Natural Science Lab');   -- CHEM B111


-- Natural Science Electives, these are non lab natural sciences
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(5, 'Natural Science'),    -- ANTH B101
(107, 'Natural Science'),  -- BIOL B120
(151, 'Natural Science'),  -- BIOL B200
(24, 'Natural Science'),   -- PHYS B101
(81, 'Natural Science');   -- ASTR B111


-- Foreign Languages
SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.CourseDescription,
    COUNT(DISTINCT cs.CourseSectionID) AS AvailableSections
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
LEFT JOIN CourseSections cs
    ON c.CourseID = cs.CourseID
WHERE s.SubjectAbrev IN (
    'SPAN', 'FREN', 'GERM'
)
AND c.CourseNumber IN (
    'B101', 'B102',
    'B109', 'B110',
    'B121', 'B122'
)
GROUP BY
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.CourseDescription
ORDER BY
    s.SubjectAbrev,
    c.CourseNumber;

-- FREN B101 and B102, GERM B101 and B102, SPAN B101 and B102
-- Foreign Language I
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(15, 'Foreign Language I'),  -- FREN B101
(16, 'Foreign Language I'),  -- GERM B101
(28, 'Foreign Language I');  -- SPAN B101

-- Foreign Language II
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
    (38, 'Foreign Language II'), -- FREN B102
    (39, 'Foreign Language II'), -- GERM B102
    (47, 'Foreign Language II'); -- SPAN B102

-- Math
SELECT SubjectAbrev, CourseNumber, CourseID, MinCredits, CourseDescription
from Courses
inner join Subjects
on Courses.SubjectID = Subjects.SubjectID
WHERE SubjectAbrev = 'MATH' AND CourseNumber LIKE 'B4%'

SELECT SubjectAbrev, CourseNumber, CourseID, MinCredits, CourseDescription
from Courses
inner join Subjects
on Courses.SubjectID = Subjects.SubjectID
WHERE SubjectAbrev = 'MATH' AND CourseNumber LIKE 'B3%'
-- B300, B331, B401, B411, B451, B480, B450, B410 are in the degree plan already

-- I think B427, B452, B419, B421, B460 are good for the elective pool

-- Potential Upper-Level MATH Electives
SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.CourseDescription,
    COUNT(DISTINCT cs.CourseSectionID) AS AvailableSections,
    c.PrereqCoreqDescription
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
LEFT JOIN CourseSections cs
    ON c.CourseID = cs.CourseID
WHERE c.CourseID IN (
    868,    -- MATH B419
    883,    -- MATH B421
    909,    -- MATH B427
    1004,   -- MATH B452
    1014    -- MATH B460
)
GROUP BY
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.CourseDescription,
    c.PrereqCoreqDescription
ORDER BY c.CourseNumber;

-- Think these work considering the prereqs as well. Most of these classes get covered early in the degree plan

-- Upper-Level MATH Electives
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(868, 'Upper-Level MATH'),   -- MATH B419
(883, 'Upper-Level MATH'),   -- MATH B421
(909, 'Upper-Level MATH'),   -- MATH B427
(1004, 'Upper-Level MATH'),  -- MATH B452
(1014, 'Upper-Level MATH');  -- MATH B460

-- Psych upper level
SELECT SubjectAbrev, CourseNumber, CourseID, MinCredits, CourseDescription
from Courses
inner join Subjects
on Courses.SubjectID = Subjects.SubjectID
WHERE SubjectAbrev = 'PSYC' AND CourseNumber LIKE 'B2%'

SELECT SubjectAbrev, CourseNumber, CourseID, MinCredits, CourseDescription
from Courses
inner join Subjects
on Courses.SubjectID = Subjects.SubjectID
WHERE SubjectAbrev = 'PSYC' AND CourseNumber LIKE 'B4%'
-- 209, 201, 212, 214, 216, 218, 220, 224, 229, 401, 403, 404, 406, 409, 411, 413, 415, 418, 425, 441, 451, 462, 465 are all options

-- Check Psychology elective candidates
SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.PrereqCoreqDescription,
    COUNT(DISTINCT cs.CourseSectionID) AS AvailableSections
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
LEFT JOIN CourseSections cs
    ON c.CourseID = cs.CourseID
WHERE c.CourseID IN (
    -- PSYC Elective 204+
    200, 210, 228, 230, 238,
    240, 246, 259, 265,

    -- PSYC Elective 400+
    786, 800, 806, 819, 827,
    845, 850, 855, 864, 898,
    969, 1001, 1024, 1033
)
GROUP BY
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.PrereqCoreqDescription
ORDER BY c.CourseNumber;


-- Can choose from a LOT here, 209 doesnt have a section so I think its safe to exclude

-- for semesters 4 and 5: 210, 212, 214, 216, 218, 220, 224, 229 are all candidates

-- for semesters 6 and 7: 401, 406, 409, 411, 413, 415, 418, 425, 441, 451, 462, 465 are all candidates

-- please save me lord

-- Psychology Electives (204+)
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(210, 'PSYC Elective 204+'),  -- PSYC B210
(228, 'PSYC Elective 204+'),  -- PSYC B212
(230, 'PSYC Elective 204+'),  -- PSYC B214
(238, 'PSYC Elective 204+'),  -- PSYC B216
(240, 'PSYC Elective 204+'),  -- PSYC B218
(246, 'PSYC Elective 204+'),  -- PSYC B220
(259, 'PSYC Elective 204+'),  -- PSYC B224
(265, 'PSYC Elective 204+');  -- PSYC B229

-- Psychology Electives (400+)
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(786, 'PSYC Elective 400+'),   -- PSYC B401
(819, 'PSYC Elective 400+'),   -- PSYC B406
(827, 'PSYC Elective 400+'),   -- PSYC B409
(845, 'PSYC Elective 400+'),   -- PSYC B411
(850, 'PSYC Elective 400+'),   -- PSYC B413
(855, 'PSYC Elective 400+'),   -- PSYC B415
(864, 'PSYC Elective 400+'),   -- PSYC B418
(898, 'PSYC Elective 400+'),   -- PSYC B425
(969, 'PSYC Elective 400+'),   -- PSYC B441
(1001, 'PSYC Elective 400+'),  -- PSYC B451
(1024, 'PSYC Elective 400+'),  -- PSYC B462
(1033, 'PSYC Elective 400+');  -- PSYC B465


SELECT
    ElectiveType,
    COUNT(*) AS AvailableCourses
FROM tempElectivePool
WHERE ElectiveType IN (
    'PSYC Elective 204+',
    'PSYC Elective 400+'
)
GROUP BY ElectiveType;


------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Advanced Electives for CSCI

/* According to the degree plan:
    * The “advanced free elective” requirement of the B.S. CSCI major constitutes a minimum of 9 credit hours in advanced-level (normally 200+ level) courses on any topic. These courses
are intended to support the coursework in the major and may be drawn from one or more departments, depending on the student’s individual interests and career plans as determined in
consultation and collaboration with the student’s major advisor. 
*/ 
-- I am doing ISAT, CSCI, and MATH courses because they will have prior experience in these classes and it just makes more sense for them to take it as this requirement.
SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.PrereqCoreqDescription,
    COUNT(DISTINCT cs.CourseSectionID) AS AvailableSections
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
LEFT JOIN CourseSections cs
    ON c.CourseID = cs.CourseID
WHERE s.SubjectAbrev IN (
    'CSCI', 'ISAT', 'MATH', 'STAT'
)
GROUP BY
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.PrereqCoreqDescription
HAVING COUNT(DISTINCT cs.CourseSectionID) > 0
ORDER BY
    s.SubjectAbrev,
    c.CourseNumber;

-- CSCI: 201, 202, 211, 250, 255, 317, 321(not required by csci but 320 is? crazy), rest are too many requirements
-- ISAT: 207, 420, these ones are annoying because CSCI and ISAT overlap a crazy amount, and some of them might have the same course number so I just added 2 only
-- MATH: 230, 242, 401, 419, 421, 452                           
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
-- These all need to be rechecked again, its very annoying looking at prereqs then looking back at degree plans then looking at prereqs, I could've made an mistake easily.
-- here we go...

-- Advanced Free Electives (Computational Science)
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(163, 'Advanced Free Elective'),  -- CSCI B201
(181, 'Advanced Free Elective'),  -- CSCI B202
(215, 'Advanced Free Elective'),  -- CSCI B211
(293, 'Advanced Free Elective'),  -- CSCI B250
(301, 'Advanced Free Elective'),  -- CSCI B255
(496, 'Advanced Free Elective'),  -- CSCI B321
(197, 'Advanced Free Elective'),  -- ISAT B207
(875, 'Advanced Free Elective'),  -- ISAT B420
(269, 'Advanced Free Elective'),  -- MATH B230 ------------------------ DROP 
(283, 'Advanced Free Elective'),  -- MATH B242 ------------------------ DROP
(783, 'Advanced Free Elective'),  -- MATH B401
(868, 'Advanced Free Elective'),  -- MATH B419
(883, 'Advanced Free Elective'),  -- MATH B421
(1004, 'Advanced Free Elective'), -- MATH B452
(281, 'Advanced Free Elective'); -- STAT B240 ----------------------- DROP

-- ISAT/CSCI/Free Elective ------------------------------------------------------------------------------------------------------------------------------------------------


-- Reused a lot from the CSCI advanced free electives, they are very similar
-- Potential ISAT/CSCI Electives
SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.PrereqCoreqDescription,
    COUNT(DISTINCT cs.CourseSectionID) AS AvailableSections
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
LEFT JOIN CourseSections cs
    ON c.CourseID = cs.CourseID
WHERE c.CourseID IN (
    163,  -- CSCI B201
    181,  -- CSCI B202
    215,  -- CSCI B211
    293,  -- CSCI B250
    301,  -- CSCI B255
    469,  -- CSCI B317
    471,  -- ISAT B317
    474,  -- ISAT B318
    269,  -- MATH B230
    283,  -- MATH B242
    783,  -- MATH B401
    883   -- MATH B421
)
GROUP BY
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.PrereqCoreqDescription
ORDER BY
    s.SubjectAbrev,
    c.CourseNumber;

-- Big problem here is that these require a lot of prereqs, 202 looks okay, 250 is okay, 255 looks fine, 317 is okay, 318, is okay, 230 is okay, 401 is okay, 421 is good
-- This will be what I use

-- ISAT/CSCI/Free Electives
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(181, 'ISAT/CSCI/Free Elective'),  -- CSCI B202
(293, 'ISAT/CSCI/Free Elective'),  -- CSCI B250
(301, 'ISAT/CSCI/Free Elective'),  -- CSCI B255
(471, 'ISAT/CSCI/Free Elective'),  -- ISAT B317
(474, 'ISAT/CSCI/Free Elective'),  -- ISAT B318
(269, 'ISAT/CSCI/Free Elective'),  -- MATH B230
(783, 'ISAT/CSCI/Free Elective'),  -- MATH B401
(883, 'ISAT/CSCI/Free Elective');  -- MATH B421


-- Free Electives
-- we can reuse courses here, this will just select from every subject and change their elective type to free elective as these can all be used 
-- to generate.

INSERT INTO tempElectivePool (CourseID, ElectiveType)
SELECT DISTINCT
    ep.CourseID,
    'Free Elective'
FROM tempElectivePool ep
INNER JOIN Courses c
    ON ep.CourseID = c.CourseID
WHERE ep.ElectiveType IN (
    'History',
    'Fine Arts',
    'Speech',
    'Social/Behavioral Sciences',
    'Liberal Arts',
    'Natural Science',
    'Advanced Free Elective',
    'ISAT/CSCI/Free Elective',
    'Upper-Level MATH',
    'PSYC Elective 204+',
    'PSYC Elective 400+'
)
AND c.MinCredits >= 3
AND NOT EXISTS (
    SELECT 1
    FROM tempElectivePool existing
    WHERE existing.CourseID = ep.CourseID
        AND existing.ElectiveType = 'Free Elective'
);

SELECT
    ElectiveType,
    COUNT(*) AS AvailableCourses
FROM tempElectivePool
WHERE ElectiveType = 'Free Elective'
GROUP BY ElectiveType;

-- Next is the psychology cognate and minor
-- idk how im gonna do this tbh, I think I just start with majors that I think they would minor in and just make our mock students only minor in those?
-- ill start with anthropology https://www.uscb.edu/registrar/programs_of_study/pdfs/2026_2027Minors.pdf

-- Potential Anthropology Cognate Courses
SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.PrereqCoreqDescription,
    COUNT(DISTINCT cs.CourseSectionID) AS AvailableSections
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
LEFT JOIN CourseSections cs
    ON c.CourseID = cs.CourseID
WHERE s.SubjectAbrev = 'ANTH'
    AND c.MinCredits = 3
GROUP BY
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.PrereqCoreqDescription
HAVING COUNT(DISTINCT cs.CourseSectionID) > 0
ORDER BY c.CourseNumber;

-- only exclude 399 and 490

-- Potential Anthropology Cognate Courses
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(5, 'ANTH Cognate'),      -- ANTH B101
(32, 'ANTH Cognate'),     -- ANTH B102
(443, 'ANTH Cognate'),    -- ANTH B312
(475, 'ANTH Cognate'),    -- ANTH B319
(604, 'ANTH Cognate'),    -- ANTH B351
(609, 'ANTH Cognate'),    -- ANTH B352
(1002, 'ANTH Cognate');   -- ANTH B452



-- ahh made mistake, so the classes have to be advanced according to this:
/*
        IV. Cognate (12) or Minor (18) (each with a grade of “C” or higher) ................................................ 12-18
    The cognate is a minimum of 12 hours in advanced-level courses related to, but outside, the major. It is
    intended to support the course work in the major. Cognate courses may be drawn from one or more
    departments, depending on the individual interests and requirements of the student as judged by the
    departmental advisor. A cognate differs from a minor in that the courses must be above prerequisite level
    and may be distributed over more than one subject area. Completion of any Certificate may also fulfill the
    cognate requirement. 
*/
DELETE FROM tempElectivePool
WHERE ElectiveType = 'ANTH Cognate'
    AND CourseID IN (5, 32);

-- These 5 courses look fine for cognate anthroplogy
SELECT
    ep.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    ep.ElectiveType
FROM tempElectivePool ep
INNER JOIN Courses c
    ON ep.CourseID = c.CourseID
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
WHERE ep.ElectiveType = 'ANTH Cognate'
ORDER BY c.CourseNumber;
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- I am done for now 11/29/2026

-- 


SELECT TOP 1
    cs.CourseSectionID,
    cs.CourseID
FROM tempElectivePool ep
INNER JOIN CourseSections cs
    ON ep.CourseID = cs.CourseID
WHERE ep.ElectiveType = 'Natural Science Lab'
    AND cs.AcademicPeriodID = 33 -- Fall 2024
ORDER BY NEWID();
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
/* Sources for Randomization and Generating

https://learn.microsoft.com/en-us/sql/t-sql/functions/newid-transact-sql?view=sql-server-ver17

https://learn.microsoft.com/en-us/sql/t-sql/functions/rand-transact-sql?view=sql-server-ver16

https://learn.microsoft.com/en-us/sql/t-sql/functions/row-number-transact-sql?view=sql-server-ver17 */


--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.PrereqCoreqDescription,
    COUNT(DISTINCT cs.CourseSectionID) AS AvailableSections
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
LEFT JOIN CourseSections cs
    ON c.CourseID = cs.CourseID
WHERE s.SubjectAbrev = 'SOCY'
    AND c.MinCredits = 3
GROUP BY
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.PrereqCoreqDescription
HAVING COUNT(DISTINCT cs.CourseSectionID) > 0
ORDER BY c.CourseNumber;
 -- 301, 303, 305, 309, 313, 315, 320, 323, 325, 340, 341, 349, 353, 355, 360 are the ones I choose

 -- Sociology Cognate Electives
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
(373, 'SOCY Cognate'),  -- SOCY B301
(397, 'SOCY Cognate'),  -- SOCY B303
(406, 'SOCY Cognate'),  -- SOCY B305
(416, 'SOCY Cognate'),  -- SOCY B309
(452, 'SOCY Cognate'),  -- SOCY B313
(462, 'SOCY Cognate'),  -- SOCY B315
(492, 'SOCY Cognate'),  -- SOCY B320
(511, 'SOCY Cognate'),  -- SOCY B323
(521, 'SOCY Cognate'),  -- SOCY B325
(570, 'SOCY Cognate'),  -- SOCY B340
(577, 'SOCY Cognate'),  -- SOCY B341
(592, 'SOCY Cognate'),  -- SOCY B349
(617, 'SOCY Cognate'),  -- SOCY B353
(625, 'SOCY Cognate'),  -- SOCY B355
(640, 'SOCY Cognate');  -- SOCY B360





SELECT
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.PrereqCoreqDescription,
    COUNT(DISTINCT cs.CourseSectionID) AS AvailableSections
FROM Courses c
INNER JOIN Subjects s
    ON c.SubjectID = s.SubjectID
LEFT JOIN CourseSections cs
    ON c.CourseID = cs.CourseID
WHERE s.SubjectAbrev = 'COMM'
    AND c.MinCredits = 3
GROUP BY
    c.CourseID,
    s.SubjectAbrev,
    c.CourseNumber,
    c.MinCredits,
    c.PrereqCoreqDescription
HAVING COUNT(DISTINCT cs.CourseSectionID) > 0
ORDER BY c.CourseNumber;

-- 305, 306, 307, 308, 325, 342, 345, 350, 390, 398, 400 , 402, 450 is what I chose with next to no prereqs

-- Communication Studies Cognate
INSERT INTO tempElectivePool (CourseID, ElectiveType)
VALUES
    (401, 'COMM Cognate'),  -- COMM B305
    (407, 'COMM Cognate'),  -- COMM B306
    (409, 'COMM Cognate'),  -- COMM B307
    (412, 'COMM Cognate'),  -- COMM B308
    (517, 'COMM Cognate'),  -- COMM B325
    (579, 'COMM Cognate'),  -- COMM B342
    (586, 'COMM Cognate'),  -- COMM B345
    (594, 'COMM Cognate'),  -- COMM B350
    (709, 'COMM Cognate'),  -- COMM B390
    (731, 'COMM Cognate'),  -- COMM B398
    (767, 'COMM Cognate'),  -- COMM B400
    (790, 'COMM Cognate'),  -- COMM B402
    (985, 'COMM Cognate');  -- COMM B450


----------------------------------------------------------------- POOLS ARE DONE -----------------------------------------------------------------------------------------------------------

-- Now we need to fix requirements, since I used the degree plan originally, we gotta change it to the requirement of the bulletin.

SELECT *
from tempElectiveRequirements
WHERE MajorID = 2

select *
from Majors

-- ISAT degree plan does not cover:
-- Speech
-- Liberal Arts
-- Foreign Languages
-- Global Citizenship and Multicultural Understanding
-- REACH act

select *
from tempElectivePool
inner join courses
on tempElectivePool.CourseID = courses.CourseID

-- ISAT General Education Requirements (MajorID = 2)

-- Remove generic General Education slots
DELETE FROM tempElectiveRequirements
WHERE MajorID = 2
    AND ElectiveType = 'General Education';

-- Replace one flexible semester 8 slot
DELETE FROM tempElectiveRequirements
WHERE MajorID = 2
    AND SemesterNumber = 8
    AND ElectiveType = 'GE or ISAT/CSCI/Free';

-- Insert specific requirements
INSERT INTO tempElectiveRequirements
    (MajorID, SemesterNumber, ElectiveType, NumberRequired)
VALUES
    (2, 1, 'History', 1),
    (2, 1, 'Foreign Language I', 1),
    (2, 2, 'Foreign Language II', 1),
    (2, 3, 'Fine Arts', 1),
    (2, 5, 'Speech', 1),
    (2, 6, 'Social/Behavioral Sciences', 1),
    (2, 7, 'Liberal Arts', 1),
    (2, 8, 'Liberal Arts', 1);

SELECT *
from tempElectiveRequirements
WHERE MajorID = 1

-- CSCI degree plan does not cover:
-- Speech
-- Liberal Arts
-- Foreign Languages
-- Global Citizenship and Multicultural Understanding
-- REACH act


-- Computational Science General Education (MajorID = 1)

DELETE FROM tempElectiveRequirements
WHERE MajorID = 1
    AND ElectiveType = 'General Education';

DELETE FROM tempElectiveRequirements
WHERE MajorID = 1
    AND SemesterNumber = 8
    AND ElectiveType = 'GE or Free Elective';

INSERT INTO tempElectiveRequirements
    (MajorID, SemesterNumber, ElectiveType, NumberRequired)
VALUES
(1, 1, 'History', 1),
(1, 1, 'Foreign Language I', 1),

(1, 2, 'Foreign Language II', 1),
(1, 2, 'Fine Arts', 1),

(1, 3, 'Speech', 1),

(1, 5, 'Social/Behavioral Sciences', 1),

(1, 7, 'Liberal Arts', 1),

(1, 8, 'Liberal Arts', 1);

SELECT
    SemesterNumber,
    ElectiveType,
    NumberRequired
FROM tempElectiveRequirements
WHERE MajorID = 1
ORDER BY SemesterNumber, ElectiveType;


SELECT *
from tempElectiveRequirements
WHERE MajorID = 3


-- Mathematics General Education Requirements (MajorID = 3)

DELETE FROM tempElectiveRequirements
WHERE MajorID = 3
    AND ElectiveType = 'General Education';

INSERT INTO tempElectiveRequirements
    (MajorID, SemesterNumber, ElectiveType, NumberRequired)
VALUES
    (3, 1, 'History', 1),
    (3, 1, 'Foreign Language I', 1),

    (3, 2, 'Foreign Language II', 1),
    (3, 2, 'Fine Arts', 1),

    (3, 3, 'Speech', 1),

    (3, 4, 'Social/Behavioral Sciences', 1),
    (3, 4, 'Liberal Arts', 1),

    (3, 5, 'Liberal Arts', 1),
    (3, 5, 'Free Elective', 1),

    (3, 6, 'Free Elective', 1);

SELECT
    SemesterNumber,
    ElectiveType,
    NumberRequired
FROM tempElectiveRequirements
WHERE MajorID = 3
ORDER BY SemesterNumber, ElectiveType;


SELECT *
from tempElectiveRequirements
WHERE MajorID = 4

-- Psychology General Education adjustments (MajorID = 4)

-- Separate History and Fine Arts
UPDATE tempElectiveRequirements
SET ElectiveType = 'History'
WHERE MajorID = 4
    AND SemesterNumber = 2
    AND ElectiveType = 'Fine Arts or History';

UPDATE tempElectiveRequirements
SET ElectiveType = 'Fine Arts'
WHERE MajorID = 4
    AND SemesterNumber = 3
    AND ElectiveType = 'Fine Arts or History';

-- PSYC B101 already fulfills 3 Liberal Arts elective credits.
-- Keep one additional Liberal Arts course.
-- Make the other two slots flexible.
UPDATE tempElectiveRequirements
SET ElectiveType = 'Free Elective'
WHERE MajorID = 4
    AND SemesterNumber IN (5, 6)
    AND ElectiveType = 'Liberal Arts';

-- Explicit Global Citizenship requirement
UPDATE tempElectiveRequirements
SET ElectiveType = 'Global Citizenship'
WHERE MajorID = 4
    AND SemesterNumber = 4
    AND ElectiveType = 'Global Citizenship or PSYC B380';


    SELECT
    SemesterNumber,
    ElectiveType,
    NumberRequired
FROM tempElectiveRequirements
WHERE MajorID = 4
ORDER BY SemesterNumber, ElectiveType;

-- REACH Act is very annoying, when we start enrolling if they are taking B111 REACH gets satisfied
-- if they arent, then we need to use a Free Elective slot to assign a reach-approved course.
----------------------------------------------------------------------------------------------------------------------

-- we need to verify that every required elective category has available courses
-- so when we match them we are able to
WITH RequirementCounts AS (
    SELECT
        MajorID,
        ElectiveType,
        SUM(NumberRequired) AS NumberRequired
    FROM tempElectiveRequirements
    GROUP BY MajorID, ElectiveType
), -- Adds the number required of each elective type via the bulletin
PoolCounts AS (
    SELECT
        ElectiveType,
        COUNT(DISTINCT CourseID) AS AvailableCourses
    FROM tempElectivePool
    GROUP BY ElectiveType
) -- Gets the count of the number of available courses in that elective type
SELECT
    r.MajorID,
    r.ElectiveType,
    r.NumberRequired,
    ISNULL(p.AvailableCourses, 0) AS AvailableCourses -- this ISNULL is for the psych courses that are "subject cognate"
FROM RequirementCounts r
LEFT JOIN PoolCounts p
    ON r.ElectiveType = p.ElectiveType
ORDER BY
    r.MajorID,
    r.ElectiveType;

-- Psych has 0 for available courses because I labeled them as "Subject Cognate", we need to handle those individually


-- Enrollment staging table

DROP TABLE IF EXISTS tempStudentCourseSelections;
GO

CREATE TABLE tempStudentCourseSelections (
    StudentID INT NOT NULL,
    SemesterNumber INT NOT NULL,
    CourseID INT NOT NULL,
    RequirementType VARCHAR(50) NOT NULL,

    PRIMARY KEY (StudentID, SemesterNumber, CourseID)
);
GO


-- The problem here is that the tempDegreePlans tells us which class should be taken in each semester, but since we have various years of students(first, second, third) you have to
-- map each student to the academic period they take/took the class, I think we need another table here for that. We can probably do something different, but another table organizes it nicely.

DROP TABLE IF EXISTS tempStudentSemesters;
GO

CREATE TABLE tempStudentSemesters (
    StudentID INT NOT NULL,
    AcademicPeriodID INT NOT NULL,
    SemesterNumber INT NOT NULL,
    MajorID INT NOT NULL,

    PRIMARY KEY (StudentID, AcademicPeriodID)
);
GO


select *
from SeasonKeys


SELECT
    AcademicPeriodID,
    AcademicYear,
    SeasonID
FROM AcademicPeriods
ORDER BY
    AcademicYear,
    CASE SeasonID
        WHEN 1 THEN 1  -- Spring
        WHEN 5 THEN 2  -- Summer
        WHEN 8 THEN 3  -- Fall
    END;
-- This gives us the correct chronological ordering starting at fall 2013 and in order to 2027, fall -> spring -> summer

WITH OrderedPeriods AS (
    SELECT
        AcademicPeriodID,
        AcademicYear,
        SeasonID,
        AcademicYear * 10 +
            CASE SeasonID
                WHEN 1 THEN 1  -- Spring
                WHEN 5 THEN 2  -- Summer
                WHEN 8 THEN 3  -- Fall
            END AS PeriodOrder -- creates a number called PeriodOrder that makes it explicit which order the academic period occurs
                               -- this number is the year * 10 + the corresponding season key
                               -- we do not use a primary key here, because academicperiodid is not in chronological order, but period order is.
    FROM AcademicPeriods
),
StudentPeriods AS (
    SELECT
        s.PersonID AS StudentID,
        ap.AcademicPeriodID,
        ap.PeriodOrder,
        ROW_NUMBER() OVER (
            PARTITION BY s.PersonID -- This is numbering in sequential order from the first semester the
                                    -- student has enrolled in, this is EXTREMELY useful to find
                                    -- the corresponding semester they should take the class in
                                    -- via the degree plan.
            ORDER BY ap.PeriodOrder
        ) AS SemesterNumber
    FROM Students s
    INNER JOIN OrderedPeriods startAP
        ON s.StartAcademicPeriodID = startAP.AcademicPeriodID -- Matches the start academicperiodid in students to the corresponding academicperiod with the unique chronological PeriodOrder identifier
    LEFT JOIN OrderedPeriods endAP                            --  Matches the end academicperiodid in students to the corresponding academicperiod with the unique chronological PeriodOrder identifier
        ON s.EndAcademicPeriodID = endAP.AcademicPeriodID
    INNER JOIN OrderedPeriods ap
        ON ap.PeriodOrder >= startAP.PeriodOrder -- This checks for when the student started via the PeriodOrder identifier, this will get its starting period and every PeriodOrder identifier
        AND (
            endAP.AcademicPeriodID IS NULL -- the student has no end academicperiod, so they are still enrolled
            OR ap.PeriodOrder <= endAP.PeriodOrder -- this finishes the range, the startAP looks for when the student starts, endAP looks for when the student ends.
        )
    WHERE ap.SeasonID IN (1, 8) -- we only want spring and fall semesters
)
INSERT INTO tempStudentSemesters
    (StudentID, AcademicPeriodID, SemesterNumber, MajorID)
SELECT
    sp.StudentID,
    sp.AcademicPeriodID,
    sp.SemesterNumber,
    pm.MajorID
FROM StudentPeriods sp
CROSS APPLY ( -- this cross apply grabs a individual student and student's major, then joins on when they started their major, and joins on when they ended their major.
    SELECT TOP (1)
        p.MajorID
    FROM PersonMajors p
    INNER JOIN OrderedPeriods majorStart
        ON p.StartAcademicPeriodID = majorStart.AcademicPeriodID
    LEFT JOIN OrderedPeriods majorEnd
        ON p.EndAcademicPeriodID = majorEnd.AcademicPeriodID
    WHERE p.PersonID = sp.StudentID
        AND majorStart.PeriodOrder <= sp.PeriodOrder
        AND (
            majorEnd.AcademicPeriodID IS NULL
            OR majorEnd.PeriodOrder >= sp.PeriodOrder
        )
    ORDER BY majorStart.PeriodOrder DESC, p.PersonMajorID DESC
) pm
WHERE sp.SemesterNumber <= 8;


select *
from tempStudentSemesters


INSERT INTO tempStudentCourseSelections
    (StudentID, SemesterNumber, CourseID, RequirementType)
SELECT
    ss.StudentID,
    ss.SemesterNumber,
    dp.CourseID,
    'Required'
FROM tempStudentSemesters ss
INNER JOIN tempDegreePlans dp
    ON ss.MajorID = dp.MajorID
    AND ss.SemesterNumber = dp.SemesterNumber
WHERE NOT EXISTS ( -- prevents assigning the same course to one student more than once
    SELECT 1
    FROM tempStudentCourseSelections existing
    WHERE existing.StudentID = ss.StudentID
        AND existing.CourseID = dp.CourseID
);

select *
from tempStudentCourseSelections

-- BIG PROBLEM, I need to fix the major swappers 732, 743, 755. They need to take the earlier psych courses(b102 etc), but this does not account for that