/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 
	Script Name:	view8.sql
	Purpose:	    Create view 7
	Created On:	    12/2/2026
	Course:		    B320 Database Management Systems I - Final Project
	Authors:	    Dylan Folscroft, Martin Madrid
	View 8 Requirements:
	Classrooms at USCB require periodic upgrades and regular
	maintenance. Prioritization and scheduling of upgrades and
	maintenance require an understanding of classroom usage though.
	For each classroom, determine the number of classes taught in it by
	semester. Limit your results to the past 3 academic years. If no
	classes were taught in a classroom during a given semester, display
	the number zero (0) (i.e., do not leave it NULL). 
* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */


DROP VIEW IF EXISTS dbo.v8_Classroom_Usage_Report
GO
CREATE VIEW dbo.v8_Classroom_Usage_Report
AS
SELECT	AcademicPeriods.AcademicPeriodID, 
		SeasonName + ' ' + CAST(AcademicPeriods.AcademicYear AS VARCHAR) AS [Semester],
		BuildingName + ' ' + RoomName AS [Room],
		(SELECT COUNT(DISTINCT csm.CourseSectionID)
		FROM CourseSectionMeetings csm
			INNER JOIN CourseSections cs
				ON csm.CourseSectionID = cs.CourseSectionID
		WHERE csm.RoomID = Rooms.RoomID AND cs.AcademicPeriodID = AcademicPeriods.AcademicPeriodID
		) AS [Classes Used By]
FROM Rooms	
	CROSS JOIN (SELECT * FROM AcademicPeriods 
				WHERE AcademicPeriodID >= (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9 
					AND AcademicPeriodID <= (SELECT CurrentAcademicPeriodID FROM ConfigSettings)) AS AcademicPeriods
	INNER JOIN SeasonKeys	
		ON SeasonKeys.SeasonID = AcademicPeriods.SeasonID
	INNER JOIN Buildings
		ON Rooms.BuildingID = Buildings.BuildingID
WHERE AcademicPeriods.AcademicPeriodID >= (SELECT CurrentAcademicPeriodID FROM ConfigSettings) - 9
GROUP BY Rooms.RoomID, AcademicPeriods.AcademicPeriodID, SeasonName, AcademicYear, BuildingName, RoomName
GO