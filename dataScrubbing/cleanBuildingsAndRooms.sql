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

SELECT * FROM tempBuildings



-- v1 buildings block
----------------------------------------------- Buildings Insert -----------------------------------------------
SET IDENTITY_INSERT Buildings ON
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (1,'CLIN2');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (2,'BMHOSP');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (3,'RHP');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (4,'365R');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (5,'GRAY');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (6,'BEAUDO');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (7,'CFA');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (8,'MSCIE');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (9,'BGRNHS');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (10,'WALTSN');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (11,'CMPCTR');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (12,'SAND');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (13,'WALTM');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (14,'BLUFHS');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (15,'VAD');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (16,'SCITEC');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (17,'ETVLC');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (18,'RECCTR');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (19,'LIBR2');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (20,'SIC');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (21,'ARTS');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (22,'1100BO');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (23,'HHHC');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (24,'OLDFPL');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (25,'HARG');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (26,'OSP');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (27,'S300');
INSERT INTO Buildings(BuildingID,BuildingName) VALUES (28,'NWCSTL');
SET IDENTITY_INSERT Buildings OFF
----------------------------------------------- End Buildings Insert -----------------------------------------------









