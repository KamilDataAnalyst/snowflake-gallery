-- Kod Śniegu: input tables for this flake (SQLite).
CREATE TABLE crystal (id INTEGER PRIMARY KEY, part TEXT, type TEXT, position REAL, length REAL, angle REAL, thickness REAL, size REAL);
INSERT INTO crystal VALUES (1, 'crystal_01', 'needle', 10, 11, 57, 1, 0),
(2, 'crystal_02', 'branch', 17, 22, 42, 2, 0),
(3, 'crystal_03', 'plate', 22, 5, 52, 1.5, 4),
(4, 'crystal_04', 'branch', 30, 38, 43, 2.5, 0),
(5, 'crystal_05', 'needle', 36, 16, 26, 1, 0),
(6, 'crystal_06', 'star', 44, 40, 55, 2, 3),
(7, 'crystal_07', 'branch', 50, 47, 33, 2.5, 0),
(8, 'crystal_08', 'plate', 58, 9, 43, 1.5, 5),
(9, 'crystal_09', 'needle', 64, 19, 29, 1, 0),
(10, 'crystal_10', 'branch', 66, 33, 40, 2, 2),
(11, 'crystal_11', 'star', 74, 19, 62, 1.5, 4),
(12, 'crystal_12', 'needle', 80, 13, 32, 1, 0),
(13, 'crystal_13', 'branch', 87, 18, 46, 1.5, 2),
(14, 'crystal_14', 'plate', 90, 4, 54, 1, 3);
CREATE TABLE branches (branch_id INTEGER PRIMARY KEY, position REAL, length REAL, angle REAL);
INSERT INTO branches VALUES (1, 15, 22, 65),
(2, 26, 29, 44),
(3, 36, 22, 51),
(4, 46, 41, 37),
(5, 56, 27, 40),
(6, 65, 21, 54),
(7, 76, 20, 38),
(8, 83, 11, 54);
CREATE TABLE crystals (branch_id INTEGER, size REAL, thickness REAL);
INSERT INTO crystals VALUES (1, 3, 1.5),
(2, 5, 2),
(4, 6, 2.5),
(5, 4, 2),
(7, 5, 1.5),
(8, 2, 1);
