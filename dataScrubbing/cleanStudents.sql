/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	cleanStudents.sql
	Purpose:	Cleans and prepares student data to be inserted into Students table
	Created On:	11/18/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


DROP table if exists tempStudents
GO

CREATE TABLE tempStudents (
	PersonID INT PRIMARY KEY NOT NULL,
	StartAcademicPeriodID INT NULL,
	EndAcademicPeriodID INT NULL,
	EndReasonID INT NULL
) 
GO

INSERT INTO tempStudents(PersonID)
SELECT PersonID
FROM Persons
WHERE PersonID BETWEEN 641 AND 880

-- Pawelek
INSERT INTO tempStudents (PersonID)
VALUES (56)

-- Erdei
INSERT INTO tempStudents (PersonID)
VALUES (617)



UPDATE tempStudents
SET StartAcademicPeriodID =
    CASE
        -- Incoming: Fall 2027
        WHEN PersonID BETWEEN 641 AND 650
          OR PersonID BETWEEN 701 AND 710
          OR PersonID BETWEEN 761 AND 770
          OR PersonID BETWEEN 821 AND 830 THEN 42

        -- First-year: Fall 2026
        WHEN PersonID BETWEEN 651 AND 660
          OR PersonID BETWEEN 711 AND 720
          OR PersonID BETWEEN 771 AND 780
          OR PersonID BETWEEN 831 AND 840 THEN 39

        -- Second-year: Fall 2025
        WHEN PersonID BETWEEN 661 AND 670
          OR PersonID BETWEEN 721 AND 730
          OR PersonID BETWEEN 781 AND 790
          OR PersonID BETWEEN 841 AND 850 THEN 36

        -- Third-year: Fall 2024
        WHEN PersonID BETWEEN 671 AND 680
          OR PersonID BETWEEN 731 AND 740
          OR PersonID BETWEEN 791 AND 800
          OR PersonID BETWEEN 851 AND 860 THEN 33

        -- Fourth-year: Fall 2023
        WHEN PersonID BETWEEN 681 AND 690
          OR PersonID BETWEEN 741 AND 750
          OR PersonID BETWEEN 801 AND 810
          OR PersonID BETWEEN 861 AND 870 THEN 30

        -- Alumni: Fall 2022
        WHEN PersonID BETWEEN 691 AND 700
          OR PersonID BETWEEN 751 AND 760
          OR PersonID BETWEEN 811 AND 820
          OR PersonID BETWEEN 871 AND 880 THEN 27

        ELSE StartAcademicPeriodID
    END;

-- Erdei
UPDATE tempStudents
SET StartAcademicPeriodID = 38
WHERE PersonID = 617

-- Pawelek
UPDATE tempStudents
SET StartAcademicPeriodID = 33
WHERE PersonID = 56

-- Check if counts are correct
SELECT
    StartAcademicPeriodID,
    COUNT(*) AS StudentCount
FROM tempStudents
GROUP BY StartAcademicPeriodID
ORDER BY StartAcademicPeriodID;

-- Transfer Students
/*
    UPDATE tempStudents
    SET EndAcademicPeriodID = 41, EndReasonID = 2
    where PersonID = 651
*/

UPDATE tempStudents
SET EndAcademicPeriodID = 38, EndReasonID = 2
where PersonID = 721

UPDATE tempStudents
SET EndAcademicPeriodID = 35, EndReasonID = 2
where PersonID = 791

UPDATE tempStudents
SET EndAcademicPeriodID = 32, EndReasonID = 2
where PersonID = 861

UPDATE tempStudents
SET EndAcademicPeriodID = 29, EndReasonID = 2
where PersonID = 752


-- Alumni End Academic Period
UPDATE tempStudents
SET EndAcademicPeriodID = 38, EndReasonID = 1
WHERE (
    PersonID BETWEEN 691 AND 700
    OR PersonID BETWEEN 751 AND 760
    OR PersonID BETWEEN 811 AND 820
    OR PersonID BETWEEN 871 AND 880
) AND PersonID <> 752;

-- Student who was expelled two semesters ago, academic period 36
UPDATE tempStudents
SET EndAcademicPeriodID = 36, EndReasonID = 3
WHERE PersonID = 744


SELECT *
from tempStudents


select *
from reasons


----------------------------------- CHECKS -----------------------------------------
SELECT *
FROM tempStudents
WHERE StartAcademicPeriodID IS NULL

SELECT *
FROM tempStudents
WHERE EndAcademicPeriodID < StartAcademicPeriodID;

SELECT *
FROM tempStudents
WHERE (EndAcademicPeriodID IS NULL AND EndReasonID IS NOT NULL)
OR (EndAcademicPeriodID IS NOT NULL AND EndReasonID IS NULL);


SELECT *
FROM tempStudents

