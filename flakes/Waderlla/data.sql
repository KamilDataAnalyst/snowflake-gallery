-- Kod Śniegu: input tables for this flake (SQLite).
CREATE TABLE crystal (id INTEGER PRIMARY KEY, part TEXT, type TEXT, position REAL, length REAL, angle REAL, thickness REAL, size REAL);
INSERT INTO crystal VALUES (1, 'crystal_01', 'needle', 13, 11, 56, 1, 0),
(2, 'crystal_02', 'branch', 18, 27, 46, 2, 0),
(3, 'crystal_03', 'plate', 26, 7, 52, 1.5, 4),
(4, 'crystal_04', 'branch', 30, 37, 39, 2.5, 0),
(5, 'crystal_05', 'needle', 39, 12, 34, 1, 0),
(6, 'crystal_06', 'star', 44, 35, 58, 2, 3),
(7, 'crystal_07', 'branch', 48, 43, 34, 2.5, 0),
(8, 'crystal_08', 'plate', 56, 8, 44, 1.5, 5),
(9, 'crystal_09', 'needle', 64, 18, 27, 1, 0),
(10, 'crystal_10', 'branch', 67, 38, 46, 2, 2),
(11, 'crystal_11', 'star', 75, 23, 59, 1.5, 4),
(12, 'crystal_12', 'needle', 81, 12, 31, 1, 0),
(13, 'crystal_13', 'branch', 86, 15, 52, 1.5, 2),
(14, 'crystal_14', 'plate', 94, 5, 46, 1, 3);
CREATE TABLE branches (branch_id INTEGER PRIMARY KEY, position REAL, length REAL, angle REAL);
INSERT INTO branches VALUES (1, 17, 19, 63),
(2, 24, 31, 45),
(3, 37, 29, 46),
(4, 46, 37, 45),
(5, 55, 27, 46),
(6, 63, 24, 54),
(7, 75, 19, 36),
(8, 87, 10, 47);
CREATE TABLE crystals (branch_id INTEGER, size REAL, thickness REAL);
INSERT INTO crystals VALUES (1, 3, 1.5),
(2, 5, 2),
(4, 6, 2.5),
(5, 4, 2),
(7, 5, 1.5),
(8, 2, 1);
