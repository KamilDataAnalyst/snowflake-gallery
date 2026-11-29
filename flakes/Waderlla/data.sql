-- Kod Śniegu: input tables for this flake (SQLite).
CREATE TABLE crystal (id INTEGER PRIMARY KEY, part TEXT, type TEXT, position REAL, length REAL, angle REAL, thickness REAL, size REAL);
INSERT INTO crystal VALUES (1, 'crystal_01', 'needle', 13, 9, 61, 1, 0),
(2, 'crystal_02', 'branch', 19, 21, 41, 2, 0),
(3, 'crystal_03', 'plate', 24, 5, 47, 1.5, 4),
(4, 'crystal_04', 'branch', 33, 37, 39, 2.5, 0),
(5, 'crystal_05', 'needle', 36, 16, 32, 1, 0),
(6, 'crystal_06', 'star', 44, 35, 58, 2, 3),
(7, 'crystal_07', 'branch', 48, 40, 37, 2.5, 0),
(8, 'crystal_08', 'plate', 57, 9, 48, 1.5, 5),
(9, 'crystal_09', 'needle', 62, 19, 25, 1, 0),
(10, 'crystal_10', 'branch', 70, 40, 45, 2, 2),
(11, 'crystal_11', 'star', 73, 19, 59, 1.5, 4),
(12, 'crystal_12', 'needle', 81, 11, 36, 1, 0),
(13, 'crystal_13', 'branch', 84, 16, 52, 1.5, 2),
(14, 'crystal_14', 'plate', 92, 4, 54, 1, 3);
CREATE TABLE branches (branch_id INTEGER PRIMARY KEY, position REAL, length REAL, angle REAL);
INSERT INTO branches VALUES (1, 16, 22, 55),
(2, 25, 36, 48),
(3, 35, 29, 53),
(4, 45, 34, 39),
(5, 54, 27, 43),
(6, 65, 23, 56),
(7, 74, 16, 39),
(8, 85, 10, 45);
CREATE TABLE crystals (branch_id INTEGER, size REAL, thickness REAL);
INSERT INTO crystals VALUES (1, 3, 1.5),
(2, 5, 2),
(4, 6, 2.5),
(5, 4, 2),
(7, 5, 1.5),
(8, 2, 1);
