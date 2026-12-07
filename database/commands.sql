-- Command 1
SELECT DISTINCT
  CONCAT_WS(' ', `first_name`, `middle_name`, `last_name`) AS `Name`,
  `department` AS `Department`
FROM `faculty`
ORDER BY `Department`, `Name`;

-- Command 2
SELECT
  CONCAT_WS(' ', f.`first_name`, f.`middle_name`, f.`last_name`) AS `Name`,
  f.`department` AS `Department`,
  CONCAT(r.`building`, ' ', r.`number`) AS `Location`
FROM `faculty` AS f
  INNER JOIN `faculty_room` AS fr ON fr.`email` = f.`email`
  INNER JOIN `room` AS r ON r.`id` = fr.`room_id`
WHERE f.`department` = 'Computing Sciences'
ORDER BY `Name`;

-- Command 3
SELECT
  CONCAT_WS(' ', f.`first_name`, f.`middle_name`, f.`last_name`) AS `Name`,
  f.`department` AS `Department`,
  CONCAT(r.`building`, ' ', r.`number`) AS `Location`,
  fp.`extension` AS `Extension`
FROM `faculty` AS f
  INNER JOIN `faculty_room` AS fr ON fr.`email` = f.`email`
  INNER JOIN `room` AS r ON r.`id` = fr.`room_id`
  INNER JOIN `faculty_phone` AS fp ON fp.`email` = f.`email`
WHERE f.`department` = 'Computing Sciences'
ORDER BY `Name`;

-- Command 4
SELECT DISTINCT
  CONCAT_WS(' ', f.`first_name`, f.`middle_name`, f.`last_name`) AS `Name`,
  f.`department` AS `Department`,
  CONCAT(r.`building`, ' ', r.`number`) AS `Location`,
  fp.`extension` AS `Extension`
FROM `faculty` AS f
  INNER JOIN `faculty_room` AS fr ON fr.`email` = f.`email`
  INNER JOIN `room` AS r ON r.`id` = fr.`room_id`
  INNER JOIN `faculty_phone` AS fp ON fp.`email` = f.`email`
WHERE r.`building` = 'UT'
  AND r.`number` LIKE '2%'
ORDER BY `Department`, `Location`;

-- Command 5
SELECT DISTINCT
  CONCAT_WS(' ', f.`first_name`, f.`middle_name`, f.`last_name`) AS `Faculty`,
  '' AS `...directs...`,
  CONCAT(p.`name`, ' (', p.`department`, ')') AS `Program (Department)`
FROM `faculty` AS f
  INNER JOIN `faculty_program` AS fpr ON fpr.`email` = f.`email`
  INNER JOIN `program` AS p ON p.`id` = fpr.`program_id`
ORDER BY `Program (Department)`;

-- Command 6
SELECT DISTINCT
  CONCAT_WS(' ', f.`first_name`, f.`middle_name`, f.`last_name`) AS `Faculty`,
  `rank` AS `Rank`
FROM `faculty` AS f
WHERE `rank` IN ('Assistant Professor', 'Associate Professor', 'Professor')
ORDER BY `Rank`, `Faculty`;

-- Command 7

-- Before
SELECT
  CONCAT_WS(' ', f.`first_name`, f.`middle_name`, f.`last_name`) AS `Name`,
  f.`department` AS `Department`,
  CONCAT(r.`building`, ' ', r.`number`) AS `Location`,
  fp.`extension` AS `Extension`
FROM `faculty` AS f
  INNER JOIN `faculty_room` AS fr ON fr.`email` = f.`email`
  INNER JOIN `room` AS r ON r.`id` = fr.`room_id`
  INNER JOIN `faculty_phone` AS fp ON fp.`email` = f.`email`
WHERE f.`department` = 'Computing Sciences'
ORDER BY `Name`;

SELECT `extension`, IF(`is_active`, 'TRUE', 'FALSE') AS `is_active`
FROM `phone`
WHERE `extension` = 4502;

-- Update
START TRANSACTION;

UPDATE `phone`
SET `is_active` = FALSE
WHERE `extension` = 4502;

UPDATE `faculty_room`
SET `room_id` = (
          SELECT `id`
          FROM `room`
          WHERE `building` = 'D'
          AND `number` = '310A'
        )
WHERE `email` = 'minli';

DELETE FROM `faculty`
WHERE `email` = 'agboola';

COMMIT;

-- After
SELECT
  CONCAT_WS(' ', f.`first_name`, f.`middle_name`, f.`last_name`) AS `Name`,
  f.`department` AS `Department`,
  CONCAT(r.`building`, ' ', r.`number`) AS `Location`,
  fp.`extension` AS `Extension`
FROM `faculty` AS f
  INNER JOIN `faculty_room` AS fr ON fr.`email` = f.`email`
  INNER JOIN `room` AS r ON r.`id` = fr.`room_id`
  INNER JOIN `faculty_phone` AS fp ON fp.`email` = f.`email`
WHERE f.`department` = 'Computing Sciences'
ORDER BY `Name`;

SELECT `extension`, IF(`is_active`, 'TRUE', 'FALSE') AS `is_active`
FROM `phone`
WHERE `extension` = 4502;