/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	createTables.sql
	Purpose:	    Create and populate the Database used for the B320 Final Project
	Created On:	    11/13/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


----------------------------------------------- Remove Existing Tables -----------------------------------------------
DROP TABLE IF EXISTS EquivalentCourses
GO
DROP TABLE IF EXISTS SectionInstructors
GO
DROP TABLE IF EXISTS CourseSectionMeetings
GO
DROP TABLE IF EXISTS EnrolledStudents
GO
DROP TABLE IF EXISTS PersonMajors
GO
DROP TABLE IF EXISTS HistoricalNames
GO
DROP TABLE IF EXISTS SemestersOnProbation
GO
DROP TABLE IF EXISTS CourseSections
GO
DROP TABLE IF EXISTS Courses
GO
DROP TABLE IF EXISTS Students
GO
DROP TABLE IF EXISTS Subjects
GO
DROP TABLE IF EXISTS Majors
GO
DROP TABLE IF EXISTS Rooms
GO
DROP TABLE IF EXISTS Buildings
GO
DROP TABLE IF EXISTS ConfigSettings
GO
DROP TABLE IF EXISTS AcademicPeriods
GO
DROP TABLE IF EXISTS Departments
GO
DROP TABLE IF EXISTS CourseLevels
GO
DROP TABLE IF EXISTS Persons
GO
DROP TABLE IF EXISTS Grades
GO
DROP TABLE IF EXISTS Statuses
GO
DROP TABLE IF EXISTS SeasonKeys
GO
DROP TABLE IF EXISTS DayKeys
GO
DROP TABLE IF EXISTS Campuses
GO
DROP TABLE IF EXISTS SubAcademicPeriods
GO
DROP TABLE IF EXISTS MeetingTypesKeys
GO
DROP TABLE IF EXISTS GradingModes
GO
DROP TABLE IF EXISTS Reasons
GO

----------------------------------------------- End Drop Table Script -----------------------------------------------


----------------------------------------------- Create Database Tables -----------------------------------------------
/* * * * * * * * * * * * * * * * * * * * * * * * * * * *
	INDEPENDENT PARENT TABLES

	Departments, CourseLevels, Persons, Grades, Statuses, Reasons
	SeasonKeys, DayKeys, Campuses, SubAcademicPeriods, MeetingTypesKeys, GradingModes
* * * * * * * * * * * * * * * * * * * * * * * * * * * */

-- Create the Departments Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Departments (
	DepartmentID INT IDENTITY(1, 1) PRIMARY KEY NOT NULL,
	DepartmentName VARCHAR(200) NOT NULL,
	DepartmentAbrev VARCHAR(10) NOT NULL,
	DepartmentDescription VARCHAR(4000)
)
GO

-- Create the CourseLevels Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE CourseLevels (
	CourseLevelID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	CourseLevelDescription VARCHAR(100) NOT NULL,
)
GO

-- Create the Campuses Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Campuses (
	CampusID INT IDENTITY(1, 1) PRIMARY KEY NOT NULL,
	CampusName VARCHAR(100) NOT NULL,
	CampusSymbol VARCHAR(5) NULL,
)
GO

-- Create the GradingModes Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE GradingModes (
	GradingModeID INT IDENTITY(1, 1) PRIMARY KEY NOT NULL,
	GradeModeDescription VARCHAR(100) NOT NULL
)
GO

-- Create the Statuses Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Statuses (
	StatusID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	StatusDescription VARCHAR(100) NOT NULL
)
GO

-- Create the Persons Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Persons (
	PersonID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	PersonFName		VARCHAR(100) NOT NULL,
	PersonMInitial VARCHAR(5),
	PersonLName VARCHAR(100) NOT NULL
)
GO

-- Create the DayKeys Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE DayKeys (
	DayID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	DayOfTheWeek VARCHAR(15) NOT NULL UNIQUE
)
GO

-- Create the MeetingTypesKeys Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE MeetingTypesKeys (
	MeetingTypeID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	MeetingTypeName VARCHAR(50) NOT NULL
)
GO

-- Create the SeasonKeys Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE SeasonKeys (
	SeasonID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	SeasonName VARCHAR(15) NOT NULL,
)
GO


-- Create the Grades Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Grades (
	GradeID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	Grade VARCHAR(10) NOT NULL,
	QualityPoints FLOAT(5),
	GradeDescription VARCHAR(100) NOT NULL
)
GO
-- Create the Reasons Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Reasons (
	ReasonID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	ReasonDescription VARCHAR(100) NOT NULL,
)
GO

-- Create the SubAcademicPeriods Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE SubAcademicPeriods (
	SubAcademicPeriodID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	SubAcademicPeriodDescription VARCHAR(100) NOT NULL
)
GO


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	FIRST/SECOND-LEVEL DEPENDENT TABLES

	Subjects, Majors, Buildings, Rooms, AcademicPeriods, 
* * * * * * * * * * * * * * * * * * * * * * * * * * */


-- Create Subjects Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Subjects (
	SubjectID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	SubjectName VARCHAR(200) NOT NULL,
	SubjectAbrev VARCHAR(10) NOT NULL,
	DepartmentID INT NULL, 
	-- Subjects references Departments
	CONSTRAINT FK_Subjects_Departments
	FOREIGN KEY (DepartmentID)
	REFERENCES Departments(DepartmentID)
)
GO

-- Create Majors Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Majors (
	MajorID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	MajorName VARCHAR(200) NOT NULL,
	MajorDepartmentID INT NOT NULL, 

	-- Majors references Departments
	CONSTRAINT FK_Majors_Departments
	FOREIGN KEY (MajorDepartmentID)
	REFERENCES Departments(DepartmentID)
)
GO

-- Create the Buildings Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Buildings (
	BuildingID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	BuildingName VARCHAR(100) NOT NULL,
	BuildingAddress VARCHAR(500) NULL,
	CampusID INT,
	-- Buildings References Campuses
	CONSTRAINT FK_Buildings_Campuses
	FOREIGN KEY (CampusID)
	REFERENCES Campuses(CampusID)

)
GO

-- Create Rooms Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Rooms (
	RoomID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	RoomName VARCHAR(100) NOT NULL,
	BuildingID INT NOT NULL,
	-- Rooms references Buildings
	CONSTRAINT FK_Rooms_Buildings
	FOREIGN KEY (BuildingID)
	REFERENCES Buildings(BuildingID)
)
GO

-- Create AcademicPeriods Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE AcademicPeriods (
	AcademicPeriodID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	AcademicYear INT NOT NULL,
	SeasonID INT NOT NULL,
	-- AcademicPeriods references SeasonKeys
	CONSTRAINT FK_AcademicPeriods_SeasonKeys
	FOREIGN KEY (SeasonID)
	REFERENCES SeasonKeys(SeasonID)
)
GO

-- Create the ConfigSettings Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE ConfigSettings (
	ConfigSettingID INT PRIMARY KEY NOT NULL,
	CurrentAcademicPeriodID INT NOT NULL,
	FullTimeCreditMinimum INT NOT NULL,
	MaxCreditLoadPerSemester INT NOT NULL,
	AcademicProbationGPAThreshold DECIMAL(3,2) NOT NULL,
	ChancellorsHonorListMinimumGPA DECIMAL(3,2) NOT NULL,
	PresidentsHonorListMinimumGPA DECIMAL(3,2) NOT NULL,
	CumLaudeMinimumGPA DECIMAL(3,2) NOT NULL,
	MagnaCumLaudeMinimumGPA DECIMAL(3,2) NOT NULL,
	SummaCumLaudeMinimumGPA DECIMAL(3,2) NOT NULL,
	FreshmanCreditHoursMax INT NOT NULL,
	SophomoreCreditHoursMax INT NOT NULL,
	JuniorCreditHoursMax INT NOT NULL,
	GraduationCreditsRequirement INT NOT NULL,

	-- Only one settings row may ever exist
	CONSTRAINT CH_ConfigSettingID_ConfigSettings
	CHECK (ConfigSettingID = 1),
	-- ConfigSettings references AcademicPeriods
	CONSTRAINT FK_ConfigSettings_AcademicPeriods
	FOREIGN KEY (CurrentAcademicPeriodID)
	REFERENCES AcademicPeriods(AcademicPeriodID)
)
GO

-- Create Students Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Students (
	PersonID INT PRIMARY KEY NOT NULL,
	StartAcademicPeriodID INT NOT NULL,
	EndAcademicPeriodID INT NULL,
	EndReasonID INT NULL,
	-- Students references Persons
	CONSTRAINT FK_Students_Persons
	FOREIGN KEY (PersonID)
	REFERENCES Persons(PersonID),
	-- Students references AcademicPeriods
	CONSTRAINT FK_Students_StartAcademicPeriods
	FOREIGN KEY (StartAcademicPeriodID)
	REFERENCES AcademicPeriods(AcademicPeriodID),
	-- Students references AcademicPeriods
	CONSTRAINT FK_Students_EndAcademicPeriods
	FOREIGN KEY (EndAcademicPeriodID)
	REFERENCES AcademicPeriods(AcademicPeriodID),
	-- Student references Reasons
	CONSTRAINT FK_Students_Reasons
	FOREIGN KEY (EndReasonID)
	REFERENCES Reasons(ReasonID),
	-- Check academic periods being in correct order
	CONSTRAINT CH_StartAcademicPeriodID_EndAcademicPeriodID_Students
	CHECK(StartAcademicPeriodID <= EndAcademicPeriodID)
)
GO


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	JUNCTION TABLES

	Courses, EquivalentCourses, SectionInstructors,
	CourseSections, CourseSectionMeetings, EnrolledStudents, PersonMajors,
	SemestersOnProbation
* * * * * * * * * * * * * * * * * * * * * * * * * * * */


-- Create Courses Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Courses (
	CourseID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	CourseNumber VARCHAR(10) NOT NULL,
	SubjectID INT NOT NULL,
	MinCredits INT NOT NULL,
	MaxCredits INT NULL,
	CourseLevelID INT,
	CIPCode INT NULL,
	GradingModeID INT,
	CourseDescription VARCHAR(4000) NULL,
	PrereqCoreqDescription VARCHAR(4000) NULL,

	-- Courses references Subjects
	CONSTRAINT FK_Courses_Subjects
	FOREIGN KEY (SubjectID)
	REFERENCES Subjects(SubjectID),
	-- Courses references CourseLevels
	CONSTRAINT FK_Courses_CourseLevels
	FOREIGN KEY (CourseLevelID)
	REFERENCES CourseLevels(CourseLevelID),
	-- Courses references GradingModes
	CONSTRAINT FK_Courses_GradingModes
	FOREIGN KEY(GradingModeID)
	REFERENCES GradingModes(GradingModeID),
	-- Check min and max credits being in correct order
	CONSTRAINT CH_MinCredits_MaxCredits
	CHECK(MinCredits <= MaxCredits)
)
GO

-- Create CourseSections Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE CourseSections (
	CourseSectionID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	CourseID INT NOT NULL,
	CourseTitle VARCHAR(500) NULL,
	AcademicPeriodID INT NOT NULL,
	SubAcademicPeriodID INT NOT NULL,
	CRN INT NOT NULL,
	Section VARCHAR(10) NOT NULL,
	MaxEnrolled INT NOT NULL,
	ActualEnrolled INT,
	StatusID INT NOT NULL,
	IsWeb BIT NOT NULL,

	-- CourseSections references Courses
	CONSTRAINT FK_CourseSections_Courses
	FOREIGN KEY (CourseID)
	REFERENCES Courses(CourseID),
	-- CourseSections references AcademicPeriods
	CONSTRAINT FK_CourseSections_AcademicPeriods
	FOREIGN KEY (AcademicPeriodID)
	REFERENCES AcademicPeriods(AcademicPeriodID),
	-- CourseSections references SubAcademicPeriods
	CONSTRAINT FK_CourseSections_SubAcademicPeriods
	FOREIGN KEY (SubAcademicPeriodID)
	REFERENCES SubAcademicPeriods(SubAcademicPeriodID),
	-- CourseSections references Statuses
	CONSTRAINT FK_CourseSections_Statuses
	FOREIGN KEY (StatusID)
	REFERENCES Statuses(StatusID)
)
GO

-- Create SectionInstructors Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE SectionInstructors (
	SectionInstructorID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	InstructorID INT NOT NULL,
	CourseSectionID INT NOT NULL,

	-- SectionInstructors references Instructors
	CONSTRAINT FK_SectionInstructors_Persons
	FOREIGN KEY (InstructorID)
	REFERENCES Persons(PersonID),
	-- SectionInstructors references CourseSections
	CONSTRAINT FK_SectionInstructors_CourseSections
	FOREIGN KEY (CourseSectionID)
	REFERENCES CourseSections(CourseSectionID)
)
GO

-- Create CourseSectionMeetings Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE CourseSectionMeetings (
	CourseSectionMeetingID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	MeetingTypeID INT NOT NULL,
	DayID INT NOT NULL,
	RoomID INT NULL,
	MeetingStartTime TIME(0) NOT NULL,
	MeetingEndTime TIME(0) NOT NULL,
	CourseSectionID INT NOT NULL,

	-- CourseSectionMeetings references CourseSections
	CONSTRAINT FK_CourseSectionMeetings_CourseSections
	FOREIGN KEY (CourseSectionID)
	REFERENCES CourseSections(CourseSectionID),
	-- CourseSectionMeetings references MeetingTypesKeys
	CONSTRAINT FK_CourseSectionMeetings_MeetingTypesKeys
	FOREIGN KEY(MeetingTypeID)
	REFERENCES MeetingTypesKeys(MeetingTypeID),
	-- CourseSectionMeetings references DayKeys
	CONSTRAINT FK_CourseSectionMeetings_DayKeys
	FOREIGN KEY(DayID)
	REFERENCES DayKeys(DayID),
	-- CourseSectionMeetings references Rooms
	CONSTRAINT FK_CourseSectionMeetings_Rooms
	FOREIGN KEY (RoomID)
	REFERENCES Rooms(RoomID),
	-- Checks for meeting times being in correct order
	CONSTRAINT CH_MeetingStartTime_MeetingEndTime
	CHECK(MeetingStartTime < MeetingEndTime)
)
GO

-- Create the SemestersOnProbation Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE SemestersOnProbation (
	SemestersOnProbationID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	PersonID INT NOT NULL,
	AcademicPeriodID INT NOT NULL,

	-- SemestersOnProbation references Persons
	CONSTRAINT FK_SemestersOnProbation_Persons
	FOREIGN KEY (PersonID)
	REFERENCES Persons(PersonID),
	-- SemestersOnProbation references AcademicPeriods
	CONSTRAINT FK_SemestersOnProbation_AcademicPeriods
	FOREIGN KEY (AcademicPeriodID)
	REFERENCES AcademicPeriods(AcademicPeriodID)
)
GO

-- Create the EnrolledStudents Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE EnrolledStudents (
	EnrolledStudentID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	StudentID INT NOT NULL,
	CourseSectionID INT NOT NULL,
	StudentGradeID INT NOT NULL,
	CreditHours INT NOT NULL,
	IsCheating BIT NOT NULL,

	-- EnrolledStudents references Persons
	CONSTRAINT FK_EnrolledStudents_Persons
	FOREIGN KEY (StudentID)
	REFERENCES Persons(PersonID),
	-- EnrolledStudents references CourseSections
	CONSTRAINT FK_EnrolledStudents_CourseSections
	FOREIGN KEY (CourseSectionID)
	REFERENCES CourseSections(CourseSectionID),
	-- EnrolledStudents references Grades
	CONSTRAINT FK_EnrolledStudents_Grades
	FOREIGN KEY (StudentGradeID)
	REFERENCES Grades(GradeID)
)
GO

-- Create the HistoricalNames Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE HistoricalNames (
	HistoricalNameID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	PersonID INT NOT NULL,
	HistoricFName	VARCHAR(100) NOT NULL,
	HistoricMInitial VARCHAR(5),
	HistoricLName	VARCHAR(100) NOT NULL,
	LastUsedAcademicPeriodID INT NOT NULL,

	-- HistoricalNames references Persons
	CONSTRAINT FK_HistoricalNames_Persons
	FOREIGN KEY (PersonID)
	REFERENCES Persons(PersonID),
	-- HistoricalNames references AcademicPeriods
	CONSTRAINT FK_HistoricalNames_AcademicPeriods
	FOREIGN KEY (LastUsedAcademicPeriodID)
	REFERENCES AcademicPeriods(AcademicPeriodID)
)
GO

-- Create the PersonMajors Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE PersonMajors (
	PersonMajorID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	PersonID INT NOT NULL,
	MajorID INT NOT NULL,
	StartAcademicPeriodID INT NOT NULL,
	EndAcademicPeriodID INT NULL,

	-- PersonMajors references Persons
	CONSTRAINT FK_PersonMajors_Persons
	FOREIGN KEY (PersonID)
	REFERENCES Persons(PersonID),
	-- PersonMajors references Majors
	CONSTRAINT FK_PersonMajors_Majors
	FOREIGN KEY (MajorID)
	REFERENCES Majors(MajorID),
	-- PersonMajors references AcademicPeriods
	CONSTRAINT FK_PersonMajors_AcademicPeriodsStart
	FOREIGN KEY (StartAcademicPeriodID)
	REFERENCES AcademicPeriods(AcademicPeriodID),
	-- PersonMajors references AcademicPeriods
	CONSTRAINT FK_PersonMajors_AcademicPeriodsEnd
	FOREIGN KEY (EndAcademicPeriodID)
	REFERENCES AcademicPeriods(AcademicPeriodID),
	-- Checks for academic periods being in correct order
	CONSTRAINT CH_StartAcademicPeriodID_EndAcademicPeriodID_PersonMajors
	CHECK(StartAcademicPeriodID <= EndAcademicPeriodID)
)
GO

-- Create the EquivalentCourses Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE EquivalentCourses (
	EquivalentCoursesID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	CourseID INT NOT NULL,
	EquivalentCourse VARCHAR(15) NOT NULL,

	-- EquivalentCourses references Courses
	CONSTRAINT FK_EquivalentCourses_Courses
	FOREIGN KEY (CourseID)
	REFERENCES Courses(CourseID)
)
GO


/*
	IF WE DECIDE TO DROP EQUIVALENT FOR A COREQ/PREREQ COMBINED TABLE
	PUT IT HERE
	------------------------------------
	--------------------------------------
	-------------------------------------
	--------------------------------------
	-----------------------------------
	-----------------------------------
	------------------------------------
*/


-- Persons Update Trigger
CREATE TRIGGER UpdateNameTrigger
ON Persons
AFTER UPDATE
AS
BEGIN
	-- Stops from sending the ___ rows affected
	SET NOCOUNT ON;

	INSERT INTO HistoricalNames (PersonID, HistoricFName, HistoricMInitial, HistoricLName, LastUsedAcademicPeriodID)
	SELECT	d.PersonID,
			d.PersonFName,
			d.PersonMInitial,
			d.PersonLName,
			CurrentAcademicPeriodID
	FROM DELETED d
		INNER JOIN INSERTED i
			ON i.PersonID = d.PersonID
		CROSS JOIN ConfigSettings
	WHERE	((d.PersonID = i.PersonID) AND
			((d.PersonFName != i.PersonFName) OR
			(ISNULL(d.PersonMInitial, '') != ISNULL(i.PersonMInitial, '')) OR
			(d.PersonLName != i.PersonLName)))
END
GO