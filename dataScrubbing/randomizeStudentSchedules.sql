/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *
	Script Name:	randomizeStudentSchedules.sql
	Purpose:	    Randomly fill every elective / cognate slot in tempElectiveRequirements
	                for each mock student, then map every planned course (required and
	                elective) to a real CourseSection in the term the student takes it.
	Run After:	    tempDegreePlans.sql (needs tempDegreePlans, tempElectiveRequirements,
	                tempElectivePool, tempStudentSemesters, tempStudentCourseSelections)
	Course:		    B320 Database Management Systems I - Final Project

	Output:         tempStudentSectionAssignments
	                One row per student per course, with the CourseSectionID they are
	                enrolled in (NULL when no section of that course exists in any term
	                the student can take it).

	Big picture:
	    tempDegreePlans.sql already gives us:
	      - tempStudentSemesters        : which term (AcademicPeriodID) is each student's
	                                      semester 1, 2, 3 ... 8, and their major that term
	      - tempStudentCourseSelections : the REQUIRED courses for each student/semester
	      - tempElectiveRequirements    : how many elective slots of each type each
	                                      major has in each semester
	      - tempElectivePool            : which courses can fill each elective type
	    This script:
	      1. says which pool(s) each requirement type is allowed to pull from
	      2. picks one cognate subject per Psychology student
	      3. fills every elective slot with a random, valid, non-duplicate course
	      4. picks a random real section for every course (required + elective)
	      5. runs checks that prove the result is correct

	Note:           NEWID() is not seedable, so every run produces a new randomization.
	                Run it once and keep the result.
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


------------------------------------------------------------------------------------------
-- 0. Settings
------------------------------------------------------------------------------------------
-- WHAT: store the current academic period in a one-row table.
-- WHY:  CourseSections only has rows up to AcademicPeriodID 40 (Fall 2026, using the
--       chronological IDs in insertData.sql). Periods 41+ have no sections, so nobody
--       can be mapped to a section after this period. Every later step reads the value
--       from here instead of hardcoding 40 in several places.
--       Swap this for your typed settings table (CurrentAcademicPeriodID) once it exists.
DROP TABLE IF EXISTS tempScheduleSettings;
GO
CREATE TABLE tempScheduleSettings (
    CurrentAcademicPeriodID INT NOT NULL
);
INSERT INTO tempScheduleSettings VALUES (40); -- Fall 2026
GO


------------------------------------------------------------------------------------------
-- 1. Requirement type -> pool type map
------------------------------------------------------------------------------------------
-- WHAT: a lookup table that says, for each ElectiveType in tempElectiveRequirements,
--       which ElectiveType(s) in tempElectivePool it may draw courses from.
-- WHY:  the requirement names and the pool names are not always the same.
--       Example: Psychology's 'Psychology or General Elective' has no pool of its own; it
--       should pull from the PSYC 204+, PSYC 400+ AND Free Elective pools. A map table
--       lets one requirement point at several pools without hardcoding CASE logic.
--
-- Columns:
--   RequirementType : the ElectiveType as written in tempElectiveRequirements
--   PoolType        : the ElectiveType as written in tempElectivePool
--                     ('Cognate' is a placeholder meaning "this student's chosen
--                     cognate pool", which is resolved per student in step 3)
--   Priority        : 1 = the real pool for this requirement
--                     2 = fallback, only used if NO priority-1 course is offered
--                         in the student's term (see ORDER BY Priority in step 3)
--   ProcessOrder    : order in which requirement types are filled inside one semester
--                     (lower first). Specific requirements go first, flexible ones next,
--                     plain Free Elective last.
--                     WHY: Free Elective's pool contains courses from almost every other
--                     pool. If Free Elective were filled first it could take e.g. the only
--                     Speech course offered that term, leaving the Speech slot empty.
--                     Filling the narrow requirements first prevents that.
DROP TABLE IF EXISTS tempElectiveTypeMap;
GO
CREATE TABLE tempElectiveTypeMap (
    RequirementType VARCHAR(50) NOT NULL,
    PoolType        VARCHAR(50) NOT NULL,
    Priority        INT NOT NULL,
    ProcessOrder    INT NOT NULL,
    PRIMARY KEY (RequirementType, PoolType)
);
GO

INSERT INTO tempElectiveTypeMap (RequirementType, PoolType, Priority, ProcessOrder)
VALUES
    -- General education categories: each maps to the pool with the same name.
    -- These have the smallest pools (1 to 6 courses), so they are filled first (order 1).
    ('Foreign Language I',              'Foreign Language I',         1, 1),
    ('Foreign Language II',             'Foreign Language II',        1, 1),
    ('History',                         'History',                    1, 1),
    ('Fine Arts',                       'Fine Arts',                  1, 1),
    ('Speech',                          'Speech',                     1, 1),
    ('Social/Behavioral Sciences',      'Social/Behavioral Sciences', 1, 1),
    ('Natural Science Lab',             'Natural Science Lab',        1, 1),
    ('Natural Science',                 'Natural Science',            1, 1),
    ('Global Citizenship',              'Global Citizenship',         1, 1),
    -- Liberal Arts has a bigger pool (18), so it can safely go after the small ones
    ('Liberal Arts',                    'Liberal Arts',               1, 2),

    -- Major-specific elective categories
    ('Upper-Level MATH',                'Upper-Level MATH',           1, 1),
    ('PSYC Elective 204+',              'PSYC Elective 204+',         1, 1),
    ('PSYC Elective 400+',              'PSYC Elective 400+',         1, 1),
    ('Advanced Free Elective',          'Advanced Free Elective',     1, 3),
    ('ISAT/CSCI/Free Elective',         'ISAT/CSCI/Free Elective',    1, 3),

    -- Psychology cognate / minor slots (the "CM" rows in the Psychology sample course
    -- of study). 'Cognate' is resolved to ANTH, SOCY or COMM per student in step 3.
    ('Cognate or Minor',                'Cognate',                    1, 2),
    ('General Elective/Cognate/Minor',  'Cognate',                    1, 3),

    -- Psychology "Psychology or General Elective" (the "E" rows): any PSYC elective or
    -- any free elective. All three pools are priority 1, so they are mixed randomly.
    ('Psychology or General Elective',  'PSYC Elective 204+',         1, 4),
    ('Psychology or General Elective',  'PSYC Elective 400+',         1, 4),
    ('Psychology or General Elective',  'Free Elective',              1, 4),

    -- Plain free electives go last (see ProcessOrder above)
    ('Free Elective',                   'Free Elective',              1, 5);

-- WHAT: give every requirement that does not already use the Free Elective pool a
--       priority-2 Free Elective fallback.
-- WHY:  real section data is sparse. For example, upper-level MATH courses are not
--       offered every term. Without a fallback the slot would stay empty and the student
--       would have a light semester. With it, the slot is still filled, and the row is
--       marked FilledFromPool = 'Free Elective' so you can see it happened (check 5b).
-- HOW:  SELECT DISTINCT from the map itself, skipping any RequirementType that already
--       has a 'Free Elective' PoolType row (otherwise the PRIMARY KEY would be violated).
INSERT INTO tempElectiveTypeMap (RequirementType, PoolType, Priority, ProcessOrder)
SELECT DISTINCT m.RequirementType, 'Free Elective', 2, m.ProcessOrder
FROM tempElectiveTypeMap m
WHERE NOT EXISTS (
    SELECT 1
    FROM tempElectiveTypeMap x
    WHERE x.RequirementType = m.RequirementType
        AND x.PoolType = 'Free Elective'
);
GO

-- CHECK: every requirement type in tempElectiveRequirements must appear in the map.
-- WHY:   step 3 uses an INNER JOIN to the map, so an unmapped type would silently get
--        no courses. This query should return 0 rows.
SELECT DISTINCT r.ElectiveType AS UnmappedRequirementType
FROM tempElectiveRequirements r
WHERE NOT EXISTS (
    SELECT 1 FROM tempElectiveTypeMap m WHERE m.RequirementType = r.ElectiveType
);
GO


------------------------------------------------------------------------------------------
-- 2. One cognate subject per Psychology student
------------------------------------------------------------------------------------------
-- WHAT: pick ANTH, SOCY or COMM at random for each Psychology student.
-- WHY:  the bulletin defines a cognate as 12+ advanced hours in courses related to, but
--       outside, the major. If every cognate slot drew independently from all three
--       pools, a student could end up with 1 ANTH + 1 SOCY + 1 COMM course, which is not
--       a coherent cognate. Choosing the subject ONCE per student and then only drawing
--       from that pool (step 3) keeps all of their cognate courses together.
DROP TABLE IF EXISTS tempStudentCognates;
GO
CREATE TABLE tempStudentCognates (
    StudentID        INT PRIMARY KEY,
    CognatePoolType  VARCHAR(50) NOT NULL
);
GO

INSERT INTO tempStudentCognates (StudentID, CognatePoolType)
SELECT
    st.StudentID,
    pick.ElectiveType
FROM (
    -- every student who is a Psychology major in at least one of their semesters
    SELECT DISTINCT StudentID
    FROM tempStudentSemesters
    WHERE MajorID = 4 -- Psychology
) st
CROSS APPLY (
    -- CROSS APPLY runs this subquery once per student row.
    -- TOP (1) ... ORDER BY NEWID() = shuffle the 3 subjects and take the first one.
    SELECT TOP (1) p.ElectiveType
    FROM (VALUES ('ANTH Cognate'), ('SOCY Cognate'), ('COMM Cognate')) p(ElectiveType)
    -- This WHERE is always true. It references the outer row (st.StudentID) so that
    -- SQL Server treats the subquery as correlated and really re-runs it per student.
    -- Without a reference to the outer row, the optimizer is allowed to run it once
    -- and give every student the same subject.
    WHERE st.StudentID IS NOT NULL
    ORDER BY NEWID()
) pick;
GO


------------------------------------------------------------------------------------------
-- 3. Fill the elective slots
------------------------------------------------------------------------------------------
-- WHAT: for every student, every semester, every elective requirement row, insert
--       NumberRequired randomly chosen courses into tempStudentCourseSelections.
--
-- WHY A LOOP: we fill one (SemesterNumber, RequirementType) "step" at a time, in order:
--       semester 1 first, then 2, ... and within a semester by ProcessOrder.
--       Each step can then see the rows inserted by earlier steps, which is how we:
--         - avoid duplicates across steps (NOT EXISTS against the table, rule (b) below).
--           A NOT EXISTS inside ONE insert only sees rows that existed before that
--           insert started, so two picks in the same insert would not see each other.
--           Splitting into steps makes every earlier pick visible.
--         - match Foreign Language II to the Foreign Language I picked in an earlier
--           semester (rule (c) below)
--       Each step is still ONE set-based INSERT for ALL students at once, so the loop
--       only runs ~60 times (once per distinct semester/type pair), not once per student.
--
-- HOW ONE STEP WORKS (the CTE chain):
--   Numbers       : the numbers 1..10, used to expand NumberRequired into separate rows
--   Slots         : one row per slot to fill. A requirement with NumberRequired = 3
--                   becomes 3 rows with SlotNumber 1, 2, 3.
--   SlotStudents  : the distinct students (and their term) who have slots in this step
--   CandidateRows : every pool course each student is ALLOWED to take for this step
--   Ranked        : the student's candidates shuffled with NEWID() and numbered 1, 2, 3...
--   INSERT        : slot n gets candidate n. Candidate numbers are unique per student,
--                   so a student's slots in the same step can never get the same course.

-- The checks need to know which pool actually filled each slot, so add a column for it.
-- IF COL_LENGTH ... IS NULL only adds it if it is not there yet, so this is safe to re-run.
IF COL_LENGTH('tempStudentCourseSelections', 'FilledFromPool') IS NULL
    ALTER TABLE tempStudentCourseSelections ADD FilledFromPool VARCHAR(50) NULL;
GO

-- Remove elective rows from any earlier run so the script can be re-run cleanly.
-- Required rows (inserted by tempDegreePlans.sql) are kept.
DELETE FROM tempStudentCourseSelections
WHERE RequirementType <> 'Required';
GO

DECLARE @CurrentAcademicPeriodID INT = (SELECT CurrentAcademicPeriodID FROM tempScheduleSettings);
DECLARE @Semester INT;
DECLARE @RequirementType VARCHAR(50);
DECLARE @ProcessOrder INT; -- only used to sort the cursor

-- The cursor lists every step in the order it must run.
-- MIN(ProcessOrder) collapses the map's several rows per requirement type into one
-- number, so each (semester, type) pair appears once.
DECLARE StepCursor CURSOR LOCAL FAST_FORWARD FOR
    SELECT DISTINCT r.SemesterNumber, r.ElectiveType, m.ProcessOrder
    FROM tempElectiveRequirements r
    INNER JOIN (
        SELECT RequirementType, MIN(ProcessOrder) AS ProcessOrder
        FROM tempElectiveTypeMap
        GROUP BY RequirementType
    ) m
        ON m.RequirementType = r.ElectiveType
    ORDER BY r.SemesterNumber, m.ProcessOrder, r.ElectiveType;

OPEN StepCursor;
FETCH NEXT FROM StepCursor INTO @Semester, @RequirementType, @ProcessOrder;

WHILE @@FETCH_STATUS = 0 -- 0 means the FETCH returned a row; anything else = no more steps
BEGIN
    WITH Numbers AS (
        -- A tiny numbers table. The largest NumberRequired in tempElectiveRequirements
        -- is 5, so 10 is more than enough.
        SELECT n FROM (VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10)) v(n)
    ),
    Slots AS (
        -- One row per slot to fill in this step.
        SELECT
            ss.StudentID,
            ss.SemesterNumber,
            ss.AcademicPeriodID,
            n.n AS SlotNumber
        FROM tempStudentSemesters ss
        -- Join on MajorID AND SemesterNumber: the student's major IN THAT SEMESTER
        -- decides which requirements apply (handles students who changed majors).
        INNER JOIN tempElectiveRequirements r
            ON r.MajorID = ss.MajorID
            AND r.SemesterNumber = ss.SemesterNumber
        -- n <= NumberRequired turns one requirement row into NumberRequired rows.
        -- e.g. NumberRequired = 3 matches n = 1, 2, 3.
        INNER JOIN Numbers n
            ON n.n <= r.NumberRequired
        WHERE ss.SemesterNumber = @Semester
            AND r.ElectiveType = @RequirementType
            AND ss.AcademicPeriodID <= @CurrentAcademicPeriodID -- no sections exist after this
    ),
    SlotStudents AS (
        -- Candidates depend only on the student and their term, not on the slot number,
        -- so build candidates once per student instead of once per slot.
        SELECT DISTINCT StudentID, AcademicPeriodID
        FROM Slots
    ),
    CandidateRows AS (
        -- Every pool course this student may take for this requirement.
        SELECT
            st.StudentID,
            ep.CourseID,
            ep.ElectiveType AS PoolType,
            m.Priority,
            -- The same course can be in several pools the requirement maps to
            -- (e.g. a PSYC course is in both 'PSYC Elective 400+' and 'Free Elective').
            -- Number each course's rows so we keep only ONE row per course (PoolRank = 1).
            -- Otherwise the course would be in the shuffle twice and could fill two slots.
            -- ORDER BY Priority keeps its best (priority 1) pool label.
            ROW_NUMBER() OVER (
                PARTITION BY st.StudentID, ep.CourseID
                ORDER BY m.Priority, ep.ElectiveType
            ) AS PoolRank
        FROM SlotStudents st
        -- all pools this requirement may draw from (priority 1 and fallback 2)
        INNER JOIN tempElectiveTypeMap m
            ON m.RequirementType = @RequirementType
        -- the student's cognate subject (NULL for non-Psychology students; that's fine
        -- because only cognate requirements use it)
        LEFT JOIN tempStudentCognates sc
            ON sc.StudentID = st.StudentID
        -- Join the pool. If the map says 'Cognate', swap in THIS student's cognate pool
        -- (e.g. 'SOCY Cognate'); otherwise use the map's pool name as-is.
        INNER JOIN tempElectivePool ep
            ON ep.ElectiveType = CASE
                                     WHEN m.PoolType = 'Cognate' THEN sc.CognatePoolType
                                     ELSE m.PoolType
                                 END
        INNER JOIN Courses c
            ON c.CourseID = ep.CourseID
        WHERE
            -- (a) The course must have at least one section in the student's term.
            --     WHY: the end goal is a real CourseSectionID. Picking a course that
            --     was not offered that term could never be mapped.
            EXISTS (
                SELECT 1
                FROM CourseSections cs
                WHERE cs.CourseID = ep.CourseID
                    AND cs.AcademicPeriodID = st.AcademicPeriodID
            )
            -- (b) The student must not already have this course anywhere in their plan:
            --     a required course in ANY semester (tempDegreePlans.sql inserted all 8),
            --     or an elective picked in an earlier step.
            --     WHY: stops e.g. PSYC B101 (required) being picked again as a
            --     Social/Behavioral elective, or the same course filling Liberal Arts in
            --     semester 7 and Free Elective in semester 8.
            AND NOT EXISTS (
                SELECT 1
                FROM tempStudentCourseSelections existing
                WHERE existing.StudentID = st.StudentID
                    AND existing.CourseID = ep.CourseID
            )
            -- (c) Foreign Language II must be the same language as Foreign Language I.
            --     WHY: FREN B101 followed by SPAN B102 is not a valid sequence.
            --     The three OR branches:
            --       1. this step is not Foreign Language II -> no restriction
            --       2. the student has no real FL I course (e.g. none offered in their
            --          first term) -> nothing to match, so allow any language
            --       3. otherwise the candidate's SubjectID (FREN/GERM/SPAN) must equal
            --          the SubjectID of the FL I course they were given
            --     FL I is always in an earlier semester than FL II, so because steps run
            --     in semester order, the FL I row already exists when FL II is filled.
            AND (
                @RequirementType <> 'Foreign Language II'
                OR NOT EXISTS (
                    SELECT 1
                    FROM tempStudentCourseSelections fl1
                    WHERE fl1.StudentID = st.StudentID
                        AND fl1.RequirementType = 'Foreign Language I'
                        AND fl1.FilledFromPool = 'Foreign Language I'
                )
                OR c.SubjectID IN (
                    SELECT c1.SubjectID
                    FROM tempStudentCourseSelections fl1
                    INNER JOIN Courses c1
                        ON c1.CourseID = fl1.CourseID
                    WHERE fl1.StudentID = st.StudentID
                        AND fl1.RequirementType = 'Foreign Language I'
                        AND fl1.FilledFromPool = 'Foreign Language I'
                )
            )
    ),
    Ranked AS (
        -- Shuffle each student's candidates and number them 1, 2, 3, ...
        --   PARTITION BY StudentID : numbering restarts for every student
        --   ORDER BY Priority      : ALL priority-1 courses come before ANY priority-2
        --                            (Free Elective fallback) course, so the fallback is
        --                            only reached when priority 1 runs out
        --   , NEWID()              : random order within the same priority
        --                            (NEWID() returns a new random GUID for every row)
        SELECT
            StudentID,
            CourseID,
            PoolType,
            ROW_NUMBER() OVER (
                PARTITION BY StudentID
                ORDER BY Priority, NEWID()
            ) AS CandidateRank
        FROM CandidateRows
        WHERE PoolRank = 1 -- one row per course (see PoolRank above)
    )
    INSERT INTO tempStudentCourseSelections
        (StudentID, SemesterNumber, CourseID, RequirementType, FilledFromPool)
    SELECT
        s.StudentID,
        s.SemesterNumber,
        r.CourseID,
        @RequirementType, -- the requirement this course satisfies
        r.PoolType        -- the pool it actually came from (shows fallbacks)
    FROM Slots s
    -- Slot 1 takes candidate 1, slot 2 takes candidate 2, ...
    -- CandidateRank is unique per student, so each slot gets a different course.
    -- If a student has fewer candidates than slots, the extra slots find no match and
    -- stay empty; check 5a lists any such slot.
    INNER JOIN Ranked r
        ON r.StudentID = s.StudentID
        AND r.CandidateRank = s.SlotNumber;

    FETCH NEXT FROM StepCursor INTO @Semester, @RequirementType, @ProcessOrder;
END

CLOSE StepCursor;
DEALLOCATE StepCursor;
GO


------------------------------------------------------------------------------------------
-- 4. Map every planned course to a real section
------------------------------------------------------------------------------------------
-- WHAT: for every row in tempStudentCourseSelections (required AND elective) find the
--       term the student takes it in and a random CourseSection of that course in that
--       term.
--
-- WHICH TERM:
--   - Electives: always their planned term, because step 3 only picked courses that are
--     offered in that term (rule (a)).
--   - Required courses come straight from the degree plan, which does not know which
--     terms a course was actually offered. Some (mostly upper-level MATH) were not
--     offered in their planned term. For those we use the NEXT fall/spring term the
--     student is enrolled in (up to the current period) where the course IS offered.
--     WHY LATER, NOT EARLIER: taking a course earlier than planned could put it before
--     its prerequisites; taking it later is what a real student would do.
--   - If there is no such term, AcademicPeriodID and CourseSectionID stay NULL and the
--     course shows up in check 5c.
--
-- WHICH SECTION: random among that course's sections in that term (TOP 1 ORDER BY NEWID()).
DROP TABLE IF EXISTS tempStudentSectionAssignments;
GO
CREATE TABLE tempStudentSectionAssignments (
    AssignmentID            INT IDENTITY(1, 1) PRIMARY KEY,
    StudentID               INT NOT NULL,
    MajorID                 INT NOT NULL,
    PlannedSemesterNumber   INT NOT NULL, -- semester from the degree plan / requirements
    PlannedAcademicPeriodID INT NOT NULL, -- the real term of that planned semester
    AcademicPeriodID        INT NULL,     -- term actually taken (differs if moved)
    CourseID                INT NOT NULL,
    CourseSectionID         INT NULL,     -- the section the student is mapped to
    RequirementType         VARCHAR(50) NOT NULL,
    FilledFromPool          VARCHAR(50) NULL,
    WasMovedToLaterTerm     BIT NOT NULL,
    UNIQUE (StudentID, CourseID)          -- a student never gets the same course twice
);
GO

DECLARE @CurrentAcademicPeriodID INT = (SELECT CurrentAcademicPeriodID FROM tempScheduleSettings);

INSERT INTO tempStudentSectionAssignments
    (StudentID, MajorID, PlannedSemesterNumber, PlannedAcademicPeriodID, AcademicPeriodID,
     CourseID, CourseSectionID, RequirementType, FilledFromPool, WasMovedToLaterTerm)
SELECT
    sel.StudentID,
    ss.MajorID,
    sel.SemesterNumber,
    ss.AcademicPeriodID,
    term.AcademicPeriodID,
    sel.CourseID,
    sect.CourseSectionID,
    sel.RequirementType,
    sel.FilledFromPool,
    CASE WHEN term.AcademicPeriodID <> ss.AcademicPeriodID THEN 1 ELSE 0 END
FROM tempStudentCourseSelections sel
-- turn the planned SemesterNumber into the student's real term for that semester
INNER JOIN tempStudentSemesters ss
    ON ss.StudentID = sel.StudentID
    AND ss.SemesterNumber = sel.SemesterNumber
-- OUTER APPLY (not CROSS APPLY) so a course with no matching term is kept with NULLs
-- instead of disappearing; that is how check 5c can report it.
OUTER APPLY (
    -- earliest of the student's terms, starting at the planned one, where the course
    -- has a section. SemesterNumber >= planned means "this term or later".
    -- For electives this always returns the planned term itself.
    SELECT TOP (1) later.AcademicPeriodID
    FROM tempStudentSemesters later
    WHERE later.StudentID = sel.StudentID
        AND later.SemesterNumber >= sel.SemesterNumber
        AND later.AcademicPeriodID <= @CurrentAcademicPeriodID
        AND EXISTS (
            SELECT 1
            FROM CourseSections cs
            WHERE cs.CourseID = sel.CourseID
                AND cs.AcademicPeriodID = later.AcademicPeriodID
        )
    ORDER BY later.SemesterNumber
) term
OUTER APPLY (
    -- random section of that course in that term
    SELECT TOP (1) cs.CourseSectionID
    FROM CourseSections cs
    WHERE cs.CourseID = sel.CourseID
        AND cs.AcademicPeriodID = term.AcademicPeriodID
    ORDER BY NEWID()
) sect
-- only map semesters up to the current period; later terms have no sections yet
WHERE ss.AcademicPeriodID <= @CurrentAcademicPeriodID;
GO


------------------------------------------------------------------------------------------
-- 5. Checks (these are how you know each part is correct)
------------------------------------------------------------------------------------------

-- 5a. Elective slots that could not be filled at all. Expected: 0 rows.
--     Recounts what each student needed (requirements x semesters, same filter as
--     step 3) and compares it with what was inserted.
DECLARE @CurrentAcademicPeriodID INT = (SELECT CurrentAcademicPeriodID FROM tempScheduleSettings);

WITH Needed AS (
    SELECT ss.StudentID, ss.MajorID, ss.SemesterNumber, r.ElectiveType, r.NumberRequired
    FROM tempStudentSemesters ss
    INNER JOIN tempElectiveRequirements r
        ON r.MajorID = ss.MajorID
        AND r.SemesterNumber = ss.SemesterNumber
    WHERE ss.AcademicPeriodID <= @CurrentAcademicPeriodID
),
Filled AS (
    SELECT StudentID, SemesterNumber, RequirementType, COUNT(*) AS NumberFilled
    FROM tempStudentCourseSelections
    WHERE RequirementType <> 'Required'
    GROUP BY StudentID, SemesterNumber, RequirementType
)
SELECT n.*, ISNULL(f.NumberFilled, 0) AS NumberFilled
FROM Needed n
LEFT JOIN Filled f
    ON f.StudentID = n.StudentID
    AND f.SemesterNumber = n.SemesterNumber
    AND f.RequirementType = n.ElectiveType
WHERE ISNULL(f.NumberFilled, 0) < n.NumberRequired
ORDER BY n.MajorID, n.StudentID, n.SemesterNumber;
GO

-- 5b. How many slots had to use the Free Elective fallback, per requirement type.
--     'Free Elective' and 'Psychology or General Elective' are excluded because Free
--     Elective is one of their real (priority 1) pools, so it is not a fallback for them.
SELECT RequirementType, COUNT(*) AS FellBackToFreeElective
FROM tempStudentSectionAssignments
WHERE FilledFromPool = 'Free Elective'
    AND RequirementType NOT IN ('Free Elective', 'Psychology or General Elective')
GROUP BY RequirementType
ORDER BY RequirementType;

-- 5c. Courses that could not be mapped to any section (never offered in a term the
--     student could take it). With the current data these are all MATH required courses.
SELECT
    a.MajorID,
    s.SubjectAbrev + ' ' + c.CourseNumber AS Course,
    a.RequirementType,
    COUNT(*) AS StudentsUnmapped
FROM tempStudentSectionAssignments a
INNER JOIN Courses c
    ON c.CourseID = a.CourseID
INNER JOIN Subjects s
    ON s.SubjectID = c.SubjectID
WHERE a.CourseSectionID IS NULL
GROUP BY a.MajorID, s.SubjectAbrev + ' ' + c.CourseNumber, a.RequirementType
ORDER BY a.MajorID, StudentsUnmapped DESC;

-- 5d. Proof the mapping is right: every mapped section must be a section of the SAME
--     course in the SAME term we recorded. Expected: 0.
SELECT COUNT(*) AS BadMappings
FROM tempStudentSectionAssignments a
INNER JOIN CourseSections cs
    ON cs.CourseSectionID = a.CourseSectionID
WHERE cs.CourseID <> a.CourseID
    OR cs.AcademicPeriodID <> a.AcademicPeriodID;

-- 5e. Courses per student per term, by major (sanity check on course load; a normal
--     semester is about 4 to 6 courses).
SELECT
    t.MajorID,
    MIN(t.CoursesInTerm) AS MinCourses,
    AVG(1.0 * t.CoursesInTerm) AS AvgCourses, -- 1.0 * forces decimal (not integer) division
    MAX(t.CoursesInTerm) AS MaxCourses
FROM (
    SELECT StudentID, MajorID, AcademicPeriodID, COUNT(*) AS CoursesInTerm
    FROM tempStudentSectionAssignments
    WHERE CourseSectionID IS NOT NULL
    GROUP BY StudentID, MajorID, AcademicPeriodID
) t
GROUP BY t.MajorID
ORDER BY t.MajorID;

-- 5f. Final result: students mapped to sections, readable version.
--     LEFT JOIN CourseSections so unmapped rows (CourseSectionID NULL) still show.
SELECT
    a.StudentID,
    a.MajorID,
    a.AcademicPeriodID,
    a.PlannedSemesterNumber,
    s.SubjectAbrev + ' ' + c.CourseNumber AS Course,
    a.CourseSectionID,
    cs.CRN,
    cs.Section,
    a.RequirementType,
    a.FilledFromPool,
    a.WasMovedToLaterTerm
FROM tempStudentSectionAssignments a
INNER JOIN Courses c
    ON c.CourseID = a.CourseID
INNER JOIN Subjects s
    ON s.SubjectID = c.SubjectID
LEFT JOIN CourseSections cs
    ON cs.CourseSectionID = a.CourseSectionID
ORDER BY a.StudentID, a.AcademicPeriodID, Course;
