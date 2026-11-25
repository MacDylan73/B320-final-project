/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	cleanPersonMajors.sql
	Purpose:	Cleans and prepares student majors data to be inserted into PersonMajors table
	Created On:	11/18/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


drop table if exists tempPersonMajors
go

CREATE TABLE tempPersonMajors (
	PersonMajorsID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	PersonID INT NOT NULL,
	MajorID INT NOT NULL,
	StartAcademicPeriodID INT NOT NULL,
	EndAcademicPeriodID INT NULL
) 
GO


-- Inserting Person, MajorID, and when they started their Academic Period(start of their work in the major)
INSERT INTO tempPersonMajors(PersonID, MajorID, StartAcademicPeriodID)
SELECT PersonID, 1, StartAcademicPeriodID
FROM tempStudents
WHERE PersonID BETWEEN 641 AND 700

INSERT INTO tempPersonMajors(PersonID, MajorID, StartAcademicPeriodID)
SELECT PersonID, 2, StartAcademicPeriodID
FROM tempStudents
WHERE PersonID BETWEEN 701 AND 760

INSERT INTO tempPersonMajors(PersonID, MajorID, StartAcademicPeriodID)
SELECT PersonID, 3, StartAcademicPeriodID
FROM tempStudents
WHERE PersonID BETWEEN 761 AND 820


INSERT INTO tempPersonMajors(PersonID, MajorID, StartAcademicPeriodID)
SELECT PersonID, 4, StartAcademicPeriodID
FROM tempStudents
WHERE PersonID BETWEEN 821 AND 880



-- People who have already completed their majors/transferred
UPDATE tempPersonMajors
SET tempPersonMajors.EndAcademicPeriodID = tempStudents.EndAcademicPeriodID
FROM tempPersonMajors
INNER JOIN tempStudents
ON tempPersonMajors.PersonID = tempStudents.PersonID
WHERE tempStudents.EndAcademicPeriodID IS NOT NULL

-- The ISAT people who swapped majors, ID 732, 743, 755
SELECT *
FROM tempPersonMajors
WHERE PersonID = 732 OR PersonID = 743 OR PersonID = 755

UPDATE tempPersonMajors 
SET EndAcademicPeriodID = 39
WHERE PersonID = 732 AND MajorID = 2

UPDATE tempPersonMajors
SET EndAcademicPeriodID = 36
WHERE PersonID = 743 AND MajorID = 2

UPDATE tempPersonMajors
SET EndAcademicPeriodID = 33
WHERE PersonID = 755 AND MajorID = 2
-- Tracks their new majors into PersonMajors
INSERT INTO tempPersonMajors
    (PersonID, MajorID, StartAcademicPeriodID, EndAcademicPeriodID)
VALUES
    (732, 4, 41, NULL);
INSERT INTO tempPersonMajors
    (PersonID, MajorID, StartAcademicPeriodID, EndAcademicPeriodID)
VALUES
    (743, 4, 38, NULL);
INSERT INTO tempPersonMajors
    (PersonID, MajorID, StartAcademicPeriodID, EndAcademicPeriodID)
VALUES
    (755, 4, 35, 38);

SELECT *
FROM tempPersonMajors

----------------------------------------------- PersonMajors Insert -------------------------------------------------
SET IDENTITY_INSERT PersonMajors ON
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (1,641,1,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (2,642,1,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (3,643,1,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (4,644,1,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (5,645,1,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (6,646,1,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (7,647,1,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (8,648,1,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (9,649,1,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (10,650,1,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (11,651,1,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (12,652,1,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (13,653,1,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (14,654,1,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (15,655,1,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (16,656,1,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (17,657,1,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (18,658,1,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (19,659,1,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (20,660,1,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (21,661,1,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (22,662,1,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (23,663,1,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (24,664,1,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (25,665,1,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (26,666,1,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (27,667,1,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (28,668,1,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (29,669,1,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (30,670,1,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (31,671,1,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (32,672,1,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (33,673,1,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (34,674,1,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (35,675,1,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (36,676,1,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (37,677,1,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (38,678,1,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (39,679,1,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (40,680,1,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (41,681,1,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (42,682,1,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (43,683,1,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (44,684,1,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (45,685,1,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (46,686,1,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (47,687,1,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (48,688,1,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (49,689,1,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (50,690,1,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (51,691,1,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (52,692,1,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (53,693,1,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (54,694,1,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (55,695,1,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (56,696,1,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (57,697,1,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (58,698,1,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (59,699,1,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (60,700,1,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (61,701,2,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (62,702,2,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (63,703,2,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (64,704,2,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (65,705,2,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (66,706,2,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (67,707,2,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (68,708,2,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (69,709,2,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (70,710,2,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (71,711,2,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (72,712,2,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (73,713,2,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (74,714,2,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (75,715,2,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (76,716,2,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (77,717,2,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (78,718,2,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (79,719,2,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (80,720,2,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (81,721,2,36,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (82,722,2,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (83,723,2,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (84,724,2,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (85,725,2,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (86,726,2,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (87,727,2,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (88,728,2,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (89,729,2,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (90,730,2,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (91,731,2,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (92,732,2,33,39);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (93,733,2,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (94,734,2,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (95,735,2,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (96,736,2,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (97,737,2,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (98,738,2,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (99,739,2,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (100,740,2,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (101,741,2,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (102,742,2,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (103,743,2,30,36);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (104,744,2,30,36);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (105,745,2,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (106,746,2,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (107,747,2,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (108,748,2,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (109,749,2,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (110,750,2,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (111,751,2,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (112,752,2,27,29);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (113,753,2,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (114,754,2,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (115,755,2,27,33);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (116,756,2,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (117,757,2,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (118,758,2,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (119,759,2,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (120,760,2,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (121,761,3,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (122,762,3,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (123,763,3,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (124,764,3,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (125,765,3,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (126,766,3,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (127,767,3,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (128,768,3,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (129,769,3,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (130,770,3,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (131,771,3,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (132,772,3,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (133,773,3,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (134,774,3,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (135,775,3,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (136,776,3,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (137,777,3,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (138,778,3,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (139,779,3,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (140,780,3,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (141,781,3,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (142,782,3,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (143,783,3,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (144,784,3,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (145,785,3,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (146,786,3,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (147,787,3,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (148,788,3,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (149,789,3,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (150,790,3,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (151,791,3,33,35);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (152,792,3,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (153,793,3,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (154,794,3,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (155,795,3,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (156,796,3,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (157,797,3,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (158,798,3,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (159,799,3,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (160,800,3,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (161,801,3,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (162,802,3,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (163,803,3,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (164,804,3,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (165,805,3,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (166,806,3,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (167,807,3,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (168,808,3,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (169,809,3,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (170,810,3,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (171,811,3,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (172,812,3,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (173,813,3,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (174,814,3,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (175,815,3,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (176,816,3,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (177,817,3,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (178,818,3,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (179,819,3,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (180,820,3,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (181,821,4,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (182,822,4,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (183,823,4,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (184,824,4,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (185,825,4,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (186,826,4,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (187,827,4,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (188,828,4,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (189,829,4,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (190,830,4,42,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (191,831,4,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (192,832,4,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (193,833,4,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (194,834,4,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (195,835,4,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (196,836,4,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (197,837,4,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (198,838,4,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (199,839,4,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (200,840,4,39,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (201,841,4,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (202,842,4,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (203,843,4,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (204,844,4,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (205,845,4,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (206,846,4,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (207,847,4,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (208,848,4,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (209,849,4,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (210,850,4,36,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (211,851,4,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (212,852,4,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (213,853,4,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (214,854,4,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (215,855,4,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (216,856,4,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (217,857,4,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (218,858,4,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (219,859,4,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (220,860,4,33,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (221,861,4,30,32);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (222,862,4,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (223,863,4,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (224,864,4,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (225,865,4,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (226,866,4,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (227,867,4,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (228,868,4,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (229,869,4,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (230,870,4,30,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (231,871,4,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (232,872,4,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (233,873,4,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (234,874,4,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (235,875,4,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (236,876,4,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (237,877,4,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (238,878,4,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (239,879,4,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (240,880,4,27,38);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (241,732,4,41,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (242,743,4,38,NULL);
INSERT INTO PersonMajors(PersonMajorsID,PersonID,MajorID,StartAcademicPeriodID,EndAcademicPeriodID) VALUES (243,755,4,35,38);
SET IDENTITY_INSERT PersonMajors OFF
----------------------------------------------- End PersonMajors Insert -------------------------------------------------



