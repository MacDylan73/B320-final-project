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
-- a cognate or minor from their degree plan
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