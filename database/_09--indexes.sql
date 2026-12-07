-- Support faculty lookups by department and by rank.
CREATE INDEX idx_faculty_department ON faculty (department);
CREATE INDEX idx_faculty_rank ON faculty (`rank`);

-- Support room lookups by building and room number.
CREATE INDEX idx_room_building_number ON room (building, number);

-- Support program lookups by department.
CREATE INDEX idx_program_department ON program (department);

-- Support phone inventory lookups by active status.
CREATE INDEX idx_phone_is_active ON phone (is_active);