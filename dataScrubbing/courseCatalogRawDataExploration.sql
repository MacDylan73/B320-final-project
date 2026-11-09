/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	courseCatalogExploration.sql
	Purpose:	Explore raw course catalog data from flat CSV file import
	Created On:	11/07/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
	Notes:		Name raw data dump table "RAWcourseCatalog" for queries to work
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


SELECT *
FROM RAWcourseCatalog


-- All Course_Campus and Course_Campus_Description are the same
SELECT *
FROM RAWcourseCatalog
WHERE Course_Campus = 'BFT' AND Course_Campus_Description = 'Beaufort'


-- All courses are USCB (which we expect?)
SELECT *
FROM RAWcourseCatalog
WHERE (College_Description != 'Univ of S Carolina Beaufort') OR (College != '2A')


-- Different responses and count of each for Course Campus Restrictions
SELECT Course_Campus_Restrictions, COUNT(*)
FROM RAWcourseCatalog
GROUP BY Course_Campus_Restrictions


-- Not sure what this is.  Every comlumn is just an 'N'
SELECT DISTINCT More_Text_Narrative
FROM RAWcourseCatalog


