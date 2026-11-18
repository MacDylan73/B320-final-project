drop table if exists roles
go

CREATE TABLE Roles (
	RoleID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	RoleDescription VARCHAR(100),
)
GO

SET IDENTITY_INSERT Roles ON
INSERT INTO Roles(RoleID, RoleDescription) VALUES (1, 'Student')
INSERT INTO Roles(RoleID, RoleDescription) VALUES (2, 'Professor')
INSERT INTO Roles(RoleID, RoleDescription) VALUES (3, 'Alumni')
SET IDENTITY_INSERT Roles OFF

SELECT *
FROM Roles