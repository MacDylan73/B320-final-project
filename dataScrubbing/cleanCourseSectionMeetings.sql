/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	cleanCourseSectionMeetings.sql
	Purpose:	    Cleaning and preparation of CourseSectionMeetings table data
	Created On:	    11/25/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */

/*
SELECT * FROM RAWcourseOfferings;
SELECT * FROM CourseSections;
SELECT DISTINCT Days FROM RAWcourseOfferings;
*/

WITH CourseSectionsWithAcademicPeriods AS (
SELECT	CourseSections.*, 
		AcademicPeriods.AcademicYear, 
		SeasonKeys.*
FROM CourseSections
	INNER JOIN AcademicPeriods
		ON CourseSections.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
	INNER JOIN SeasonKeys	
		ON AcademicPeriods.SeasonID = SeasonKeys.SeasonID), MeetingsInfo AS (
SELECT	Days, 
		Time, 
		CourseSectionID, 
		MEETING_TYPE_DESC, 
		Room, 
		Building
FROM RAWcourseOfferings
	INNER JOIN CourseSectionsWithAcademicPeriods
		ON RAWcourseOfferings.CRN = CourseSectionsWithAcademicPeriods.CRN
		AND RAWcourseOfferings.ACADEMIC_PERIOD_DESC = 
			CourseSectionsWithAcademicPeriods.SeasonName + ' ' + CAST(CourseSectionsWithAcademicPeriods.AcademicYear AS VARCHAR)), 
			DelimitedDays AS (
SELECT Days =
	CASE Days
		WHEN 'M    S '
		THEN 'M,S'
		WHEN 'T     '
		THEN 'T'
		WHEN 'M W F  '
		THEN 'M,W,F'
		WHEN 'W    '
		THEN 'W'
		WHEN 'M W    '
		THEN 'M,W'
		WHEN 'ThF  '
		THEN 'R,F'
		WHEN 'MTWThF  '
		THEN 'M,T,W,R,F'
		WHEN 'S '
		THEN 'S'
		WHEN NULL
		THEN NULL
		WHEN 'MT ThF  '
		THEN 'M,T,R,F'
		WHEN 'F  '
		THEN 'F'
		WHEN 'T Th   '
		THEN 'T,R'
		WHEN 'TWTh   '
		THEN 'T,W,R'
		WHEN 'MT     '
		THEN 'M,T'
		WHEN 'MTWTh   '
		THEN 'M,T,W,R'
		WHEN 'Th   '
		THEN 'R'
		WHEN 'W   Su'
		THEN 'W,U'
		WHEN 'MT Th   '
		THEN 'M,T,R'
		WHEN 'W F  '
		THEN 'W,F'
		WHEN 'M   F  '
		THEN 'M,F'
		WHEN 'Su'
		THEN 'U'
		WHEN 'SSu'
		THEN 'S,U'
		WHEN 'M      '
		THEN 'M'
		WHEN 'MTW    '
		THEN 'M,T,W'
	END,
	Time, 
	CourseSectionID,
	MEETING_TYPE_DESC,
	Room, 
	Building
FROM MeetingsInfo), RawTimes AS (
SELECT * 
FROM DelimitedDays
CROSS APPLY STRING_SPLIT(DelimitedDays.Days, ',')), DayAndTypeIDsLeft AS (
SELECT	ltrim(rtrim(SUBSTRING(Time, 0, CHARINDEX('-', Time) - 1))) AS StartTime,
		ltrim(rtrim(SUBSTRING(Time, CHARINDEX('-', Time) + 2))) AS EndTime,
		value AS DayOTW,
		Room, 
		Building,
		RoomID,
		CourseSectionID,
		MEETING_TYPE_DESC
FROM RawTimes
	LEFT JOIN (
		SELECT	Buildings.*,
				RoomID,
				RoomName
		FROM Buildings	
			INNER JOIN Rooms 
				ON Rooms.BuildingID = Buildings.BuildingID) AS RoomAndBuildings
		ON RawTimes.Room = RoomAndBuildings.RoomName
		AND RawTimes.Building = RoomAndBuildings.BuildingName), OnlyDaysNow AS (
SELECT	MeetingTypeID AS MeetingTypeID,
		RoomID,
		DayID = 
			CASE DayOTW
				WHEN 'M'
				THEN 'Monday'
				WHEN 'T'
				THEN 'Tuesday'
				WHEN 'W'
				THEN 'Wednesday'
				WHEN 'R'
				THEN 'Thursday'
				WHEN 'F'
				THEN 'FRIDAY'
				WHEN 'S'
				THEN 'Saturday'
				WHEN 'U'
				THEN 'Sunday'
			END,
		StartTime AS MeetingStartTime, 
		EndTime AS MeetingEndTime,
		CourseSectionID
FROM DayAndTypeIDsLeft
	INNER JOIN MeetingTypesKeys	
		ON MeetingTypesKeys.MeetingTypeName = DayAndTypeIDsLeft.MEETING_TYPE_DESC)
SELECT DISTINCT MeetingTypeID,  
				DayKeys.DayID, 
				RoomID,
				MeetingStartTime, 
				MeetingEndTime,
				CourseSectionID
FROM OnlyDaysNow
	INNER JOIN DayKeys
		ON OnlyDaysNow.DayID = DayKeys.DayOfTheWeek
WHERE MeetingEndTime IS NOT NULL OR MeetingStartTime IS NOT NULL
ORDER BY CourseSectionID

-- This result is the table I think?!!!