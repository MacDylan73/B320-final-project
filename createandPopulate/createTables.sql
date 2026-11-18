/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	createAndPopulateScript.sql
	Purpose:	    Create and populate the Database used for the B320 Final Project
	Created On:	    11/13/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


----------------------------------------------- Remove Existing Tables -----------------------------------------------
DROP TABLE IF EXISTS EnrolledStudents
GO
DROP TABLE IF EXISTS CourseSectionMeetings
GO
DROP TABLE IF EXISTS SectionInstructors
GO
-- Can drop the combination of these two later ------

DROP TABLE IF EXISTS PrerequesiteCourses
GO
DROP TABLE IF EXISTS CorequesiteCourses
GO
-----------------------------------------------------

DROP TABLE IF EXISTS CourseSections
GO
DROP TABLE IF EXISTS Courses
GO
DROP TABLE IF EXISTS Subjects
GO
DROP TABLE IF EXISTS Rooms
GO
DROP TABLE IF EXISTS AcademicPeriods
GO
DROP TABLE IF EXISTS Departments
GO
DROP TABLE IF EXISTS Campuses
GO
DROP TABLE IF EXISTS GradingModes
GO
DROP TABLE IF EXISTS Statuses
GO
DROP TABLE IF EXISTS Instructors
GO
DROP TABLE IF EXISTS Buildings
GO
DROP TABLE IF EXISTS DaysKeys
GO
DROP TABLE IF EXISTS MeetingTypesKeys
GO
DROP TABLE IF EXISTS SeasonKeys
GO
DROP TABLE IF EXISTS SubAcademicPeriods
GO

----------------------------------------------- End Drop Table Script -----------------------------------------------


----------------------------------------------- Create Database Tables -----------------------------------------------

/* * * * * * * * * * * * * * * * * * * * * * * * * * * *
	INDEPENDENT PARENT TABLES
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
	GradeModeDescription VARCHAR(1000) NOT NULL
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
-- Create the Instructors Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Instructors (
	InstructorID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	fullName		VARCHAR(100),
	InstructorFName VARCHAR(100),
	InstructorMInitial VARCHAR(5),
	InstructorLName VARCHAR(100),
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
	CampusID INT,
	------------------------------------
	CONSTRAINT FK_Buildings_Campuses
	FOREIGN KEY (CampusID)
	REFERENCES Campuses(CampusID)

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
	FIRST-LEVEL DEPENDENT TABLES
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
	DepartmentID INT NOT NULL, 
	-- Subjects references Departments
	CONSTRAINT FK_Subjects_Departments
	FOREIGN KEY (DepartmentID)
	REFERENCES Departments(DepartmentID)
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
/* * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	JUNCTION TABLES
* * * * * * * * * * * * * * * * * * * * * * * * * * * */
-- Create Courses Table
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE Courses (
	CourseID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	CourseNumber VARCHAR(20) NOT NULL,
	CourseTitle VARCHAR(20) NOT NULL,
	CampusID INT NOT NULL,
	SubjectID INT NOT NULL,
	GradingModeID INT NOT NULL,
	-- Courses references Campuses
	CONSTRAINT FK_Courses_Campuses
	FOREIGN KEY (CampusID)
	REFERENCES Campuses(CampusID),
	-- Courses references Subjects
	CONSTRAINT FK_Courses_Subjects
	FOREIGN KEY (SubjectID)
	REFERENCES Subjects(SubjectID),
	MinCredits INT NOT NULL,
	MaxCredits INT,
	CourseLevel VARCHAR(2),
	CIPCode INT,
	-- Courses references GradingModes
	CONSTRAINT FK_Courses_GradingModes
	FOREIGN KEY(GradingModeID)
	REFERENCES GradingModes(GradingModeID),
	CourseDescription VARCHAR(4000)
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
	CONSTRAINT FK_SectionInstructors_Instructors
	FOREIGN KEY (InstructorID)
	REFERENCES Instructors(InstructorID),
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



