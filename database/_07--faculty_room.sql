-- Faculty-to-Room Relationship
-- One-to-many relationship from Room to Faculty.
-- Each faculty member is assigned at most one room.
-- Multiple faculty members may share a room.
-- This accommodates adjunct offices.
USE ceta_faculty;

DROP TABLE IF EXISTS `faculty_room`;

CREATE TABLE IF NOT EXISTS `faculty_room` (
  `faculty_email` VARCHAR(128) NOT NULL,
  `room_id` SMALLINT NOT NULL,
  PRIMARY KEY (`faculty_email`),
  KEY `idx_faculty_room_room_id` (`room_id`),
  CONSTRAINT `fk_faculty_room_faculty`
    FOREIGN KEY (`faculty_email`) REFERENCES `faculty` (`email`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_faculty_room_room`
    FOREIGN KEY (`room_id`) REFERENCES `room` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

INSERT INTO `faculty_room` (`faculty_email`, `room_id`) VALUES
('abuaisheh', 99),
('ahmar', 113),
('alnajjar', 84),
('asaki', 115),
('assasi', 3),
('bambury', 67),
('bensaoud', 127),
('campana', 120),
('canistrar', 118),
('crosbie', 66),
('danesh', 69),
('ddavis', 70),
('cetaaudio', 110),
('fang', 103),
('ghosh', 101),
('hadad', 116),
('kmhill', 104),
('jerhill', 4),
('dhorowitz', 68),
('jasinski', 126),
('jung', 25),
('keshawarz', 105),
('dbk', 129),
('minli', 119),
('qliu', 94),
('mahanta', 93),
('mellodge', 124),
('miar', 125),
('milanovic', 98),
('semoon', 130),
('moslehpou', 123),
('obst', 122),
('hpark', 114),
('pines', 102),
('raphael', 131),
('rosiene', 42),
('irussell', 45),
('sahay', 100),
('sawruk', 72),
('sseddighi', 92),
('xshen', 95),
('shertukde', 117),
('shuman', 96),
('slaboch', 121),
('sohn', 109),
('kessmith', 108),
('sussmann', 107),
('tatoglu', 112),
('tayeen', 41),
('vanegas', 31),
('sonwang', 128),
('jinyang', 111),
('yyang', 133),
('yavuzturk', 132),
('yyu', 97),
('agboola', 30);
