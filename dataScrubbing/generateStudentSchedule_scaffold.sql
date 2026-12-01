/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *
	Script Name:	generateStudentSchedule_scaffold.sql
	Purpose:	    SCAFFOLD ONLY. Tables + procedure skeleton for generating one student's
	                schedule from a one-row-per-semester degree plan template.
	                Everything marked TODO is yours to implement.
	Course:		    B320 Database Management Systems I - Final Project

	Algorithm (your design):
	    1. Start at @StartAcademicPeriodID and template row SemesterNumber = 1.
	    2. Each loop iteration = one fall/spring academic period:
	         a. add this semester's template requirements to an "outstanding" list
	         b. try to match every outstanding requirement to a section in this period
	              - COURSE requirement -> a section of that CourseID in this period
	              - POOL requirement   -> a random course from that pool that has a
	                                      section in this period
	         c. anything that could not be matched stays outstanding and is tried again
	            next period
	         d. move to the next template row and the next fall/spring period
	    3. Stop when there are no template rows left AND nothing is outstanding,
	       OR the period passes the current academic period (no sections exist after it).

	Run order: tempDegreePlans.sql -> scheduleAlgorithmSetup.sql -> this file.

	Note: this has to be a STORED PROCEDURE, not a function. SQL Server functions can't
	      INSERT into tables and can't call NEWID(), and you need both.
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


------------------------------------------------------------------------------------------
-- 1-3. Tables
------------------------------------------------------------------------------------------
-- All the tables this procedure uses (tempPools, tempPoolCourses,
-- tempDegreePlanTemplate, tempCoursePrereqs, tempGeneratedSchedules) are created and
-- filled in scheduleAlgorithmSetup.sql. Run that file first, then this one.


------------------------------------------------------------------------------------------
-- 4. The procedure
------------------------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE GenerateStudentSchedule
    @StudentID               INT,
    @MajorID                 INT,
    @StartAcademicPeriodID   INT,
    @CurrentAcademicPeriodID INT = 40   -- TODO: read from your settings table instead
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @AcademicPeriodID INT = @StartAcademicPeriodID;
    DECLARE @SemesterNumber   INT = 1;
    DECLARE @MaxSemester      INT = (
        SELECT MAX(SemesterNumber)
        FROM tempDegreePlanTemplate
        WHERE MajorID = @MajorID
    );

    -- Requirements not yet matched to a section. One row per requirement.
    CREATE TABLE #Outstanding (
        OutstandingID   INT IDENTITY(1, 1) PRIMARY KEY,
        ReqType         VARCHAR(6) NOT NULL,
        ReqValue        INT NOT NULL,
        PlannedSemester INT NOT NULL
    );

    WHILE @AcademicPeriodID IS NOT NULL
        AND @AcademicPeriodID <= @CurrentAcademicPeriodID
        AND (
            @SemesterNumber <= @MaxSemester            -- template rows left
            OR EXISTS (SELECT 1 FROM #Outstanding)     -- or unmatched requirements left
        )
    BEGIN
        ----------------------------------------------------------------------------
        -- a. Add this semester's requirements to #Outstanding
        --    CROSS APPLY (VALUES ...) turns the row's 5 pairs into up to 5 rows.
        ----------------------------------------------------------------------------
        INSERT INTO #Outstanding (ReqType, ReqValue, PlannedSemester)
        SELECT r.ReqType, r.ReqValue, t.SemesterNumber
        FROM tempDegreePlanTemplate t
        CROSS APPLY (VALUES
            (t.Req1Type, t.Req1Value),
            (t.Req2Type, t.Req2Value),
            (t.Req3Type, t.Req3Value),
            (t.Req4Type, t.Req4Value),
            (t.Req5Type, t.Req5Value)
        ) r(ReqType, ReqValue)
        WHERE t.MajorID = @MajorID
            AND t.SemesterNumber = @SemesterNumber
            AND r.ReqType IS NOT NULL;
        -- (when @SemesterNumber > @MaxSemester this inserts nothing, which is what we
        --  want: we're only finishing leftover requirements)

        ----------------------------------------------------------------------------
        -- b1. Match COURSE requirements
        ----------------------------------------------------------------------------
        -- TODO: for each #Outstanding row with ReqType = 'COURSE':
        --       - find a section of CourseID = ReqValue in @AcademicPeriodID
        --         (pick one at random if there are several)
        --       - if found: INSERT it into tempGeneratedSchedules
        --       Think about: the same course appearing twice (PRIMARY KEY will error).
        --       PREREQ CHECK: only match the course if every row in tempCoursePrereqs
        --       for it is satisfied: the PrereqCourseID is already in
        --       tempGeneratedSchedules for this student in an EARLIER period
        --       (or the SAME period when IsCorequisite = 1).
        --       Hint: "no prereq is missing" = NOT EXISTS (a prereq row that has no
        --       matching schedule row). If it fails, leave it outstanding; it is
        --       retried next period, after the prereq has had a chance to be taken.

        --       ORDER MATTERS for coreqs: if a course and its coreq are both outstanding
        --       this period, insert the coreq first (or insert both together) so the
        --       check above can see it.

        ----------------------------------------------------------------------------
        -- b2. Match POOL requirements
        ----------------------------------------------------------------------------
        -- TODO: for each #Outstanding row with ReqType = 'POOL':
        --       - candidates = courses in tempPoolCourses for PoolID = ReqValue that
        --           * have a section in @AcademicPeriodID
        --           * the student doesn't already have in tempGeneratedSchedules
        --           * pass the same PREREQ CHECK as b1 (this is what keeps e.g.
        --             SPAN B102 from being picked before SPAN B101)
        --           * aren't required later in their template (optional, but avoids
        --             taking a required course early as an elective)
        --       - pick one at random, then a random section of it
        --       - if found: INSERT it into tempGeneratedSchedules
        --       Think about: two POOL rows for the same pool in one semester must not
        --       get the same course (a row-by-row loop or ROW_NUMBER can handle this).

        ----------------------------------------------------------------------------
        -- c. Remove everything that was matched this period from #Outstanding
        ----------------------------------------------------------------------------
        -- TODO: DELETE the #Outstanding rows you matched in b1/b2.
        --       Whatever is left gets retried next period.

        ----------------------------------------------------------------------------
        -- d. Move to the next template row and the next fall/spring period
        ----------------------------------------------------------------------------
        SET @SemesterNumber = @SemesterNumber + 1;

        -- TODO: set @AcademicPeriodID to the next FALL or SPRING period after the
        --       current one (skip summer). IDs are chronological now, so think about
        --       how AcademicPeriods + SeasonID can give you that. If there isn't one,
        --       set it to NULL so the loop ends.
        SET @AcademicPeriodID = NULL; -- placeholder so the scaffold doesn't loop forever
    END

    -- Requirements that could never be matched (report these; don't hide them)
    SELECT
        @StudentID AS StudentID,
        ReqType,
        ReqValue,
        PlannedSemester
    FROM #Outstanding
    ORDER BY PlannedSemester;

    DROP TABLE #Outstanding;
END
GO


------------------------------------------------------------------------------------------
-- 5. Calling it
------------------------------------------------------------------------------------------
-- One student:
-- EXEC GenerateStudentSchedule @StudentID = 811, @MajorID = 3, @StartAcademicPeriodID = 28;
--
-- TODO: to do every mock student, loop over Students (or a cursor) and EXEC once per
--       student with their StartAcademicPeriodID and MajorID from PersonMajors.
--       Major changes (732, 743, 755) need a decision: e.g. stop at the change and call
--       again with the new major from the change period.
