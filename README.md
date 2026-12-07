# B320 Final Project: University Course Database
 
A SQL Server database built for B320 Database Management Systems I. It models a university's courses, sections, meeting times, instructors, rooms, students, majors, and grades, using the public USCB course catalog and course offerings data. On top of the schema it adds reporting views for a department chair and a stored procedure that generates a realistic student and builds their full, conflict-free class schedule.
 
**Authors:** Dylan Folscroft, Martin Madrid (Team 08)
 
## ERD
 
![ERD](finalDeliverables/B320_Team_08_ERD.png)
 
## Tech used
 
- Microsoft SQL Server (T-SQL)
- SQL Server Management Studio
- Excel / CSV exports of the USCB course data as the raw source
 
## Quick start
 
Everything you need to build and try the database is in the [`download`](download/) folder. Create an empty database in SQL Server, then run the files in this order:
 
| # | File | What it does |
|---|------|--------------|
| 1 | `01_CreatePopulate.sql` | Drops and recreates every table, adds the name-change trigger, and inserts all data. Safe to rerun, but let it finish (it runs in one transaction). |
| 2 | `02_Views.sql` | Creates the GPA function and the reporting views. |
| 3 | `03_Procedures.sql` | Creates the elective pool tables and the student generation procedures. |
| 4 | `04_NamePool.sql` | Loads a small table of names used by the demo. |
| 5 | `05_DemoScript.sql` | Generates a new student, shows their schedule, and shows the name-change history in action. |
 
## Schedule algorithm
 
The `createStudent` procedure builds a complete student record from just a name, a starting semester, and a major (Computer Science, ISAT, Mathematics, or Psychology).
 
1. Each major has an 8-semester degree plan template. Each slot is either a specific course or a pool of electives (Fine Arts, Natural Science, Foreign Language, and so on).
2. Starting from the chosen semester, `FindCourse` fills each slot with a real section offered that term, picked at random, and skips any section whose meeting times overlap a class already on the student's schedule.
3. Required courses that aren't offered in a term roll forward to the next one, and duplicate courses are never picked twice from a pool.
4. The student, their major, and every enrollment (with a randomized passing grade) are inserted. If every slot is filled before the current term in `ConfigSettings`, the student is marked as graduated.
 
## Other features
 
- **Name history:** a trigger on `Persons` saves the old name to `HistoricalNames` whenever a name changes.
- **GPA function:** `fn_GetStudentGPAs()` calculates semester and cumulative GPA and is reused across the views.
- **Reporting views:** completion, student progress (good standing and probation), GPA, academic probation, repeated courses, course completion, lowest GPA courses, classroom usage, instructor teaching load, and name changes. Most can be filtered by `DepartmentID` and `AcademicPeriodID`.
 
## Sample queries
 
```sql
-- Generate a new ISAT student starting Fall 2024
EXEC createStudent
    @FName = 'George',
    @LName = 'Washington',
    @StartAcademicPeriod = 31,   -- Fall 2024
    @MajorID = 2;                -- ISAT
 
-- See the student that was just created
SELECT TOP 1 * FROM Students ORDER BY PersonID DESC;
 
-- Student GPA report
SELECT * FROM dbo.v3_Student_GPA_Report;
```
 
## Key folders
 
| Folder | Contents |
|--------|----------|
| `download/` | Numbered scripts to build and demo the database |
| `finalDeliverables/` | Files as submitted for grading (create/populate, views, ERD, documentation) |
| `createAndPopulate/` | Table creation and insert scripts used during development |
| `dataScrubbing/` | Scripts that cleaned the raw catalog and offerings data |
| `storedProcedures/` | Student generation procedures by major |
| `views/` | Each view on its own, plus the demo script |
| `rawData/` | Original USCB course catalog and offerings exports (public data) |
| `ERDiterations/` | Every ERD version and the progression animation |
| `documentation/` | Project documentation and presentation |
 
