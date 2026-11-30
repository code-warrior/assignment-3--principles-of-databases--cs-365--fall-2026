ALTER TABLE   `faculty`
  ADD INDEX   `idx_faculty_department`  (`department`, `first_name`, `middle_name`, `last_name`);

ALTER TABLE   `faculty`
  ADD INDEX   `idx_faculty_rank`  (`rank`, `first_name`, `middle_name`, `last_name`);

ALTER TABLE   `phone`
  ADD INDEX   `idx_phone_is_active`  (`is_active`);

ALTER TABLE `room`
  ADD UNIQUE INDEX `idx_room_location` (`building`, `number`);

ALTER TABLE `program`
  ADD UNIQUE INDEX `idx_room_name` (`name`);