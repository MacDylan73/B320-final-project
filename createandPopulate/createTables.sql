/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	createAndPopulateScript.sql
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
DROP TABLE IF EXISTS PersonRoles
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
DROP TABLE IF EXISTS AcademicPeriods
GO
DROP TABLE IF EXISTS Departments
GO
DROP TABLE IF EXISTS CourseLevels
GO
DROP TABLE IF EXISTS Persons
GO
DROP TABLE IF EXISTS Roles
GO
DROP TABLE IF EXISTS Grades
GO
DROP TABLE IF EXISTS Statuses
GO
DROP TABLE IF EXISTS SeasonKeys
GO
DROP TABLE IF EXISTS DaysKeys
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

	Departments, CourseLevels, Persons, Roles, Grades, Statuses, Reasons
	SeasonKeys, DaysKeys, Campuses, SubAcademicPeriods, MeetingTypesKeys, GradingModes
* * * * * * * * * * * * * * * * * * * * * * * * * * * */

-- Create the Departments Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Departments (
	DepartmentID INT IDENTITY(1, 1) PRIMARY KEY NOT NULL,
	DepartmentName VARCHAR(200),
	DepartmentAbrev VARCHAR(50),
	DepartmentDescription VARCHAR(2000)
)
GO

-- Create the CourseLevels Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE CourseLevels (
	CourseLevelID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	CourseLevelDescription VARCHAR(100),
)
GO

-- Create the Campuses Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Campuses (
	CampusID INT IDENTITY(1, 1) PRIMARY KEY NOT NULL,
	CampusName VARCHAR(200) NOT NULL,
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
	GradeModeDescription VARCHAR(2000) NOT NULL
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
	PersonFName		VARCHAR(100),
	PersonMInitial VARCHAR(5),
	PersonLName VARCHAR(100)
)
GO

-- Create the DaysKeys Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE DaysKeys (
	DayID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	DayOfTheWeek VARCHAR(15)
)
GO

-- Create the MeetingTypesKeys Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE MeetingTypesKeys (
	MeetingTypeID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	MeetingTypeName VARCHAR(50)
)
GO

-- Create the SeasonKeys Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE SeasonKeys (
	SeasonID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	SeasonName VARCHAR(15),
)
GO

-- Create the Roles Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Roles (
	RoleID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	RoleDescription VARCHAR(100),
)
GO

-- Create the Grades Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Grades (
	GradeID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	Grade VARCHAR(10),
	QualityPoints FLOAT(5),
	GradeDescription VARCHAR(1000)
)
GO
-- Create the Reasons Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Reasons (
	ReasonID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	ReasonDescription VARCHAR(1000),
)
GO

-- Create the SubAcademicPeriods Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE SubAcademicPeriods (
	SubAcademicPeriodsID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	SubAcademicPeriodDescription VARCHAR(50) NOT NULL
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
	SubjectName VARCHAR(200),
	SubjectAbrev VARCHAR(10),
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
	MajorName VARCHAR(200),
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
	BuildingAddress VARCHAR(1000) NULL,
	BuildingCampusID INT,
	-- Buildings References Campuses
	CONSTRAINT FK_Buildings_Campuses
	FOREIGN KEY (BuildingCampusID)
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
	RoomName VARCHAR(25) NOT NULL,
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
	AcademicYear INT,
	-- Had to create this a int to match foreign key
	SeasonID INT NOT NULL,
	-- AcademicPeriods references SeasonKeys
	CONSTRAINT FK_AcademicPeriods_SeasonKeys
	FOREIGN KEY (SeasonID)
	REFERENCES SeasonKeys(SeasonID)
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
	REFERENCES Reasons(ReasonID)
)
GO


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	JUNCTION TABLES

	Courses, EquivalentCourses, SectionInstructors,
	CourseSections, CourseSectionMeetings, EnrolledStudents, PersonMajors, PersonRoles,
	SemestersOnProbation
* * * * * * * * * * * * * * * * * * * * * * * * * * * */


-- Create Courses Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Courses (
	CourseID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	CourseNumber VARCHAR(20) NOT NULL,
	SubjectID INT NOT NULL,
	MinCredits INT NOT NULL,
	MaxCredits INT NULL,
	CourseLevelID INT NOT NULL,
	CIPCode INT NULL,
	GradingModeID INT NOT NULL,
	CourseDescription VARCHAR(4000) NULL,
	PrerequesiteDescription VARCHAR(4000) NULL,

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
	AcademicPeriod INT NOT NULL,
	SubAcademicPeriod INT NOT NULL,
	CRN INT,
	Section VARCHAR(10),
	MaxEnrolled INT,
	ActualEnrolled INT,
	StatusID INT NOT NULL,
	IsWeb BIT,

	-- CourseSections references Courses
	CONSTRAINT FK_CourseSections_Courses
	FOREIGN KEY (CourseID)
	REFERENCES Courses(CourseID),
	-- CourseSections references AcademicPeriods
	CONSTRAINT FK_CourseSections_AcademicPeriods
	FOREIGN KEY (AcademicPeriod)
	REFERENCES AcademicPeriods(AcademicPeriodID),
	-- CourseSections references SubAcademicPeriods
	CONSTRAINT FK_CourseSections_SubAcademicPeriods
	FOREIGN KEY (SubAcademicPeriod)
	REFERENCES SubAcademicPeriods(SubAcademicPeriodsID),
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
	CourseSectionMeetingsID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	CourseSectionID INT NOT NULL,
	MeetingTypeID INT NOT NULL,
	DayID INT NOT NULL,
	RoomID INT NOT NULL,
	MeetingStartTime TIME NOT NULL,
	MeetingEndTime TIME NOT NULL,

	-- CourseSectionMeetings references CourseSections
	CONSTRAINT FK_CourseSectionMeetings_CourseSections
	FOREIGN KEY (CourseSectionID)
	REFERENCES CourseSections(CourseSectionID),
	-- CourseSectionMeetings references MeetingTypesKeys
	CONSTRAINT FK_CourseSectionMeetings_MeetingTypesKeys
	FOREIGN KEY(MeetingTypeID)
	REFERENCES MeetingTypesKeys(MeetingTypeID),
	-- CourseSectionMeetings references DaysKeys
	CONSTRAINT FK_CourseSectionMeetings_DaysKeys
	FOREIGN KEY(DayID)
	REFERENCES DaysKeys(DayID),
	-- CourseSectionMeetings references Rooms
	CONSTRAINT FK_CourseSectionMeetings_Rooms
	FOREIGN KEY (RoomID)
	REFERENCES Rooms(RoomID)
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
	StudentGradeID INT NULL,
	CreditHours INT,
	IsCheating BIT,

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

-- Create the PersonRoles Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE PersonRoles (
	PersonRolesID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	PersonID INT NOT NULL,
	RoleID INT NOT NULL,
	RoleStartAcademicPeriodID INT NULL,
	RoleEndAcademicPeriodID INT NULL,
	EndReasonID INT NULL,

	-- PersonRoles references Persons
	CONSTRAINT FK_PersonRoles_Persons
	FOREIGN KEY (PersonID)
	REFERENCES Persons(PersonID),
	-- PersonRoles references Roles
	CONSTRAINT FK_PersonRoles_Roles
	FOREIGN KEY (RoleID)
	REFERENCES Roles(RoleID),
	-- PersonRoles references AcademicPeriods
	CONSTRAINT FK_PersonRoles_AcademicPeriodsStart
	FOREIGN KEY (RoleStartAcademicPeriodID)
	REFERENCES AcademicPeriods(AcademicPeriodID),
	-- PersonRoles references AcademicPeriods
	CONSTRAINT FK_PersonRoles_AcademicPeriodsEnd
	FOREIGN KEY (RoleEndAcademicPeriodID)
	REFERENCES AcademicPeriods(AcademicPeriodID),
	-- PersonRoles references Reasons
	CONSTRAINT FK_PersonRoles_Reasons
	FOREIGN KEY (EndReasonID)
	REFERENCES Reasons(ReasonID)
)
GO

-- Create the PersonMajors Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE PersonMajors (
	PersonMajorsID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	PersonID INT NOT NULL,
	MajorID INT NOT NULL,
	StartAcademicPeriodID INT NOT NULL,
	EndAcademicPeriodID INT NOT NULL,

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
	REFERENCES AcademicPeriods(AcademicPeriodID)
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
	EquivalentCourseID VARCHAR(15) NOT NULL,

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



