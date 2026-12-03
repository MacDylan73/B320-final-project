DROP VIEW IF EXISTS dbo.v7_Course_GPA_Bottom_Report
GO
CREATE VIEW dbo.v7_Course_GPA_Bottom_Report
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