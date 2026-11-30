-- Index for searching faculty by department
CREATE INDEX idx_faculty_department ON faculty (department);

-- Index for searching active and inactive phone extensions
CREATE INDEX idx_phone_is_active ON phone (is_active);

-- Index for searching rooms by building and room number
CREATE INDEX idx_room_location ON room (building, number);

-- Index for searching programs by name
CREATE INDEX idx_program_name ON program (name);

-- faculty_phone already has indexes on email and extension
-- faculty_room already has indexes on email and room_id
-- faculty_program already has indexes on program_id and email
-- No additional indexes were needed for these relations