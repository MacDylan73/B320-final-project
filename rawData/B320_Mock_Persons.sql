SET IDENTITY_INSERT Persons ON;

-- Mock Persons population: 240 fictional students with explicit PersonIDs
-- 60 per major; 10 per student cohort.
-- Persons does NOT store major or classification; the section headings
-- below are planning labels for later PersonMajors/enrollment population.
-- Existing instructors occupy PersonID 1-640.
-- Fictional students are assigned PersonID 641-880.
-- PersonID 750: fourth-year ISAT student currently named Axl Heimdallson.
-- Previous mock name was Aaron E. Parker; change occurred this semester.
-- See companion scenario map for historical events; Persons stores only current names.
-- Run after inserting the instructor records; IDs must not already exist.

-- ====================================================
-- Computer Science (60 mock students)
-- ====================================================
-- Incoming (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (641, 'Aaron', 'A', 'Adams'),
    (642, 'Abigail', 'B', 'Brooks'),
    (643, 'Adrian', 'C', 'Clark'),
    (644, 'Aiden', 'D', 'Ellis'),
    (645, 'Alexandra', 'E', 'Gonzalez'),
    (646, 'Amelia', 'F', 'Hernandez'),
    (647, 'Andre', 'G', 'Kelly'),
    (648, 'Andrew', 'H', 'Miller'),
    (649, 'Angel', 'I', 'Parker'),
    (650, 'Anna', 'J', 'Bailey');

-- First-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (651, 'Anthony', 'K', 'Carter'),
    (652, 'Aria', 'L', 'Cruz'),
    (653, 'Asher', 'M', 'Flores'),
    (654, 'Aubrey', 'N', 'Griffin'),
    (655, 'Austin', 'O', 'Hughes'),
    (656, 'Ava', 'P', 'Lewis'),
    (657, 'Benjamin', 'Q', 'Morales'),
    (658, 'Bianca', 'R', 'Phillips'),
    (659, 'Blake', 'S', 'Bennett'),
    (660, 'Brandon', 'T', 'Chen');

-- Second-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (661, 'Brianna', 'U', 'Edwards'),
    (662, 'Caleb', 'V', 'Gomez'),
    (663, 'Camila', 'W', 'Hayes'),
    (664, 'Cameron', 'X', 'Johnson'),
    (665, 'Caroline', 'Y', 'Martinez'),
    (666, 'Carter', 'Z', 'Nguyen'),
    (667, 'Charlotte', 'A', 'Anderson'),
    (668, 'Chloe', 'B', 'Campbell'),
    (669, 'Christian', 'C', 'Cooper'),
    (670, 'Claire', 'D', 'Fisher');

-- Third-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (671, 'Connor', 'E', 'Green'),
    (672, 'Daniel', 'F', 'Howard'),
    (673, 'David', 'G', 'Lee'),
    (674, 'Delilah', 'H', 'Moore'),
    (675, 'Diego', 'I', 'Perez'),
    (676, 'Dominic', 'J', 'Barnes'),
    (677, 'Elena', 'K', 'Chavez'),
    (678, 'Elijah', 'L', 'Diaz'),
    (679, 'Elizabeth', 'M', 'Garcia'),
    (680, 'Ella', 'N', 'Harris');

-- Fourth-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (681, 'Emily', 'O', 'James'),
    (682, 'Emma', 'P', 'Martin'),
    (683, 'Eric', 'Q', 'Nelson'),
    (684, 'Ethan', 'R', 'Alvarez'),
    (685, 'Eva', 'S', 'Brown'),
    (686, 'Evelyn', 'T', 'Collins'),
    (687, 'Felix', 'U', 'Evans'),
    (688, 'Gabriel', 'V', 'Gray'),
    (689, 'Grace', 'W', 'Hill'),
    (690, 'Hannah', 'X', 'Kim');

-- Alumni (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (691, 'Harper', 'Y', 'Mitchell'),
    (692, 'Hazel', 'Z', 'Patel'),
    (693, 'Henry', 'A', 'Baker'),
    (694, 'Isabella', 'B', 'Castillo'),
    (695, 'Isaiah', 'C', 'Davis'),
    (696, 'Jack', 'D', 'Foster'),
    (697, 'Jackson', 'E', 'Hall'),
    (698, 'Jade', 'F', 'Jackson'),
    (699, 'James', 'G', 'Lopez'),
    (700, 'Jasmine', 'H', 'Morgan');

-- ====================================================
-- Information Science & Technology (60 mock students)
-- ====================================================
-- Incoming (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (701, 'Aria', 'H', 'Chen'),
    (702, 'Asher', 'I', 'Edwards'),
    (703, 'Aubrey', 'J', 'Gomez'),
    (704, 'Austin', 'K', 'Hayes'),
    (705, 'Ava', 'L', 'Johnson'),
    (706, 'Benjamin', 'M', 'Martinez'),
    (707, 'Bianca', 'N', 'Nguyen'),
    (708, 'Blake', 'O', 'Anderson'),
    (709, 'Brandon', 'P', 'Campbell'),
    (710, 'Brianna', 'Q', 'Cooper');

-- First-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (711, 'Caleb', 'R', 'Fisher'),
    (712, 'Camila', 'S', 'Green'),
    (713, 'Cameron', 'T', 'Howard'),
    (714, 'Caroline', 'U', 'Lee'),
    (715, 'Carter', 'V', 'Moore'),
    (716, 'Charlotte', 'W', 'Perez'),
    (717, 'Chloe', 'X', 'Barnes'),
    (718, 'Christian', 'Y', 'Chavez'),
    (719, 'Claire', 'Z', 'Diaz'),
    (720, 'Connor', 'A', 'Garcia');

-- Second-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (721, 'Daniel', 'B', 'Harris'),
    (722, 'David', 'C', 'James'),
    (723, 'Delilah', 'D', 'Martin'),
    (724, 'Diego', 'E', 'Nelson'),
    (725, 'Dominic', 'F', 'Alvarez'),
    (726, 'Elena', 'G', 'Brown'),
    (727, 'Elijah', 'H', 'Collins'),
    (728, 'Elizabeth', 'I', 'Evans'),
    (729, 'Ella', 'J', 'Gray'),
    (730, 'Emily', 'K', 'Hill');

-- Third-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (731, 'Emma', 'L', 'Kim'),
    (732, 'Eric', 'M', 'Mitchell'),
    (733, 'Ethan', 'N', 'Patel'),
    (734, 'Eva', 'O', 'Baker'),
    (735, 'Evelyn', 'P', 'Castillo'),
    (736, 'Felix', 'Q', 'Davis'),
    (737, 'Gabriel', 'R', 'Foster'),
    (738, 'Grace', 'S', 'Hall'),
    (739, 'Hannah', 'T', 'Jackson'),
    (740, 'Harper', 'U', 'Lopez');

-- Fourth-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (741, 'Hazel', 'V', 'Morgan'),
    (742, 'Henry', 'W', 'Adams'),
    (743, 'Isabella', 'X', 'Brooks'),
    (744, 'Isaiah', 'Y', 'Clark'),
    (745, 'Jack', 'Z', 'Ellis'),
    (746, 'Jackson', 'A', 'Gonzalez'),
    (747, 'Jade', 'B', 'Hernandez'),
    (748, 'James', 'C', 'Kelly'),
    (749, 'Jasmine', 'D', 'Miller'),
    (750, 'Axl', NULL, 'Heimdallson');

-- Alumni (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (751, 'Abigail', 'F', 'Bailey'),
    (752, 'Adrian', 'G', 'Carter'),
    (753, 'Aiden', 'H', 'Cruz'),
    (754, 'Alexandra', 'I', 'Flores'),
    (755, 'Amelia', 'J', 'Griffin'),
    (756, 'Andre', 'K', 'Hughes'),
    (757, 'Andrew', 'L', 'Lewis'),
    (758, 'Angel', 'M', 'Morales'),
    (759, 'Anna', 'N', 'Phillips'),
    (760, 'Anthony', 'O', 'Bennett');

-- ====================================================
-- Mathematics (60 mock students)
-- ====================================================
-- Incoming (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (761, 'Camila', 'O', 'Garcia'),
    (762, 'Cameron', 'P', 'Harris'),
    (763, 'Caroline', 'Q', 'James'),
    (764, 'Carter', 'R', 'Martin'),
    (765, 'Charlotte', 'S', 'Nelson'),
    (766, 'Chloe', 'T', 'Alvarez'),
    (767, 'Christian', 'U', 'Brown'),
    (768, 'Claire', 'V', 'Collins'),
    (769, 'Connor', 'W', 'Evans'),
    (770, 'Daniel', 'X', 'Gray');

-- First-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (771, 'David', 'Y', 'Hill'),
    (772, 'Delilah', 'Z', 'Kim'),
    (773, 'Diego', 'A', 'Mitchell'),
    (774, 'Dominic', 'B', 'Patel'),
    (775, 'Elena', 'C', 'Baker'),
    (776, 'Elijah', 'D', 'Castillo'),
    (777, 'Elizabeth', 'E', 'Davis'),
    (778, 'Ella', 'F', 'Foster'),
    (779, 'Emily', 'G', 'Hall'),
    (780, 'Emma', 'H', 'Jackson');

-- Second-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (781, 'Eric', 'I', 'Lopez'),
    (782, 'Ethan', 'J', 'Morgan'),
    (783, 'Eva', 'K', 'Adams'),
    (784, 'Evelyn', 'L', 'Brooks'),
    (785, 'Felix', 'M', 'Clark'),
    (786, 'Gabriel', 'N', 'Ellis'),
    (787, 'Grace', 'O', 'Gonzalez'),
    (788, 'Hannah', 'P', 'Hernandez'),
    (789, 'Harper', 'Q', 'Kelly'),
    (790, 'Hazel', 'R', 'Miller');

-- Third-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (791, 'Henry', 'S', 'Parker'),
    (792, 'Isabella', 'T', 'Bailey'),
    (793, 'Isaiah', 'U', 'Carter'),
    (794, 'Jack', 'V', 'Cruz'),
    (795, 'Jackson', 'W', 'Flores'),
    (796, 'Jade', 'X', 'Griffin'),
    (797, 'James', 'Y', 'Hughes'),
    (798, 'Jasmine', 'Z', 'Lewis'),
    (799, 'Aaron', 'A', 'Morales'),
    (800, 'Abigail', 'B', 'Phillips');

-- Fourth-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (801, 'Adrian', 'C', 'Bennett'),
    (802, 'Aiden', 'D', 'Chen'),
    (803, 'Alexandra', 'E', 'Edwards'),
    (804, 'Amelia', 'F', 'Gomez'),
    (805, 'Andre', 'G', 'Hayes'),
    (806, 'Andrew', 'H', 'Johnson'),
    (807, 'Angel', 'I', 'Martinez'),
    (808, 'Anna', 'J', 'Nguyen'),
    (809, 'Anthony', 'K', 'Anderson'),
    (810, 'Aria', 'L', 'Campbell');

-- Alumni (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (811, 'Asher', 'M', 'Cooper'),
    (812, 'Aubrey', 'N', 'Fisher'),
    (813, 'Austin', 'O', 'Green'),
    (814, 'Ava', 'P', 'Howard'),
    (815, 'Benjamin', 'Q', 'Lee'),
    (816, 'Bianca', 'R', 'Moore'),
    (817, 'Blake', 'S', 'Perez'),
    (818, 'Brandon', 'T', 'Barnes'),
    (819, 'Brianna', 'U', 'Chavez'),
    (820, 'Caleb', 'V', 'Diaz');

-- ====================================================
-- Psychology (60 mock students)
-- ====================================================
-- Incoming (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (821, 'Delilah', 'V', 'Jackson'),
    (822, 'Diego', 'W', 'Lopez'),
    (823, 'Dominic', 'X', 'Morgan'),
    (824, 'Elena', 'Y', 'Adams'),
    (825, 'Elijah', 'Z', 'Brooks'),
    (826, 'Elizabeth', 'A', 'Clark'),
    (827, 'Ella', 'B', 'Ellis'),
    (828, 'Emily', 'C', 'Gonzalez'),
    (829, 'Emma', 'D', 'Hernandez'),
    (830, 'Eric', 'E', 'Kelly');

-- First-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (831, 'Ethan', 'F', 'Miller'),
    (832, 'Eva', 'G', 'Parker'),
    (833, 'Evelyn', 'H', 'Bailey'),
    (834, 'Felix', 'I', 'Carter'),
    (835, 'Gabriel', 'J', 'Cruz'),
    (836, 'Grace', 'K', 'Flores'),
    (837, 'Hannah', 'L', 'Griffin'),
    (838, 'Harper', 'M', 'Hughes'),
    (839, 'Hazel', 'N', 'Lewis'),
    (840, 'Henry', 'O', 'Morales');

-- Second-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (841, 'Isabella', 'P', 'Phillips'),
    (842, 'Isaiah', 'Q', 'Bennett'),
    (843, 'Jack', 'R', 'Chen'),
    (844, 'Jackson', 'S', 'Edwards'),
    (845, 'Jade', 'T', 'Gomez'),
    (846, 'James', 'U', 'Hayes'),
    (847, 'Jasmine', 'V', 'Johnson'),
    (848, 'Aaron', 'W', 'Martinez'),
    (849, 'Abigail', 'X', 'Nguyen'),
    (850, 'Adrian', 'Y', 'Anderson');

-- Third-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (851, 'Aiden', 'Z', 'Campbell'),
    (852, 'Alexandra', 'A', 'Cooper'),
    (853, 'Amelia', 'B', 'Fisher'),
    (854, 'Andre', 'C', 'Green'),
    (855, 'Andrew', 'D', 'Howard'),
    (856, 'Angel', 'E', 'Lee'),
    (857, 'Anna', 'F', 'Moore'),
    (858, 'Anthony', 'G', 'Perez'),
    (859, 'Aria', 'H', 'Barnes'),
    (860, 'Asher', 'I', 'Chavez');

-- Fourth-year (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (861, 'Aubrey', 'J', 'Diaz'),
    (862, 'Austin', 'K', 'Garcia'),
    (863, 'Ava', 'L', 'Harris'),
    (864, 'Benjamin', 'M', 'James'),
    (865, 'Bianca', 'N', 'Martin'),
    (866, 'Blake', 'O', 'Nelson'),
    (867, 'Brandon', 'P', 'Alvarez'),
    (868, 'Brianna', 'Q', 'Brown'),
    (869, 'Caleb', 'R', 'Collins'),
    (870, 'Camila', 'S', 'Evans');

-- Alumni (10 students)
INSERT INTO Persons (PersonID, PersonFName, PersonMInitial, PersonLName)
VALUES
    (871, 'Cameron', 'T', 'Gray'),
    (872, 'Caroline', 'U', 'Hill'),
    (873, 'Carter', 'V', 'Kim'),
    (874, 'Charlotte', 'W', 'Mitchell'),
    (875, 'Chloe', 'X', 'Patel'),
    (876, 'Christian', 'Y', 'Baker'),
    (877, 'Claire', 'Z', 'Castillo'),
    (878, 'Connor', 'A', 'Davis'),
    (879, 'Daniel', 'B', 'Foster'),
    (880, 'David', 'C', 'Hall');

SET IDENTITY_INSERT Persons OFF;

-- Verification:
-- SELECT COUNT(*) AS MockStudents FROM Persons WHERE PersonID BETWEEN 641 AND 880;
-- Expected: 240.
