/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	File Name:	cleanSubAcademicPeriods.sql
	Purpose:	Cleans and prepares subacademic periods data to be inserted into SubAcademicPeriods table
	Created On:	11/18/2026
	Course:		B320 Database Management Systems I - Final Project
	Authors:	Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


select *
from RAWcourseOfferings



select distinct sub_academic_term
from rawcourseofferings


CREATE TABLE tempSubAcademicPeriods (
	SubAcademicPeriodsID INT IDENTITY (1, 1) PRIMARY KEY NOT NULL,
	SubAcademicPeriodDescription VARCHAR(50) NOT NULL
)
GO

insert into tempSubAcademicPeriods
select distinct sub_academic_term
from rawcourseofferings
where Sub_Academic_Term is not null
order by Sub_Academic_Term

select *
from tempSubAcademicPeriods





