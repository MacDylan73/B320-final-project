/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	cleanReasons.sql
	Purpose:	Cleans and prepares reasons data to be inserted into Reasons table
	Created On:	11/18/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


CREATE TABLE Reasons (
	ReasonID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	ReasonDescription VARCHAR(1000),
)
GO
SET IDENTITY_INSERT Reasons ON
INSERT INTO Reasons(ReasonID, ReasonDescription) VALUES (1, 'Graduated')
INSERT INTO Reasons(ReasonID, ReasonDescription) VALUES (2, 'Transferred')
INSERT INTO Reasons(ReasonID, ReasonDescription) VALUES (3, 'Expelled')
SET IDENTITY_INSERT Reasons OFF

SELECT *
FROM Reasons