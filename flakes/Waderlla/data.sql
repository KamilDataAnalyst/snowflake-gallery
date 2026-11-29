-- Kod Śniegu: input tables for this flake (SQLite).
CREATE TABLE crystal (id INTEGER PRIMARY KEY, part TEXT, type TEXT, position REAL, length REAL, angle REAL, thickness REAL, size REAL);
INSERT INTO crystal VALUES (1, 'crystal_01', 'needle', 13, 9, 55, 1, 0),
(2, 'crystal_02', 'branch', 20, 27, 46, 2, 0),
(3, 'crystal_03', 'plate', 22, 6, 55, 1.5, 4),
(4, 'crystal_04', 'branch', 31, 36, 43, 2.5, 0),
(5, 'crystal_05', 'needle', 38, 14, 28, 1, 0),
(6, 'crystal_06', 'star', 42, 38, 55, 2, 3),
(7, 'crystal_07', 'branch', 50, 38, 39, 2.5, 0),
(8, 'crystal_08', 'plate', 55, 8, 45, 1.5, 5),
(9, 'crystal_09', 'needle', 60, 17, 26, 1, 0),
(10, 'crystal_10', 'branch', 70, 43, 42, 2, 2),
(11, 'crystal_11', 'star', 74, 22, 59, 1.5, 4),
(12, 'crystal_12', 'needle', 79, 13, 30, 1, 0),
(13, 'crystal_13', 'branch', 86, 17, 46, 1.5, 2),
(14, 'crystal_14', 'plate', 92, 5, 45, 1, 3);
CREATE TABLE branches (branch_id INTEGER PRIMARY KEY, position REAL, length REAL, angle REAL);
INSERT INTO branches VALUES (1, 15, 18, 62),
(2, 24, 28, 45),
(3, 34, 26, 51),
(4, 45, 40, 38),
(5, 54, 29, 42),
(6, 65, 21, 59),
(7, 75, 16, 30),
(8, 84, 10, 49);
CREATE TABLE crystals (branch_id INTEGER, size REAL, thickness REAL);
INSERT INTO crystals VALUES (1, 3, 1.5),
(2, 5, 2),
(4, 6, 2.5),
(5, 4, 2),
(7, 5, 1.5),
(8, 2, 1);
