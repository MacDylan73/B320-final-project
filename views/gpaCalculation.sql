WITH SemesterGPA AS (
    SELECT
        es.StudentID,
        cs.AcademicPeriodID,
        SUM(g.QualityPoints * es.CreditHours) AS TotalPoints,
        SUM(es.CreditHours) AS TotalCredits
    FROM EnrolledStudents es
    INNER JOIN CourseSections cs
        ON es.CourseSectionID = cs.CourseSectionID
    INNER JOIN Grades g
        ON es.StudentGradeID = g.GradeID
    WHERE g.QualityPoints IS NOT NULL
    GROUP BY es.StudentID, cs.AcademicPeriodID
)
SELECT
    StudentID,
    AcademicPeriodID,
    CAST(TotalPoints / NULLIF(TotalCredits, 0) AS DECIMAL(4,2)) AS SemesterGPA,
    CAST(
        SUM(TotalPoints) OVER (
            PARTITION BY StudentID
            ORDER BY AcademicPeriodID
        ) /
        NULLIF(SUM(TotalCredits) OVER (
            PARTITION BY StudentID
            ORDER BY AcademicPeriodID
        ), 0)
        AS DECIMAL(4,2)
    ) AS CumulativeGPA
FROM SemesterGPA
ORDER BY StudentID, AcademicPeriodID;