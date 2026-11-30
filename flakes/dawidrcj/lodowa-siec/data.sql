-- Kod Śniegu: input tables for this flake (SQLite).
CREATE TABLE crystal (id INTEGER PRIMARY KEY, part TEXT, type TEXT, position REAL, length REAL, angle REAL, thickness REAL, size REAL);
INSERT INTO crystal VALUES (1, 'crystal_01', 'needle', 13, 10, 61, 1, 0),
(2, 'crystal_02', 'branch', 18, 23, 44, 2, 0),
(3, 'crystal_03', 'plate', 25, 7, 47, 1.5, 4),
(4, 'crystal_04', 'branch', 30, 40, 38, 2.5, 0),
(5, 'crystal_05', 'needle', 38, 14, 31, 1, 0),
(6, 'crystal_06', 'star', 43, 40, 59, 2, 3),
(7, 'crystal_07', 'branch', 50, 41, 35, 2.5, 0),
(8, 'crystal_08', 'plate', 56, 9, 49, 1.5, 5),
(9, 'crystal_09', 'needle', 60, 20, 30, 1, 0),
(10, 'crystal_10', 'branch', 68, 39, 43, 2, 2),
(11, 'crystal_11', 'star', 74, 20, 56, 1.5, 4),
(12, 'crystal_12', 'needle', 78, 11, 35, 1, 0),
(13, 'crystal_13', 'branch', 87, 17, 52, 1.5, 2),
(14, 'crystal_14', 'plate', 91, 5, 54, 1, 3);
CREATE TABLE branches (branch_id INTEGER PRIMARY KEY, position REAL, length REAL, angle REAL);
INSERT INTO branches VALUES (1, 16, 21, 55),
(2, 26, 27, 43),
(3, 36, 28, 49),
(4, 44, 40, 45),
(5, 53, 27, 42),
(6, 65, 23, 51),
(7, 74, 18, 31),
(8, 84, 9, 49);
CREATE TABLE crystals (branch_id INTEGER, size REAL, thickness REAL);
INSERT INTO crystals VALUES (1, 3, 1.5),
(2, 5, 2),
(4, 6, 2.5),
(5, 4, 2),
(7, 5, 1.5),
(8, 2, 1);
