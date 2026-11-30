-- 1. Faculty names and departments, ordered by department (56 source rows).
-- The starter data contains two Michael deAlmeida email records, so this
-- preserves the README expected row count but displays that name twice.
SELECT
  CONCAT(`first_name`, ' ', `last_name`) AS `Name`,
  `department` AS `Department`
FROM `faculty`
ORDER BY `department`, `Name`;

-- 2. Computing Sciences faculty and office locations.
SELECT
  CONCAT(f.`first_name`, ' ', f.`last_name`) AS `Name`,
  f.`department` AS `Department`,
  CONCAT(r.`building`, ' ', r.`number`) AS `Location`
FROM `faculty` AS f
JOIN `faculty_room` AS fr ON fr.`faculty_email` = f.`email`
JOIN `room` AS r ON r.`id` = fr.`room_id`
WHERE f.`department` = 'Computing Sciences'
ORDER BY `Name`;

-- 3. Computing Sciences faculty, office locations, and extensions.
SELECT
  CONCAT(f.`first_name`, ' ', f.`last_name`) AS `Name`,
  f.`department` AS `Department`,
  CONCAT(r.`building`, ' ', r.`number`) AS `Location`,
  fp.`extension` AS `Extension`
FROM `faculty` AS f
JOIN `faculty_room` AS fr ON fr.`faculty_email` = f.`email`
JOIN `room` AS r ON r.`id` = fr.`room_id`
JOIN `faculty_phone` AS fp ON fp.`faculty_email` = f.`email`
WHERE f.`department` = 'Computing Sciences'
ORDER BY `Name`;

-- 4. Faculty offices on the second floor of United Technologies.
SELECT DISTINCT
  CONCAT(f.`first_name`, ' ', f.`last_name`) AS `Name`,
  f.`department` AS `Department`,
  CONCAT(r.`building`, ' ', r.`number`) AS `Location`,
  fp.`extension` AS `Extension`
FROM `faculty` AS f
JOIN `faculty_room` AS fr ON fr.`faculty_email` = f.`email`
JOIN `room` AS r ON r.`id` = fr.`room_id`
JOIN `faculty_phone` AS fp ON fp.`faculty_email` = f.`email`
WHERE r.`building` = 'UT'
  AND r.`number` REGEXP '^2[0-9]{2}[A-Z]?$'
ORDER BY `Location`, `Name`;

-- 5. Faculty directors and the programs they direct.
SELECT
  CONCAT(f.`first_name`, ' ', f.`last_name`) AS `Faculty`,
  ' ' AS `...directs...`,
  CONCAT(p.`name`, ' (', p.`department`, ')') AS `Program (Department)`
FROM `faculty_program` AS fpr
JOIN `faculty` AS f ON f.`email` = fpr.`faculty_email`
JOIN `program` AS p ON p.`id` = fpr.`program_id`
ORDER BY p.`id`;

-- 6. Assistant professors, associate professors, and professors.
SELECT
  CONCAT(`first_name`, ' ', `last_name`) AS `Faculty`,
  `rank` AS `Rank`
FROM `faculty`
WHERE `rank` IN ('Assistant Professor', 'Associate Professor', 'Professor')
ORDER BY FIELD(`rank`, 'Assistant Professor', 'Associate Professor', 'Professor'),
         `Faculty`;

-- 7. Remove Professor Agboola, move Professor Li to D 310A, and deactivate 4502.
START TRANSACTION;
UPDATE `faculty_room`
SET `room_id` = (SELECT `id` FROM `room` WHERE `building` = 'D' AND `number` = '310A')
WHERE `faculty_email` = 'minli';
DELETE FROM `faculty`
WHERE `email` = 'agboola';
UPDATE `phone`
SET `is_active` = FALSE
WHERE `extension` = 4502;
COMMIT;

-- Verify the updated Computing Sciences directory.
SELECT
  CONCAT(f.`first_name`, ' ', f.`last_name`) AS `Name`,
  f.`department` AS `Department`,
  CONCAT(r.`building`, ' ', r.`number`) AS `Location`,
  fp.`extension` AS `Extension`
FROM `faculty` AS f
JOIN `faculty_room` AS fr ON fr.`faculty_email` = f.`email`
JOIN `room` AS r ON r.`id` = fr.`room_id`
JOIN `faculty_phone` AS fp ON fp.`faculty_email` = f.`email`
WHERE f.`department` = 'Computing Sciences'
ORDER BY `Name`;

SELECT `extension`, IF(`is_active`, 'TRUE', 'FALSE') AS `is_active`
FROM `phone`
WHERE `extension` = 4502;
