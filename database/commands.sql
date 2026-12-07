-- Command 1: List unique faculty names and departments.
SELECT DISTINCT
  CONCAT_WS(' ', first_name, last_name) AS Name,
  department AS Department
FROM faculty
ORDER BY Department, Name;

-- Command 2: List Computing Sciences faculty and their offices.
SELECT
  CONCAT_WS(' ', f.first_name, f.last_name) AS Name,
  f.department AS Department,
  CONCAT_WS(' ', r.building, r.number) AS Location
FROM faculty AS f
JOIN faculty_room AS fr ON fr.faculty_email = f.email
JOIN room AS r ON r.id = fr.room_id
WHERE f.department = 'Computing Sciences'
ORDER BY Name;

-- Command 3: List Computing Sciences faculty, offices, and extensions.
SELECT
  CONCAT_WS(' ', f.first_name, f.last_name) AS Name,
  f.department AS Department,
  CONCAT_WS(' ', r.building, r.number) AS Location,
  fp.extension AS Extension
FROM faculty AS f
JOIN faculty_room AS fr ON fr.faculty_email = f.email
JOIN room AS r ON r.id = fr.room_id
JOIN faculty_phone AS fp ON fp.faculty_email = f.email
WHERE f.department = 'Computing Sciences'
ORDER BY Name;

-- Command 4: List faculty offices on the second floor of United Technologies.
SELECT DISTINCT
  CONCAT_WS(' ', f.first_name, f.last_name) AS Name,
  f.department AS Department,
  CONCAT_WS(' ', r.building, r.number) AS Location,
  fp.extension AS Extension
FROM room AS r
JOIN faculty_room AS fr ON fr.room_id = r.id
JOIN faculty AS f ON f.email = fr.faculty_email
JOIN faculty_phone AS fp ON fp.faculty_email = f.email
WHERE r.building = 'UT'
  AND r.number LIKE '2%'
ORDER BY Department, Location, Name;

-- Command 5: List faculty directors and their programs.
SELECT DISTINCT
  CONCAT_WS(' ', f.first_name, f.middle_name, f.last_name) AS Faculty,
  '' AS `...directs...`,
  CONCAT(p.name, ' (', p.department, ')') AS `Program (Department)`
FROM faculty_program AS fp
JOIN faculty AS f ON f.email = fp.faculty_email
JOIN program AS p ON p.id = fp.program_id
ORDER BY `Program (Department)`;

-- Command 6: List faculty in the three requested professor ranks.
SELECT
  CONCAT_WS(' ', first_name, middle_name, last_name) AS Faculty,
  `rank` AS `Rank`
FROM faculty
WHERE `rank` IN ('Assistant Professor', 'Associate Professor', 'Professor')
ORDER BY `Rank`;

-- Command 7: Show the Computing Sciences roster before the move.
SELECT
  CONCAT_WS(' ', f.first_name, f.last_name) AS Name,
  f.department AS Department,
  CONCAT_WS(' ', r.building, r.number) AS Location,
  fp.extension AS Extension
FROM faculty AS f
JOIN faculty_room AS fr ON fr.faculty_email = f.email
JOIN room AS r ON r.id = fr.room_id
JOIN faculty_phone AS fp ON fp.faculty_email = f.email
WHERE f.department = 'Computing Sciences'
ORDER BY Name;

SELECT extension, IF(is_active, 'TRUE', 'FALSE') AS is_active
FROM phone
WHERE extension = 4502;

START TRANSACTION;

-- Keep Agboola's phone record and mark the extension as inactive.
UPDATE phone
SET is_active = FALSE
WHERE extension = 4502;

-- The foreign keys remove Agboola's room and phone assignments.
DELETE FROM faculty
WHERE first_name = 'Olusola'
  AND last_name = 'Agboola'
  AND department = 'Computing Sciences';

-- Room ID 30 is D 310A in the starter room table.
UPDATE faculty_room AS fr
JOIN faculty AS f ON f.email = fr.faculty_email
SET fr.room_id = 30
WHERE f.first_name = 'Mingjun'
  AND f.last_name = 'Li'
  AND f.department = 'Computing Sciences';

COMMIT;

-- Show the roster and extension status after the move.
SELECT
  CONCAT_WS(' ', f.first_name, f.last_name) AS Name,
  f.department AS Department,
  CONCAT_WS(' ', r.building, r.number) AS Location,
  fp.extension AS Extension
FROM faculty AS f
JOIN faculty_room AS fr ON fr.faculty_email = f.email
JOIN room AS r ON r.id = fr.room_id
JOIN faculty_phone AS fp ON fp.faculty_email = f.email
WHERE f.department = 'Computing Sciences'
ORDER BY Name;

SELECT extension, IF(is_active, 'TRUE', 'FALSE') AS is_active
FROM phone
WHERE extension = 4502;