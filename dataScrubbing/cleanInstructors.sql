/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	cleanInstructors.sql
	Purpose:	Cleans and prepares instructor data to be inserted into Instructors table
	Created On:	11/13/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
	Notes:		Dated - instructors data migrated into Persons table as of 11/23/2026
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


-- Create Temp Raw Professors Table
DROP TABLE IF EXISTS tempInstructors

CREATE TABLE tempInstructors (
	InstructorID	INT IDENTITY(1,1) PRIMARY KEY,
	fullName		VARCHAR(100),
	firstName		VARCHAR(100),
	middleInit		VARCHAR(5),
	lastName		VARCHAR(100)
)
GO


-- Full table selects
SELECT DISTINCT Professor FROM RAWcourseOfferings;

SELECT * FROM tempInstructors;


-- Insert full names
INSERT INTO tempInstructors (fullName)
SELECT DISTINCT Professor 
FROM RawcourseOfferings
WHERE Professor IS NOT NULL;


-- Insert last names
WITH lNameTemp AS (
SELECT InstructorID, SUBSTRING(fullName, 1, CHARINDEX(',', fullName) - 1) AS LastName
FROM tempInstructors)
UPDATE tempInstructors
SET tempInstructors.lastName = lNameTemp.LastName
FROM tempInstructors
	INNER JOIN lNameTemp 
		ON tempInstructors.InstructorID = lNameTemp.InstructorID;


-- Insert Middle Initials
WITH mInitTemp AS (
SELECT InstructorID, SUBSTRING(fullName, CHARINDEX('.', fullName) - 1, CHARINDEX('.', fullName)) AS mInit
FROM tempInstructors
WHERE SUBSTRING(fullName, CHARINDEX(', ', fullName) + 2) LIKE '% %.')
UPDATE tempInstructors
SET tempInstructors.middleInit = mInitTemp.mInit
FROM tempInstructors
	INNER JOIN mInitTemp	
		ON tempInstructors.InstructorID = mInitTemp.InstructorID;


-- Insert First Names
WITH fNamesTemp AS (
	SELECT	InstructorID, 
			SUBSTRING(fullName, CHARINDEX(',', fullName) + 2) AS firstName
	FROM tempInstructors
	WHERE SUBSTRING(fullName, CHARINDEX(', ', fullName) + 2) NOT LIKE '% %.'
UNION
	SELECT	InstructorID, 
			SUBSTRING(SUBSTRING(fullName, CHARINDEX(',', fullName) + 2), 1, len(SUBSTRING(fullName, CHARINDEX(',', fullName) + 2)) - 3)
			AS firstName
	FROM tempInstructors
	WHERE SUBSTRING(fullName, CHARINDEX(', ', fullName) + 2) LIKE '% %.')
UPDATE tempInstructors
SET tempInstructors.firstName = fNamesTemp.firstName
FROM tempInstructors
	INNER JOIN fNamesTemp
		ON tempInstructors.InstructorID = fNamesTemp.InstructorID


-- Final Check
SELECT DISTINCT Professor FROM RAWcourseOfferings;

SELECT * FROM tempInstructors; 


/*
Note: Remove the two '.' middle names (IDS 29, 612), fix the III in first name (ID 49), Fix duplicate initial first name (ID 222)
manually from insert block.  

Also deleted IDs 120 and 193 (assuming it is female changing name getting married)
Also deleted IDs 28 and 432 (names duplicated with and without middle init, keeping the one with init)
*/


/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Exploration/Testing Code Only Below
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


-- Found Lastname + First and Middle Init
WITH Profs AS (
SELECT DISTINCT Professor AS FullNames
FROM RAWcourseOfferings
) 
SELECT	SUBSTRING(FullNames, CHARINDEX(', ', FullNames) + 2) AS FirstName,	-- First and Middle
		SUBSTRING(FullNames, 1, CHARINDEX(',', FullNames) - 1) AS LastName	-- Last
FROM Profs;


-- More Testing
WITH Profs AS (
SELECT DISTINCT Professor AS FullNames
FROM RAWcourseOfferings
) 
SELECT	SUBSTRING(FullNames, CHARINDEX('.', FullNames) - 1, CHARINDEX('.', FullNames)) AS FirstName	-- First and Middle
FROM Profs
WHERE SUBSTRING(FullNames, CHARINDEX(', ', FullNames) + 2) LIKE '% %.'



-- Old Instructors Insert changing to Persons Table -- testing only
CREATE TABLE Instructors(
	InstructorID INT IDENTITY(1,1) NOT NULL,
	InstructorFName VARCHAR(100) NOT NULL,
	InstructorMInitial VARCHAR(5) NULL,
	InstructorLName VARCHAR(100) NOT NULL)

----------------------------------------------- Instructors -----------------------------------------------
SET IDENTITY_INSERT Instructors ON
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (1,'Alayne','F.','Galbreath');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (2,'Susan','J.','Roos');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (3,'Tessa','S.','Swehla');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (4,'Brandon','J.','Wright');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (5,'David','S.','Simmons');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (6,'Heather','L.','Thornton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (7,'Sasha','S.','Horne Hirshout');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (8,'William','K.','Bowers');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (9,'Chelsea','M.','Ponce');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (10,'Tabitha','L.','Safdi');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (11,'Erin','B.','Scott');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (12,'Jose Luis','C.','Iglesias');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (13,'Paul','A.','Taylor');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (14,'Jill','E.','Caldwell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (15,'Thomas',NULL,'Henz');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (16,'Jenna',NULL,'Prokopovich');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (17,'Stephania',NULL,'Bolden');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (18,'Djuanna','M.','Brockington');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (19,'Dana',NULL,'Durham');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (20,'Rachel','K.','Moss');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (21,'Andrietta','W.','Barnett');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (22,'Brian','E.','Carey');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (23,'Jennifer',NULL,'D''Antonio');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (24,'Barbara','A.','Nash');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (25,'Quin','T.','Monahan');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (26,'Gordon','D.','Sproul');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (27,'Christopher',NULL,'Maraffi');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (28,'Brittany',NULL,'Gordon');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (29,'Cindy','J.','Lahar');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (30,'Benjamin','J.','Nelson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (31,'William','L.','Eubanks');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (32,'Matthew','L.','King');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (33,'William','W.','McAdams');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (34,'Danielle',NULL,'Schneider');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (35,'Gregory','P.','Hollis');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (36,'Evan','L.','Welsh');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (37,'Ellen','M.','Brock');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (38,'Randolph',NULL,'Lamkin');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (39,'Beda','E.','Alvarez');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (40,'Andrew','J.','Borders');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (41,'John','R.','Bowen');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (42,'Sidney','V.','Jones');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (43,'Jalen','M.','Manor');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (44,'Manuel','J.','Sanders');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (45,'Alois','K.','Weidinger');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (46,'Swati',NULL,'Debroy');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (47,'Tressa',NULL,'Hall');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (48,'John','Q.','Marshall III');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (49,'Robert','J.','Ackerman');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (50,'Florence','T.','Kamradt');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (51,'Beth','H.','Hallisy');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (52,'Martha','L.','McIlveene');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (53,'Amber','M.','Wing');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (54,'Candace','L.','Bruder');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (55,'Laura','D.','Councell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (56,'Lukasz','D.','Pawelek');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (57,'Rebecca','K.','Capello');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (58,'Alexander','R.','Sanchez');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (59,'Abbey','D.','Toot');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (60,'Ann-Marie',NULL,'Adams');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (61,'Leslie','R.','Collins');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (62,'Deborah','L.','Logan');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (63,'Ida','T.','Ronaszegi');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (64,'Linda','B.','Wilson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (65,'Tracy',NULL,'Cheatham');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (66,'Leon','M.','Ember');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (67,'Courtney','H.','Grile');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (68,'Maria',NULL,'Kramer');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (69,'Cynthia','L.','Bassett');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (70,'Deonne','G.','Yeager');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (71,'Judith','S.','Blahut');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (72,'Kathryn','I.','Hoy');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (73,'James',NULL,'Pelletier');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (74,'Theodora','H.','Light');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (75,'Eric','W.','Montie');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (76,'Carlos','V.','Cave');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (77,'Tyler',NULL,'Butcher');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (78,'Alison','K.','Chambers');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (79,'Shannon',NULL,'Vane');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (80,'Kate','E.','Vermilyea');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (81,'Diane','H.','Bartlett');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (82,'Joseph','P.','Cunningham');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (83,'Holli','L.','Lancaster');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (84,'Carol','A.','Tarr');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (85,'Valerie','J.','Benn');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (86,'Paul','H.','Comitz');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (87,'Kathryn','R.','Madden');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (88,'Juanita',NULL,'Singleton-Murray');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (89,'Brittany','S.','Culbertson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (90,'Linnea',NULL,'Lee');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (91,'Kelly','A.','Bouthillet');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (92,'Joan','M.','Davis-Wright');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (93,'Vicki','L.','Gardner');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (94,'Ana','C.','Teixeira');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (95,'Jennifer','L.','Fairchild');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (96,'Suzanne','L.','Gibson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (97,'Janae',NULL,'Barberio');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (98,'Michael',NULL,'Lovecchio');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (99,'Benjamin',NULL,'Brame');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (100,'John','B.','Cannon');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (101,'Brandon',NULL,'Cosley');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (102,'Michelene','R.','Seabrook');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (103,'Charles','R.','Barton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (104,'Edward','L.','Heberling');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (105,'Mary','C.','Rizzi');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (106,'Jackson',NULL,'Hooten');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (107,'Mary','A.','Jarmulowicz');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (108,'Chad','R.','Penner');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (109,'Morgan','P.','Edmunds');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (110,'Kyra','L.','Hartley');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (111,'Emily','Y.','Kristoff');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (112,'Serkan',NULL,'Catma');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (113,'Sheilia','R.','Goodwin');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (114,'Agnes',NULL,'Sweeney');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (115,'Gia',NULL,'Fazio');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (116,'Lynne','M.','Hutchison');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (117,'Kimberly',NULL,'Todd');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (118,'Laura','L.','Von Harten');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (119,'Najmah',NULL,'Thomas');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (120,'Samantha','N.','Kennelly');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (121,'Meldon',NULL,'Hollis');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (122,'Jon','P.','Parks');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (123,'Niasia',NULL,'Smalls');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (124,'Agnieszka','Z.','Abraham');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (125,'Camoosha',NULL,'Bell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (126,'Cynthia',NULL,'Flowers');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (127,'Gloria','G.','Holmes');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (128,'Audrey','R.','Dawson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (129,'Thomas','E.','Lewis');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (130,'Kathryn','E.','Jones');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (131,'Karen','A.','Achico');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (132,'Mary','C.','Trask');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (133,'Jana','L.','Wheeler');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (134,'Robert','H.','Landrum');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (135,'Juli',NULL,'Amsden');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (136,'Barbara','H.','Cifaldi');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (137,'Firuz',NULL,'Demir');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (138,'Christa','J.','Guicherit');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (139,'James','E.','Dotherow');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (140,'Robert','C.','Huemme');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (141,'Kim','L.','Keats');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (142,'Chelsea',NULL,'Jimenez');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (143,'Theresa','N.','Rough');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (144,'Rebecca','A.','Randazzo');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (145,'Jennifer',NULL,'Edwards');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (146,'Jeffrey','D.','Leblanc');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (147,'Timothy','J.','Quickmire');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (148,'Sarah','E.','Slye');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (149,'April','A.','Wolfe');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (150,'Jeremy',NULL,'Willard');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (151,'Travis','E.','Draud');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (152,'Crystal',NULL,'Daugherty');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (153,'Terry','N.','Drawdy');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (154,'Charles','L.','Garbarino');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (155,'Daniel','B.','Lambert');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (156,'Yiming',NULL,'Ji');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (157,'Amy','E.','Leaphart');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (158,'David','L.','Cherry');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (159,'Jan','R.','Holt');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (160,'Jodi','L.','Knorr');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (161,'Sarah','N.','Lucas');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (162,'Virginia','G.','Pratt');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (163,'Amber','M.','Shirley');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (164,'Charles','L.','Spirrison');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (165,'Emilee',NULL,'Brown');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (166,'Daniel',NULL,'Morgan');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (167,'James','M.','Shinn');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (168,'Larry','J.','Webster');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (169,'Agata',NULL,'Marzec');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (170,'Courtney','D.','Humes');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (171,'Terri','A.','Betris');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (172,'Amber',NULL,'Lee');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (173,'Volkan',NULL,'Sevim');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (174,'Brian','A.','Canada');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (175,'Edward','L.','D''Antonio');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (176,'Chenjie',NULL,'Zhang');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (177,'Kevin','C.','Dopf');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (178,'Hilary',NULL,'George');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (179,'Jacqueline','J.','Batey');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (180,'Angelo','A.','Falgiani');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (181,'Ashley','L.','Hamm');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (182,'Joshua','C.','Lockhart');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (183,'Karen','A.','Holderfield');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (184,'Juanita','I.','Villena-Alvarez');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (185,'Aubrey',NULL,'Whewell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (186,'Sean','M.','Barth');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (187,'Susan','E.','Beverung');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (188,'Jerri','A.','Husch');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (189,'Karey',NULL,'Perkins');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (190,'Renarta','H.','Tompkins');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (191,'Charlotte','H.','Beck');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (192,'Christine',NULL,'Brown');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (193,'William','M.','Buco');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (194,'Amy',NULL,'Locklin');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (195,'Ellen','C.','McClure');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (196,'Peter','J.','Mundey');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (197,'Chad','L.','Beauchamp');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (198,'Grace','P.','Berrigan');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (199,'Catherine','F.','Runyan');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (200,'Nadine',NULL,'Russell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (201,'Pia',NULL,'Ryan');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (202,'Andrew','J.','Gummow');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (203,'Megan','N.','Newton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (204,'Aurel','E.','Stuart');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (205,'Sarah','L.','Beachkofsky');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (206,'Ryan','J.','Hanscom');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (207,'Mitchell','P.','Miegel');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (208,'John','P.','Blair');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (209,'Matthew','J.','Dickman');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (210,'Julie',NULL,'Satterfield-Price');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (211,'Carol','A.','Weir');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (212,'Michelle','L.','Barnes');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (213,'P. Ellen',NULL,'Malphrus');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (214,'Ian','B.','Gibson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (215,'Jessica','W.','Bryan');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (216,'Ian','K.','Deneeve');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (217,'Julia','E.','Macfarland');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (218,'Kari',NULL,'Mau');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (219,'W.','D.','Folsom');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (220,'Kasia','A.','Pawelek');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (221,'Angela',NULL,'Peery');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (222,'Brian','J.','Cudahy');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (223,'Flowrence Nikitha',NULL,'Dirisipamu');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (224,'Christoph','A.','Vogel');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (225,'Michael','P.','Johns');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (226,'Mary','K.','Maxwell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (227,'Meagan','R.','Youmans');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (228,'Duncan','G.','Aspinwall-Winter');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (229,'John','J.','Leadem');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (230,'Caroline',NULL,'Sawyer');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (231,'Millette','L.','Tucker');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (232,'Lisa','V.','Ciresi');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (233,'Pamela','C.','Hoel');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (234,'Mary','E.','Flowers');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (235,'Giuliana',NULL,'Gusmaroli');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (236,'Pamela',NULL,'Hollinger');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (237,'Jessica','M.','Lowther');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (238,'Dustin',NULL,'Michael');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (239,'Amy','C.','Kunkle');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (240,'Katrina',NULL,'Kiernan');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (241,'Lauren','K.','Lang');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (242,'Stephanie',NULL,'McCallister');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (243,'Robert','J.','Michatek');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (244,'Matthew','R.','Carrington');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (245,'Emma','M.','Barnes Mcclure');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (246,'Joleesa','A.','Johnson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (247,'Ashlie','C.','Gavant');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (248,'Christopher','B.','Love');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (249,'Brian',NULL,'Knop');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (250,'Melissa','M.','McNulty');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (251,'Howard','S.','Becker');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (252,'Christopher','T.','Robinson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (253,'Sean',NULL,'Kingsbury');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (254,'Charles','P.','Weatherhead');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (255,'Warren',NULL,'Cobb');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (256,'Shantanique','K.','Givens-Franklin');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (257,'Danelle',NULL,'Lejeune');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (258,'Gwen','D.','Myers');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (259,'Diana','L.','Lotz');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (260,'Gary','S.','McCulloch');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (261,'Jill','A.','Long');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (262,'Carole','T.','Ingram');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (263,'Kelly',NULL,'Prestby');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (264,'Cristina',NULL,'Rodriquez');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (265,'Shawn',NULL,'Layton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (266,'Natalee','D.','Reese');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (267,'Mason','S.','Deinema');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (268,'Leigha','M.','Robinson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (269,'Melanie','J.','Florencio');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (270,'Tiffany-Dawn','A.','Hamilton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (271,'Luke','B.','Higgins');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (272,'Rose',NULL,'Kearney-Nunnery');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (273,'Eva','M.','Smith');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (274,'Robin','T.','Byerly');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (275,'Karen','E.','Olsson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (276,'Katie','L.','Godowns');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (277,'Sue','C.','Golabek');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (278,'Daniel','T.','Pettay');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (279,'Mary','H.','Roseneau');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (280,'Olivia','S.','Morris');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (281,'Dominic',NULL,'Viola');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (282,'Amy','E.','Abbott');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (283,'Nancy','L.','Reading');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (284,'Richard','D.','Cameron');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (285,'Amiri',NULL,'Farris');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (286,'Melodie','A.','Hunnicutt');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (287,'Joseph','L.','Staton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (288,'Richard','J.','Horner');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (289,'William','F.','Oakley');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (290,'Joseph','D.','Vermilyea');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (291,'Earl','W.','Shinn');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (292,'Nicholas','H.','Smith');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (293,'Inelisa','M.','Fenderson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (294,'John','B.','Ross');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (295,'Teresa','S.','Burckhalter');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (296,'Michael',NULL,'Dubose');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (297,'John',NULL,'Fakunding');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (298,'Alison','M.','Mathe');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (299,'Anna','C.','Ptacin');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (300,'Nora','K.','Weatherhead');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (301,'Susana',NULL,'Hernandez');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (302,'Stephen','E.','Rogers');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (303,'Carmen','E.','Brown');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (304,'Margaret','V.','Barry');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (305,'Jeffrey',NULL,'Jones');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (306,'Christopher','A.','Robinson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (307,'Laura','A.','Kirkpatrick');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (308,'Elizabeth',NULL,'Ricardo');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (309,'William',NULL,'Deaton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (310,'James','M.','Hennigan');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (311,'Kimberly',NULL,'Dudas');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (312,'Sarah',NULL,'Owen');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (313,'Kimberly','B.','Ritchie');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (314,'Colleen',NULL,'Beck-Ungvarsky');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (315,'Deleon',NULL,'Johnson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (316,'Kimberly','E.','Simmons');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (317,'Amy','M.','Sullivan');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (318,'Lawrence',NULL,'Shao');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (319,'Matthew',NULL,'Heightland');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (320,'Laura','A.','Lienert');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (321,'Stephen','R.','Schutz');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (322,'Catherine',NULL,'Snoddy');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (323,'Patricia','A.','Fall');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (324,'Michael','E.','Foss');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (325,'Thomas','R.','Rochon');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (326,'Alice','R.','Holland');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (327,'Alyssa','B.','Powell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (328,'Dawn','M.','Robinson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (329,'William','P.','Boyle');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (330,'Sarah','E.','Norton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (331,'Paul','G.','Simon');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (332,'Peter','E.','Swift');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (333,'Wayne',NULL,'Heath');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (334,'Angela','D.','Simmons');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (335,'Samantha','J.','Haering');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (336,'Ahron','J.','Mack');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (337,'Melody','D.','Reibel');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (338,'Barry','O.','Long');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (339,'Suzanne','A.','Wurster');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (340,'Deborah','P.','Merwin');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (341,'Shannan',NULL,'Rosenthal');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (342,'Justin',NULL,'Shelley');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (343,'Bryan',NULL,'Dennis');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (344,'Robert',NULL,'Gentzler');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (345,'Joanne',NULL,'Kuehn');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (346,'James',NULL,'Sidletsky');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (347,'Brett','A.','Borton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (348,'Kenan',NULL,'Caymaz');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (349,'John',NULL,'Chiacchiero');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (350,'Tavis','J.','Glassman');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (351,'Sarah','D.','Hull');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (352,'Timothy','M.','James');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (353,'Piyaphol',NULL,'Phoungphol');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (354,'Heather',NULL,'Shay');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (355,'Andrew','K.','Garinger');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (356,'Amanda',NULL,'McDuffie');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (357,'Summer','C.','Roberts');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (358,'Rebecca','C.','O''Sullivan');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (359,'Joseph','J.','Bartoletta');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (360,'Melba','M.','Biddell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (361,'Whitney',NULL,'Bishop');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (362,'Carmen','B.','Farrell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (363,'Lynn',NULL,'Capozzoli');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (364,'Melody','P.','Crews');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (365,'Courtney','E.','Hampson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (366,'Timothy','J.','Hogenboom');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (367,'Laura','F.','Rychalsky');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (368,'Cecelia','C.','Walsh-Russo');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (369,'Stephen',NULL,'Wise');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (370,'Patricia',NULL,'Zientek');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (371,'Lori','A.','Munaco');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (372,'Ellen','H.','Williams');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (373,'Xiaomei',NULL,'Zhang');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (374,'Peter','D.','Moore');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (375,'Patricia','A.','Slachta');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (376,'Paul','G.','Cook');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (377,'Kyle','J.','Messick');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (378,'Tyler',NULL,'Cieplowski');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (379,'Andrea','A.','Banbury');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (380,'Lauren','N.','Hoffer');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (381,'Wendy','L.','Blanchard-Creason');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (382,'David','A.','Downey');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (383,'Wesla','L.','Fletcher');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (384,'Anna','T.','Meriwether');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (385,'Anna','M.','Smigelski');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (386,'Cynthia','L.','Sturgis');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (387,'Lori','J.','Vargo');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (388,'Laura','M.','Bessent');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (389,'Lionel','B.','Staples');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (390,'Elizabeth','A.','Byrd');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (391,'Dafina','M.','Cooper Ward');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (392,'Sandra','K.','Knapp');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (393,'Amalia','C.','Jones');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (394,'Vicki','A.','Martin');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (395,'Caroline','A.','Summa');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (396,'Alicia',NULL,'Davis');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (397,'Alyssa',NULL,'Albro');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (398,'Sarah','E.','Seim');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (399,'George','J.','Pate');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (400,'Matthew',NULL,'Sobel');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (401,'Mercer','R.','Brugler');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (402,'Sarah',NULL,'Davis');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (403,'Michael',NULL,'Turner');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (404,'Susan','C.','Williams');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (405,'Allan','J.','Costa');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (406,'Kathryn',NULL,'Kinyon');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (407,'Rena','L.','Kratky');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (408,'Jennifer',NULL,'Emswiler');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (409,'Christine','M.','Estell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (410,'Joseph','S.','Coccia');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (411,'Lynne','L.','Ornes');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (412,'William','A.','Spetrino');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (413,'Jody','A.','Thompson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (414,'Kelly',NULL,'Cooley');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (415,'Thomas','B.','Fryer');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (416,'James','M.','Griesse');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (417,'Heather','K.','Brabham');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (418,'Atul','M.','Gupta');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (419,'Paige','N.','Madrid');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (420,'Jacqueline','M.','Rosswurm');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (421,'Anton',NULL,'Abraham');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (422,'Teresa','M.','Carroll');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (423,'Lindsay','M.','Delaney');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (424,'Emily','H.','Deming');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (425,'Sarah','C.','Swofford');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (426,'Brigitte',NULL,'Ziobrowski');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (427,'Michelle','S.','Gordon');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (428,'Jena','L.','Chojnowski');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (429,'Blair','E.','Devries');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (430,'Keri',NULL,'Olivetti');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (431,'Kishwar',NULL,'Ahmed');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (432,'Gary','A.','Sutton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (433,'Mary',NULL,'Darden');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (434,'Rhonda',NULL,'Mincey');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (435,'Wayne','R.','Lilley');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (436,'Lynn','W.','McGee');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (437,'John','A.','Mills');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (438,'Carly','F.','Morman');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (439,'Barbara','C.','Overton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (440,'Daniel',NULL,'Strohecker');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (441,'Cassandra','L.','Critchlow');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (442,'Jay',NULL,'Harris');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (443,'Mollie','E.','Barnes');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (444,'Carey','J.','Fitzgerald');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (445,'Robert','E.','Kilgore');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (446,'Morgan','A.','Smith');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (447,'Nikita','M.','Burks-Hale');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (448,'Dean','E.','Bushey');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (449,'Richard','A.','Heiens');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (450,'Melissa',NULL,'Jacobs');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (451,'Fred','M.','Beasley');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (452,'Gordon',NULL,'Haist');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (453,'Kimberly',NULL,'King');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (454,'Joanne','L.','Smith');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (455,'Kimberly','K.','Cavanagh');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (456,'Gary','T.','Brooks');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (457,'Sherry',NULL,'Lott');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (458,'Debra','L.','Albanese');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (459,'Rachel','L.','Burns');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (460,'Doriann','H.','Dennison');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (461,'Joel','R.','Iliff');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (462,'Stacie','M.','Brewer');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (463,'Rachel','E.','Hoover');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (464,'Emily','M.','Webb');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (465,'Diane','M.','Yeoman');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (466,'Akira',NULL,'Iwasa');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (467,'Stephen','J.','Oconnor');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (468,'Mark','A.','Melvin');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (469,'Aditi',NULL,'Mitra');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (470,'Trisha','M.','Zehrung');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (471,'Nanette','J.','Faciszewski');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (472,'Cortney','S.','Grubbs');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (473,'Renee',NULL,'Mann');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (474,'Joseph','B.','Morris');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (475,'Kayla','C.','Berrios');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (476,'Stephen','A.','Borgianini');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (477,'Salome','L.','Krebs');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (478,'Jill','M.','McAden');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (479,'Kristen','N.','Hall');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (480,'Heather',NULL,'Lepage');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (481,'Deanna','R.','Bredwell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (482,'Lee-Ann',NULL,'Halbert');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (483,'Meagan','C.','Youmans');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (484,'Virginia','G.','Crews');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (485,'Davide',NULL,'Fusi');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (486,'Christopher',NULL,'Harrison');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (487,'Angela','L.','Nadeau');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (488,'Christina',NULL,'Beall');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (489,'Zachary','C.','Evans');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (490,'Connie','A.','Griffin');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (491,'Elizabeth','L.','Johnson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (492,'Ashley','N.','Ferguson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (493,'William','J.','Thrasher');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (494,'Colleen',NULL,'Harris');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (495,'Xuwei',NULL,'Liang');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (496,'Patrick','J.','Carberry');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (497,'Morgin',NULL,'Jones Williams');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (498,'Robert','G.','Lefavi');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (499,'Jason','A.','Peterson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (500,'Laurel','A.','Sams');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (501,'Murray','W.','Skees');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (502,'George',NULL,'Smith');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (503,'Marie','A.','Bliemeister');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (504,'Stacee','N.','Phillips');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (505,'Gregory','M.','Macdonell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (506,'Jeffrey','P.','McQuillen');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (507,'Christian','L.','Stolfe');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (508,'James','B.','Ward');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (509,'April','R.','Cone');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (510,'Emily','S.','Johnson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (511,'Kelley','G.','Chester');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (512,'Carol','A.','Liff');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (513,'Amanda',NULL,'Toler');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (514,'Deborah','A.','Buldo');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (515,'Laurie','L.','Lovell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (516,'Alyssa',NULL,'Robertson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (517,'Shannel',NULL,'Ezedi');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (518,'Brian','N.','Glaze');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (519,'Frances','E.','Nishioka');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (520,'Daphne','M.','Poore');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (521,'Tameka','N.','Rose');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (522,'David','A.','Warren');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (523,'Robert','A.','Lott');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (524,'Richard','J.','Osbaldiston');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (525,'Joan','M.','Petrucci');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (526,'Alison','A.','Reynolds');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (527,'Cyrenna','L.','Moreno');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (528,'Rochelle','R.','Armola');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (529,'James','A.','Duffy');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (530,'William',NULL,'Henshaw');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (531,'John','P.','Salazar');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (532,'George','E.','Skipper');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (533,'Warren','A.','Slesinger');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (534,'James','P.','Glasson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (535,'Amy',NULL,'Huggins');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (536,'Kasie',NULL,'Moore');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (537,'Kim','M.','Macavoy-Sorochen');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (538,'Lauren','M.','Rotella');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (539,'Emily','L.','Smith');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (540,'Rachel','A.','Beach');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (541,'Shawn','K.','Becker');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (542,'Kelli',NULL,'Boniecki');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (543,'Tara','M.','Dakolios');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (544,'Barbara','R.','Dugger');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (545,'Linda','A.','Ferguson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (546,'Hadis',NULL,'Elyaderani');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (547,'Christine','J.','Ferguson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (548,'Andrew','S.','Pedersen');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (549,'Clinton','J.','Butler');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (550,'Cathleen','P.','Ferrick');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (551,'Jayln','A.','Lawrence');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (552,'Mark','D.','Senn');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (553,'Charlene',NULL,'Spearen');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (554,'Jane','T.','Upshaw');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (555,'Brad','L.','Bloom');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (556,'David','R.','Howell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (557,'Elizabeth',NULL,'Serieux');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (558,'Zhao',NULL,'Yang');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (559,'Blanca',NULL,'Aranda');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (560,'Jayne','L.','Violette');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (561,'Christopher','J.','Bond');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (562,'Marsha','G.','Berg');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (563,'Jessica','A.','Raley');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (564,'David','F.','Zinn');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (565,'Lauren',NULL,'Gellar');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (566,'Jon-Michael',NULL,'Hardin');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (567,'Laura','B.','Burcin');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (568,'Reilly',NULL,'Lancaster');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (569,'Jamella','R.','Taylor');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (570,'Deborah','J.','Cohan');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (571,'Dawn','H.','Freeman');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (572,'Satin',NULL,'Ibrahim');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (573,'Jennifer','E.','Kearney');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (574,'Ashley','R.','Shroyer');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (575,'Bradley','A.','Smith');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (576,'Bahman',NULL,'Yamin-Afshar');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (577,'Charles','L.','Calvert');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (578,'John','H.','Lundin');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (579,'Kelly','L.','McCombs');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (580,'Nicholas','A.','Guittar');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (581,'Judith','M.','Shaffer');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (582,'Eric','V.','Burns');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (583,'Kirsten','P.','Palmer');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (584,'Emma','G.','Osment');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (585,'Ted','J.','Falkner');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (586,'Mary','R.','Peek');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (587,'Bernard','T.','Gaither');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (588,'Timothy','W.','Keller');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (589,'Maryanne','V.','Rizzi');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (590,'Heather','G.','Haskell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (591,'Kathy','W.','Sturges');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (592,'Rose',NULL,'Vaillancourt');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (593,'Charles','H.','Keith');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (594,'Richard','P.','Reed');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (595,'Cheryl','R.','Shookman');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (596,'Sreekumar',NULL,'Swamy Asari');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (597,'Gabriel','L.','Woods');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (598,'Andrew','W.','York');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (599,'John','A.','Campbell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (600,'Stacey',NULL,'Holmes');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (601,'Patricia','A.','Miller');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (602,'Victoria','N.','Neff');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (603,'Jessica','L.','Godek');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (604,'Stanley','K.','Dunn');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (605,'Robert','W.','Harris');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (606,'Kimberly','A.','Galloway');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (607,'Mary','C.','Glasson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (608,'Elizabeth',NULL,'Hammond');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (609,'Pamela','A.','Phillips');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (610,'Melissa','J.','Bamford');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (611,'Angela',NULL,'Cooke-Jackson');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (612,'Leah','N.','Nixon');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (613,'Anna','K.','Ponder');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (614,'Alison','W.','Barton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (615,'Chesanny',NULL,'Butler');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (616,'Nancy','M.','Hritz');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (617,'Ronald',NULL,'Erdei');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (618,'Thomas','C.','Parker');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (619,'Samuel','E.','Arnold');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (620,'Chad','O.','Hamilton');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (621,'Barbara','L.','Hart');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (622,'Andrew',NULL,'Indelicato');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (623,'Jane','L.','Lambert');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (624,'Julia','B.','Sayre');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (625,'Susan','W.','Hall');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (626,'Kenneth','C.','Brandt');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (627,'Andrew','B.','Geier');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (628,'Lindsey','N.','Logue');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (629,'Melissa','S.','Sherrer');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (630,'Bruce','A.','Marlowe');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (631,'Crystal','R.','Carlson-Myer');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (632,'Teagan','A.','O''Connor');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (633,'Erin',NULL,'McCoy');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (634,'Harry','C.','Perry');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (635,'Debra','J.','Wallace');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (636,'Eliot','J.','Angell');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (637,'Victor','M.','Varner');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (638,'Diana',NULL,'Gill');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (639,'Stefanie','M.','Nagid');
INSERT INTO Instructors(InstructorID,InstructorFName,InstructorMInitial,InstructorLName) VALUES (640,'Laurie','A.','Savidge');
SET IDENTITY_INSERT Instructors OFF
----------------------------------------------- End Instructor Insert -----------------------------------------------



-- Using old instructors table to scaffold to persons table:
--CREATE TABLE Instructors