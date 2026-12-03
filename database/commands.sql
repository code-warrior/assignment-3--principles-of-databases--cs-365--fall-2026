SELECT DISTINCT
  CONCAT_WS(' ', first_name, last_name) AS `Name`,
  department AS `Department`
FROM faculty
ORDER BY `Department`, `Name`;

SELECT
  CONCAT_WS(' ', f.first_name, f.middle_name, f.last_name) AS `Name`,
  f.department AS `Department`,
  CONCAT_WS(' ', r.building, r.number) AS `Location`
FROM faculty AS f
JOIN faculty_room AS fr ON fr.email = f.email
JOIN room AS r ON r.id = fr.room_id
WHERE f.department = 'Computing Sciences'
ORDER BY `Name`;

SELECT
  CONCAT_WS(' ', f.first_name, f.middle_name, f.last_name) AS `Name`,
  f.department AS `Department`,
  CONCAT_WS(' ', r.building, r.number) AS `Location`,
  fp.extension AS `Extension`
FROM faculty AS f
JOIN faculty_room AS fr ON fr.email = f.email
JOIN room AS r ON r.id = fr.room_id
JOIN faculty_phone AS fp ON fp.email = f.email
WHERE f.department = 'Computing Sciences'
ORDER BY `Name`;

SELECT DISTINCT
  CONCAT_WS(' ', f.first_name, f.middle_name, f.last_name) AS `Name`,
  f.department AS `Department`,
  CONCAT_WS(' ', r.building, r.number) AS `Location`,
  fp.extension AS `Extension`
FROM faculty AS f
JOIN faculty_room AS fr ON fr.email = f.email
JOIN room AS r ON r.id = fr.room_id
JOIN faculty_phone AS fp ON fp.email = f.email
WHERE r.building = 'UT'
  AND r.number LIKE '2%'
ORDER BY `Department`, `Location`, `Name`;

SELECT DISTINCT
  CONCAT_WS(' ', f.first_name, f.middle_name, f.last_name) AS `Faculty`, '' AS `...directs...`,
  CONCAT(p.name, ' (', p.department, ')') AS `Program (Department)`
FROM program AS p
JOIN faculty AS f ON f.email = p.director_email
ORDER BY `Program (Department)`;

SELECT
  CONCAT_WS(' ', first_name, middle_name, last_name) AS `Faculty`, `rank` AS `Rank`
FROM faculty
WHERE `rank` IN ('Assistant Professor', 'Associate Professor', 'Professor')
ORDER BY `Rank`;

SELECT extension, IF(is_active, 'TRUE', 'FALSE') AS is_active
FROM phone
WHERE extension = 4502;

START TRANSACTION;

UPDATE faculty_room
SET room_id = 30
WHERE email = 'minli';

UPDATE phone
SET is_active = FALSE
WHERE extension = 4502;

DELETE FROM faculty
WHERE email = 'agboola';

COMMIT;

SELECT
  CONCAT_WS(' ', f.first_name, f.middle_name, f.last_name) AS `Name`,
  f.department AS `Department`,
  CONCAT_WS(' ', r.building, r.number) AS `Location`,
  fp.extension AS `Extension`
FROM faculty AS f
JOIN faculty_room AS fr ON fr.email = f.email
JOIN room AS r ON r.id = fr.room_id
JOIN faculty_phone AS fp ON fp.email = f.email
WHERE f.department = 'Computing Sciences'
ORDER BY `Name`;

SELECT extension, IF(is_active, 'TRUE', 'FALSE') AS is_active
FROM phone
WHERE extension = 4502;
