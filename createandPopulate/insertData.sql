/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	InsertToPopulateScript.sql
	Purpose:	    Insert to populate the script
	Created On:	    11/13/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


----------------------------------------------- Campuses Insert -----------------------------------------------------
SET IDENTITY_INSERT Campuses ON
INSERT INTO Campuses(CampusID,CampusName,CampusSymbol) VALUES (1,'University of South Carolina Beaufort', '2A');
INSERT INTO Campuses(CampusID,CampusName,CampusSymbol) VALUES (2,'University of South Carolina Salkehatchie', NULL);
INSERT INTO Campuses(CampusID,CampusName,CampusSymbol) VALUES (3,'Off-Campus Location', NULL);
SET IDENTITY_INSERT Campuses OFF
----------------------------------------------- End Campuses Insert -------------------------------------------------


----------------------------------------------- Buildings Insert -----------------------------------------------
SET IDENTITY_INSERT Buildings ON
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (1,'CLIN2',NULL,3);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (2,'BMHOSP','955 Ribaut Rd, Beaufort, SC 29902',3);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (3,'RHP','9 Clubhouse Dr, Bluffton, SC 29910',3);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (4,'365R','3147 Argent Blvd, Ste 2, Ridgeland, SC 29936',3);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (5,'GRAY','801 Carteret Street, Beaufort, SC 29902',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (6,'BEAUDO','801 Carteret Street, Beaufort, SC 29902',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (7,'CFA','801 Carteret Street, Beaufort, SC 29902',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (8,'MSCIE','801 Carteret Street, Beaufort, SC 29902',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (9,'BGRNHS',NULL,1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (10,'WALTSN','807 Hampton St, Walterboro, SC 29488',2);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (11,'CMPCTR','1 University Blvd, Bluffton, SC 29909',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (12,'SAND','801 Carteret Street, Beaufort, SC 29902',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (13,'WALTM','807 Hampton St, Walterboro, SC 29488',2);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (14,'BLUFHS','12 H. E. McCracken Cir, Bluffton, SC 29910',3);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (15,'VAD','1211 Harrington St, Beaufort, SC 29902',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (16,'SCITEC','1 University Blvd, Bluffton, SC 29909',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (17,'ETVLC','925 Ribaut Road, Beaufort, SC 29902',3);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (18,'RECCTR','1 University Blvd, Bluffton, SC 29909',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (19,'LIBR2','8 East Campus Drive, Bluffton, SC 29909',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (20,'SIC','1106 Carteret St, Beaufort, SC 29902',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (21,'ARTS','805 Carteret St, Beaufort, SC 29902',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (22,'1100BO','1100 Boundary Street, Beaufort, SC 29902',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (23,'HHHC','1 Sand Shark Drive, Hilton Head Island, SC 29928',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (24,'OLDFPL','10 Oldfield Way, Okatie, SC 29909',3);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (25,'HARG','1 University Blvd, Bluffton, SC 29909',1);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (26,'OSP','50 Buckingham Plantation Dr, Bluffton, SC 29910',3);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (27,'S300','25 Innovation Dr, Bluffton, SC 29910',3);
INSERT INTO Buildings(BuildingID,BuildingName,BuildingAddress,BuildingCampusID) VALUES (28,'NWCSTL','1211 Newcastle Street, Beaufort, SC 29902',1);
SET IDENTITY_INSERT Buildings OFF
----------------------------------------------- End Buildings Insert -----------------------------------------------


----------------------------------------------- Rooms Insert -----------------------------------------------
SET IDENTITY_INSERT Rooms ON
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (1,'275',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (2,'147',19);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (3,'222',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (4,'211',23);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (5,'1',18);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (6,'241',19);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (7,'1',28);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (8,'214',23);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (9,'203',5);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (10,'201',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (11,'105',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (12,'160B',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (13,'123',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (14,'277',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (15,'118',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (16,'106C',11);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (17,'136',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (18,'205',23);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (19,'203',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (20,'204',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (21,'102',8);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (22,'162',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (23,'219',19);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (24,'1',1);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (25,'120',13);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (26,'124',12);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (27,'206',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (28,'112',15);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (29,'101',8);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (30,'1',20);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (31,'156',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (32,'271',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (33,'118',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (34,'101',9);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (35,'1',17);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (36,'105',11);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (37,'106A',11);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (38,'148',11);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (39,'159',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (40,'123',15);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (41,'120',10);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (42,'206',13);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (43,'274',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (44,'213',23);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (45,'270',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (46,'204',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (47,'1',27);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (48,'204',23);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (49,'1',26);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (50,'144A',19);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (51,'200',15);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (52,'237',19);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (53,'243',19);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (54,'105',22);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (55,'267',19);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (56,'144',19);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (57,'102',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (58,'116',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (59,'122',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (60,'214',13);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (61,'114',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (62,'113',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (63,'132',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (64,'276',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (65,'278',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (66,'101',21);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (67,'119',10);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (68,'115',23);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (69,'158',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (70,'1',14);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (71,'223',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (72,'1',4);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (73,'100',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (74,'202',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (75,'213',13);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (76,'201',8);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (77,'111',12);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (78,'231',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (79,'261',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (80,'202',23);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (81,'260',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (82,'1',3);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (83,'104',22);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (84,'207',23);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (85,'1',2);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (86,'101',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (87,'205',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (88,'205',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (89,'113',11);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (90,'104',23);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (91,'144B',19);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (92,'103',23);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (93,'260',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (94,'114',23);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (95,'1',6);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (96,'160',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (97,'238',19);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (98,'263',16);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (99,'238',25);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (100,'113',22);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (101,'103',7);
INSERT INTO Rooms(RoomID,RoomName,BuildingID) VALUES (102,'1',24);
SET IDENTITY_INSERT Rooms OFF
----------------------------------------------- End Rooms Insert -----------------------------------------------


----------------------------------------------- Statuses Insert -----------------------------------------------
SET IDENTITY_INSERT Statuses ON
INSERT INTO Statuses(StatusID, StatusDescription) VALUES (1, 'Active');
INSERT INTO Statuses(StatusID, StatusDescription) VALUES (2, 'Inactive');
INSERT INTO Statuses(StatusID, StatusDescription) VALUES (3, 'Completed');
SET IDENTITY_INSERT Statuses OFF
----------------------------------------------- End Statuses Insert -----------------------------------------------


----------------------------------------------- Departments Insert -----------------------------------------------
SET IDENTITY_INSERT Departments ON
INSERT INTO Departments(DepartmentID,DepartmentName,DepartmentAbrev) VALUES (1,'Business, Hospitality & Communication Studies','2BHC');
INSERT INTO Departments(DepartmentID,DepartmentName,DepartmentAbrev) VALUES (2,'Computer Science & Mathematics','2CSM');
INSERT INTO Departments(DepartmentID,DepartmentName,DepartmentAbrev) VALUES (3,'Education','2EDU');
INSERT INTO Departments(DepartmentID,DepartmentName,DepartmentAbrev) VALUES (4,'English, the Arts, & Interdisciplinary Studies','2EVA');
INSERT INTO Departments(DepartmentID,DepartmentName,DepartmentAbrev) VALUES (5,'Humanities & Social Sciences','2HSS');
INSERT INTO Departments(DepartmentID,DepartmentName,DepartmentAbrev) VALUES (6,'Natural Sciences','2SMT');
INSERT INTO Departments(DepartmentID,DepartmentName,DepartmentAbrev) VALUES (7,'Nursing','2NUR');
INSERT INTO Departments(DepartmentID,DepartmentName,DepartmentAbrev) VALUES (8,'Public Health & Human Services','2PHH');
SET IDENTITY_INSERT Departments OFF
----------------------------------------------- End Departments Insert -----------------------------------------------


----------------------------------------------- Subjects Insert -----------------------------------------------
SET IDENTITY_INSERT Subjects ON
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (1,'Accounting','ACCT',1);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (2,'African Amer Studies','AFAM',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (3,'Anthropology','ANTH',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (4,'Art Education','ARTE',4);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (5,'Art History','ARTH',4);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (6,'Art Studio','ARTS',4);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (7,'Astronomy','ASTR',6);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (8,'Business Administration','BADM',1);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (9,'Biology','BIOL',6);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (10,'Chemistry','CHEM',6);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (11,'Communications','COMM',1);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (12,'Comparative Literature','CPLT',4);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (13,'Computer Science','CSCI',2);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (14,'Computational Engr','CSXE',2);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (15,'Economics','ECON',1);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (16,'Curriculum, Instruction','EDCI',3);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (17,'Early Childhood Educ','EDEC',3);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (18,'Elementary Education','EDEL',3);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (19,'Exceptional Children','EDEX',3);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (20,'Educ - Foundations','EDFO',3);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (21,'Mathematics Education','EDME',3);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (22,'Physical Education','EDPH',3);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (23,'Educational Psychology','EDPY',3);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (24,'Reading','EDRD',3);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (25,'Research & Measurement','EDRM',3);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (26,'English','ENGL',4);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (27,'Engineering','ENGR',2);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (28,'Entrepreneurship','ENTR',1);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (29,'French','FREN',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (30,'Geography','GEOG',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (31,'German','GERM',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (32,'Global Studies','GLST',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (33,'History','HIST',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (34,'Human Services','HMSV',8);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (35,'Honors','HONS',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (36,'Health Promotion','HPRO',8);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (37,'Hotel Rest Tourism Mgmt','HRTM',1);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (38,'Interdisciplnry Studies','IDST',4);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (39,'International Studies','INTL',NULL);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (40,'Info Science & Tech','ISAT',2);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (41,'Language Studies','LANG',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (42,'Liberal Studies','LBST',4);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (43,'Linguistics','LING',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (44,'Media Arts','MART',4);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (45,'Mathematics','MATH',2);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (46,'Management','MGMT',1);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (47,'Management Science','MGSC',1);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (48,'Marketing','MKTG',1);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (49,'Marine Science','MSCI',6);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (50,'Music','MUSC',4);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (51,'Nursing','NURS',7);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (52,'Physical Education','PEDU',8);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (53,'Philosophy','PHIL',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (54,'Physics','PHYS',6);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (55,'Political Science','POLI',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (56,'Psychology','PSYC',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (57,'Public Health','PUBH',8);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (58,'Religious Studies','RELG',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (59,'Sociology','SOCY',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (60,'Spanish','SPAN',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (61,'Sport Management','SPRT',1);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (62,'Statistics','STAT',2);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (63,'Theatre','THEA',4);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (64,'University Experience','UNIV',5);
INSERT INTO Subjects(SubjectID,SubjectName,SubjectAbrev,DepartmentID) VALUES (65,'System','USC',NULL);
SET IDENTITY_INSERT Subjects OFF
----------------------------------------------- End Subjects Insert -----------------------------------------------


----------------------------------------------- MeetingTypesKeys Insert -----------------------------------------------------
SET IDENTITY_INSERT MeetingTypesKeys ON
INSERT INTO MeetingTypesKeys(MeetingTypeID,MeetingTypeName) VALUES (1,'Class');
INSERT INTO MeetingTypesKeys(MeetingTypeID,MeetingTypeName) VALUES (2,'Exam');
SET IDENTITY_INSERT MeetingTypesKeys OFF
----------------------------------------------- End MeetingTypesKeys Insert -------------------------------------------------


----------------------------------------------- DaysKeys Insert -----------------------------------------------------
SET IDENTITY_INSERT DaysKeys ON
INSERT INTO DaysKeys(DayID,DayOfTheWeek) VALUES (1,'Sunday');
INSERT INTO DaysKeys(DayID,DayOfTheWeek) VALUES (2,'Monday');
INSERT INTO DaysKeys(DayID,DayOfTheWeek) VALUES (3,'Tuesday');
INSERT INTO DaysKeys(DayID,DayOfTheWeek) VALUES (4,'Wednesday');
INSERT INTO DaysKeys(DayID,DayOfTheWeek) VALUES (5,'Thursday');
INSERT INTO DaysKeys(DayID,DayOfTheWeek) VALUES (6,'Friday');
INSERT INTO DaysKeys(DayID,DayOfTheWeek) VALUES (7,'Saturday');
SET IDENTITY_INSERT DaysKeys OFF
----------------------------------------------- End DaysKeys Insert -------------------------------------------------


----------------------------------------------- SeasonKeys Insert -------------------------------------------------
SET IDENTITY_INSERT SeasonKeys ON;
INSERT INTO SeasonKeys (SeasonID, SeasonName) VALUES (8, 'Fall'), (1, 'Spring'), (5, 'Summer');
SET IDENTITY_INSERT SeasonKeys OFF;
----------------------------------------------- End SeasonKeys Insert -------------------------------------------------


----------------------------------------------- AcademicPeriods Insert -------------------------------------------------
SET IDENTITY_INSERT AcademicPeriods ON
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (1,2013,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (2,2014,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (3,2014,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (4,2014,5);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (5,2015,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (6,2015,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (7,2015,5);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (8,2016,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (9,2016,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (10,2016,5);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (11,2017,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (12,2017,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (13,2017,5);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (14,2018,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (15,2018,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (16,2018,5);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (17,2019,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (18,2019,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (19,2019,5);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (20,2020,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (21,2020,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (22,2020,5);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (23,2021,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (24,2021,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (25,2021,5);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (26,2022,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (27,2022,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (28,2022,5);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (29,2023,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (30,2023,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (31,2023,5);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (32,2024,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (33,2024,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (34,2024,5);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (35,2025,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (36,2025,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (37,2025,5);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (38,2026,1);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (39,2026,8);
INSERT INTO AcademicPeriods(AcademicPeriodID,AcademicYear,SeasonID) VALUES (40,2026,5);
SET IDENTITY_INSERT AcademicPeriods OFF
----------------------------------------------- End AcademicPeriods Insert -------------------------------------------------


----------------------------------------------- SubAcademicPeriods Insert -------------------------------------------------
SET IDENTITY_INSERT SubAcademicPeriods ON
INSERT INTO SubAcademicPeriods(SubAcademicPeriodsID,SubAcademicPeriodDescription) VALUES (1,'20 - 20 - BFT Full Term');
INSERT INTO SubAcademicPeriods(SubAcademicPeriodsID,SubAcademicPeriodDescription) VALUES (2,'2A - 2A - BFT First Half Term');
INSERT INTO SubAcademicPeriods(SubAcademicPeriodsID,SubAcademicPeriodDescription) VALUES (3,'2B - 2B - BFT Second Half Term');
INSERT INTO SubAcademicPeriods(SubAcademicPeriodsID,SubAcademicPeriodDescription) VALUES (4,'2S1 - 2S1 - BFT Summer May Term');
INSERT INTO SubAcademicPeriods(SubAcademicPeriodsID,SubAcademicPeriodDescription) VALUES (5,'2SA - 2SA - BFT Summer 1st Half Term');
INSERT INTO SubAcademicPeriods(SubAcademicPeriodsID,SubAcademicPeriodDescription) VALUES (6,'2SB - 2SB - BFT Summer 2nd Half Term');
INSERT INTO SubAcademicPeriods(SubAcademicPeriodsID,SubAcademicPeriodDescription) VALUES (7,'2SC - 2SC - BFT Summer 8 weeks');
INSERT INTO SubAcademicPeriods(SubAcademicPeriodsID,SubAcademicPeriodDescription) VALUES (8,'2SD - 2SD - BFT Summer Full Term');
INSERT INTO SubAcademicPeriods(SubAcademicPeriodsID,SubAcademicPeriodDescription) VALUES (9,'30 - 30 - Columbia Full Term');
INSERT INTO SubAcademicPeriods(SubAcademicPeriodsID,SubAcademicPeriodDescription) VALUES (10,'3B - 3B - Columbia Second Half Term');
SET IDENTITY_INSERT SubAcademicPeriods OFF
----------------------------------------------- End SubAcademicPeriods Insert -------------------------------------------------


----------------------------------------------- GradingModes Insert -------------------------------------------------
SET IDENTITY_INSERT GradingModes ON
INSERT INTO GradingModes(GradingModeID,GradeModeDescription) VALUES (1,'Standard Letter');
INSERT INTO GradingModes(GradingModeID,GradeModeDescription) VALUES (2,'Pass/Fail');
INSERT INTO GradingModes(GradingModeID,GradeModeDescription) VALUES (3,'Pass/Fail Grad Lvl AIK/UPS');
SET IDENTITY_INSERT GradingModes OFF
----------------------------------------------- End GradingModes Insert -------------------------------------------------


----------------------------------------------- CourseLevels Insert ----------------------------------------------------
SET IDENTITY_INSERT CourseLevels ON
INSERT INTO CourseLevels(CourseLevelID,CourseLevelDescription) VALUES (1,'Undergraduate');
INSERT INTO CourseLevels(CourseLevelID,CourseLevelDescription) VALUES (2,'Graduate and Undergraduate');
INSERT INTO CourseLevels(CourseLevelID,CourseLevelDescription) VALUES (3,'Graduate');
SET IDENTITY_INSERT CourseLevels OFF
----------------------------------------------- End GradingModes Insert -------------------------------------------------


----------------------------------------------- Majors Insert -------------------------------------------------
SET IDENTITY_INSERT Majors ON
INSERT INTO Majors (MajorID, MajorName, MajorDepartmentID) VALUES (1, 'Computer Science', 2)
INSERT INTO Majors (MajorID, MajorName, MajorDepartmentID) VALUES (2, 'Information Science & Technology', 2) 
INSERT INTO Majors (MajorID, MajorName, MajorDepartmentID) VALUES (3, 'Mathematics', 2)
INSERT INTO Majors (MajorID, MajorName, MajorDepartmentID) VALUES (4, 'Psychology', 5);
SET IDENTITY_INSERT Majors OFF
----------------------------------------------- End Majors Insert -------------------------------------------------
----------------------------------------------- Roles Insert -------------------------------------------------
SET IDENTITY_INSERT Roles ON
INSERT INTO Roles(RoleID, RoleDescription) VALUES (1, 'Student')
INSERT INTO Roles(RoleID, RoleDescription) VALUES (2, 'Professor')
INSERT INTO Roles(RoleID, RoleDescription) VALUES (3, 'Alumni')
SET IDENTITY_INSERT Roles OFF
----------------------------------------------- End Roles Insert -------------------------------------------------
----------------------------------------------- Reasons Insert -------------------------------------------------
SET IDENTITY_INSERT Reasons ON
INSERT INTO Reasons(ReasonID, ReasonDescription) VALUES (1, 'Graduated')
INSERT INTO Reasons(ReasonID, ReasonDescription) VALUES (2, 'Transferred')
INSERT INTO Reasons(ReasonID, ReasonDescription) VALUES (3, 'Expelled')
SET IDENTITY_INSERT Reasons OFF
----------------------------------------------- End Reasons Insert -------------------------------------------------
----------------------------------------------- Grades Insert -------------------------------------------------
SET IDENTITY_INSERT Grades ON
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (1,'A',4,'90-100%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (2,'B+',3.5,'85-89%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (3,'B',3,'80-84%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (4,'C',2.5,'75-79%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (5,'C',2,'70-74%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (6,'D',1.5,'65-69%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (7,'D',1,'60-64%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (8,'F',0,'Below 60%');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (9,'AUD',NULL,'Audit');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (10,'_AC',NULL,'Academic Forgiveness (degree applied)');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (11,'_AD',NULL,'Academic Forgiveness (degree applied)');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (12,'_AF',NULL,'Academic Forgiveness');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (13,'_AR',NULL,'Academic Forgiveness');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (14,'EX',NULL,'Exam Credit Hours Earned');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (15,'EXP',NULL,'Exempt Credit Hours Earned');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (16,'FN',NULL,'Failure for Non-Attendance');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (17,'_HE',NULL,'Hours Earned');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (18,'I',NULL,'Incomplete');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (19,'I_PF',NULL,'Incomplete for Pass/Fail Course (MD Level)');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (20,'IP',NULL,'Course in Progress or Preregistered');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (21,'NG',NULL,'No Grade (course not gradable)');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (22,'NR',NULL,'No Report');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (23,'S/U',NULL,'Satisfactory/Unsatisfactory');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (24,'T/U',NULL,'Thesis/Dissertation Research/Unsatisfactory');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (25,'W',NULL,'Withdrawn Without Penalty');
INSERT INTO Grades(GradeID,Grade,QualityPoints,GradeDescription) VALUES (26,'WF',NULL,'Withdrawn With Penalty');
SET IDENTITY_INSERT Grades OFF
----------------------------------------------- End Grades Insert -------------------------------------------------

