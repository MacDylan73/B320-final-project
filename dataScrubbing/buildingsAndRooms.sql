/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	buildingsAndRooms.sql
	Purpose:	Cleans and inserts buildings and rooms data into Buildings and Rooms tables
	Created On:	11/13/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
	Notes:		Assumes tables are already created
				Building and room information only available from RAWcourseOfferings data
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


-- Raw Data
SELECT Building, Room 
FROM RAWcourseOfferings

SELECT DISTINCT Building, Room
FROM RAWcourseOfferings
ORDER BY Room

-- Mock Building and Room Tables
DROP TABLE IF EXISTS tempRooms
DROP TABLE IF EXISTS tempBuildings

CREATE TABLE tempBuildings (
	BuildingID INT IDENTITY(1,1) PRIMARY KEY,
	BuildingName VARCHAR(10)
)
GO


CREATE TABLE tempRooms (
	RoomID INT IDENTITY(1,1) PRIMARY KEY,
	RoomName VARCHAR(10),
	BuildingID INT
)
GO


-- Insert Buildings
INSERT INTO tempBuildings
SELECT DISTINCT Building
FROM RAWcourseOfferings
WHERE	(Building IS NOT NULL) 
		AND (Building != 'WEB')
		AND (Building != 'CHECK')
		AND (Building != '2WEB')
		AND (Building != 'WEB2')


-- Buildings Populated
SELECT * FROM tempBuildings;


SELECT * FROM tempRooms;
-- Insert RoomNames
WITH pairs AS (
SELECT DISTINCT Room r, Building b
FROM RAWcourseOfferings
WHERE	(Room IS NOT NULL) 
		AND (Room != 'WEB')
		AND (Room != 'SYLLABUS')
		AND (Room != 'BEAUFORT'))
INSERT INTO tempRooms (RoomName, BuildingID)
SELECT r, tb.BuildingID
FROM tempBuildings tb
	INNER JOIN pairs 
		ON tb.BuildingName = pairs.b



-- Insert Room BuildingIDs
SELECT DISTINCT Building, Room 
FROM RAWcourseOfferings r
	INNER JOIN tempBuildings t
		ON t.BuildingName = r.Building













