
-- Add indexes to improve filtering and searching.

ALTER TABLE `faculty`
  ADD INDEX `idx_faculty_department` (`department`),
  ADD INDEX `idx_faculty_rank` (`rank`);

ALTER TABLE `phone`
  ADD INDEX `idx_phone_is_active` (`is_active`);

ALTER TABLE `room`
  ADD INDEX `idx_room_building_number` (`building`, `number`);

ALTER TABLE `program`
  ADD INDEX `idx_program_department` (`department`);

-- EXPLAIN statements to examine index usage.

EXPLAIN
SELECT email
FROM faculty
WHERE department = 'Computing Sciences';

EXPLAIN
SELECT email
FROM faculty
WHERE rank = 'Professor';

EXPLAIN
SELECT id
FROM room
WHERE building = 'UT'
AND number LIKE '2%';

EXPLAIN
SELECT id
FROM program
WHERE department = 'Computing Sciences';
