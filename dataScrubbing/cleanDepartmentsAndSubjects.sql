/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	departmentsAndSubjects.sql
	Purpose:	Cleans and prepares departments and subjects data to be inserted into Departments and Subjects tables
	Created On:	11/13/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
	Notes:		Departments condensed (see documentation why)
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


SELECT DISTINCT Department_Description, Subject
FROM RAWcourseCatalog
ORDER BY Department_Description


SELECT DISTINCT Dept, Department_Description
FROM RAWcourseCatalog

DROP TABLE IF EXISTS tempDepartments

CREATE TABLE tempDepartments (
	DepartmentID INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	DepartmentName VARCHAR(200),
	DepartmentAbrev VARCHAR(50)
)
GO

/*
Business, Hospitality & Communication Studies
Computer Science & Mathematics
Education
English, the Arts, & Interdisciplinary Studies
Humanities & Social Sciences
Natural Sciences
Nursing
Public Health & Human Services
*/
-- Pull from website

SELECT * FROM tempDepartments


-- Populate Departments with Cleaned Department Names/Abrevs
INSERT INTO tempDepartments (DepartmentName, DepartmentAbrev)
SELECT 'Business, Hospitality & Communication Studies', '2BHC'

INSERT INTO tempDepartments (DepartmentName, DepartmentAbrev)
SELECT 'Computer Science & Mathematics', '2CSM'

INSERT INTO tempDepartments (DepartmentName, DepartmentAbrev)
SELECT 'Education', '2EDU'

INSERT INTO tempDepartments (DepartmentName, DepartmentAbrev)
SELECT 'English, the Arts, & Interdisciplinary Studies', '2EVA'

INSERT INTO tempDepartments (DepartmentName, DepartmentAbrev)
SELECT 'Humanities & Social Sciences', '2HSS'

INSERT INTO tempDepartments (DepartmentName, DepartmentAbrev)
SELECT 'Natural Sciences', '2SMT'

INSERT INTO tempDepartments (DepartmentName, DepartmentAbrev)
SELECT 'Nursing', '2NUR'

INSERT INTO tempDepartments (DepartmentName, DepartmentAbrev)
SELECT 'Public Health & Human Services', '2PHH'


-- Gather Subjects
SELECT DISTINCT Subject 
FROM (
	SELECT DISTINCT Subject
	FROM RAWcourseCatalog
UNION
	SELECT DISTINCT Subject
	FROM RAWcourseOfferings) AS comb


-- Create subjects table
DROP TABLE IF EXISTS tempSubjects
CREATE TABLE tempSubjects (
	SubjectID INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	SubjectName VARCHAR(200),
	SubjectAbrev VARCHAR(10),
	DepartmentID INT
)
GO


INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Accounting', 'ACCT', 1
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'African Amer Studies', 'AFAM', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Anthropology', 'ANTH', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Art Education', 'ARTE', 4
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Art History', 'ARTH', 4
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Art Studio', 'ARTS', 4
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Astronomy', 'ASTR', 6
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Business Administration', 'BADM', 1
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Biology', 'BIOL', 6
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Chemistry', 'CHEM', 6
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Communications', 'COMM', 1
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Comparative Literature', 'CPLT', 4
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Computer Science', 'CSCI', 2
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Computational Engr', 'CSXE', 2
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Economics', 'ECON', 1
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Curriculum, Instruction', 'EDCI', 3
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Early Childhood Educ', 'EDEC', 3
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Elementary Education', 'EDEL', 3
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Exceptional Children', 'EDEX', 3
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Educ - Foundations', 'EDFO', 3
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Mathematics Education', 'EDME', 3
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Physical Education', 'EDPH', 3
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Educational Psychology', 'EDPY', 3
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Reading', 'EDRD', 3
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Research & Measurement', 'EDRM', 3
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'English', 'ENGL', 4
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Engineering', 'ENGR', 2
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Entrepreneurship', 'ENTR', 1
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'French', 'FREN', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Geography', 'GEOG', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'German', 'GERM', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Global Studies', 'GLST', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'History', 'HIST', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Human Services', 'HMSV', 8
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Honors', 'HONS', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Health Promotion', 'HPRO', 8
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Hotel Rest Tourism Mgmt', 'HRTM', 1
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Interdisciplnry Studies', 'IDST', 4
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'International Studies', 'INTL', NULL
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Info Science & Tech', 'ISAT', 2
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Language Studies', 'LANG', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Liberal Studies', 'LBST', 4
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Linguistics', 'LING', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Media Arts', 'MART', 4
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Mathematics', 'MATH', 2
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Management', 'MGMT', 1
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Management Science', 'MGSC', 1
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Marketing', 'MKTG', 1
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Marine Science', 'MSCI', 6
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Music', 'MUSC', 4
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Nursing', 'NURS', 7
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Physical Education', 'PEDU', 8
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Philosophy', 'PHIL', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Physics', 'PHYS', 6
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Political Science', 'POLI', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Psychology', 'PSYC', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Public Health', 'PUBH', 8
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Religious Studies', 'RELG', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Sociology', 'SOCY', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Spanish', 'SPAN', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Sport Management', 'SPRT', 1
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Statistics', 'STAT', 2
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'Theatre', 'THEA', 4
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'University Experience', 'UNIV', 5
INSERT INTO tempSubjects (SubjectName, SubjectAbrev, DepartmentID)
SELECT 'System', 'USC', NULL


SELECT * FROM tempDepartments

SELECT * FROM tempSubjects