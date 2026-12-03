INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (652, 892, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (652, 923, 2, 3, 0)

INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (722, 886, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (722, 5145, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (722, 2346, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (722, 3848, 2, 4, 0)

INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (753, 741, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (753, 1536, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (753, 2344, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (753, 3251, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (753, 3851, 2, 4, 0)

INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (862, 877, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (862, 1189, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (862, 1538, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (862, 1639, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (862, 6052, 2, 4, 0)

INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (792, 660, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (792, 1524, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (792, 2647, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (792, 3270, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (792, 3819, 2, 4, 0)




SELECT * FROM Persons WHERE PersonID IN (652, 722, 753, 862, 792)
	
SELECT * FROM PersonMajors WHERE PersonID IN (652, 722, 753, 862, 792)

SELECT * FROM EnrolledStudents WHERE StudentID IN (652, 722, 753, 862, 792)

SELECT * FROM SemestersOnProbation WHERE PersonID IN (652, 722, 753, 862, 792)

SELECT * FROM Students WHERE PersonID IN (652, 722, 753, 862, 792)







INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (742, 4366, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (742, 9503, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (742, 10842, 2, 3, 0)

INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (754, 510, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (754, 5198, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (754, 9500, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (754, 10840, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (754, 11493, 2, 3, 0)

INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (767, 2361, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (767, 3729, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (767, 6142, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (767, 6168, 2, 1, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (767, 6947, 2, 3, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (767, 7048, 2, 4, 0)
INSERT INTO EnrolledStudents(StudentID, CourseSectionID, StudentGradeID, CreditHours, IsCheating)
VALUES (767, 10553, 2, 3, 0)



SELECT * FROM Persons WHERE PersonID IN (731, 754, 742, 767)
	
SELECT * FROM PersonMajors WHERE PersonID IN (731, 754, 742, 767)

SELECT * FROM EnrolledStudents WHERE StudentID IN (731, 754, 742, 767)

SELECT * FROM SemestersOnProbation WHERE PersonID IN (731, 754, 742, 767)

SELECT * FROM Students WHERE PersonID IN (731, 754, 742, 767)







UPDATE PersonMajors
SET EndAcademicPeriodID = 38
WHERE PersonID = 754



SELECT * FROM EnrolledStudents ORDER BY STUDENTID