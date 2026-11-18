CREATE TABLE Grades (
	GradeID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	GradeDescription VARCHAR(1000),
)
GO

-- https://sc.edu/about/offices_and_divisions/registrar/transcripts_and_records/grade_point_scale/

SET IDENTITY_INSERT Grades ON
INSERT INTO Grades(GradeID, GradeDescription) VALUES (1, 
SET IDENTITY_INSERT Grades OFF

