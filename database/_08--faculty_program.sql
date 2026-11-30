-- Faculty-to-Program Relationship
-- One-to-many relationship from Faculty to Program.
-- Each program has one director.
-- A faculty member may direct multiple programs.
USE ceta_faculty;

DROP TABLE IF EXISTS `faculty_program`;

CREATE TABLE IF NOT EXISTS `faculty_program` (
  `program_id` SMALLINT NOT NULL,
  `faculty_email` VARCHAR(128) NOT NULL,
  PRIMARY KEY (`program_id`),
  KEY `idx_faculty_program_faculty_email` (`faculty_email`),
  CONSTRAINT `fk_faculty_program_program`
    FOREIGN KEY (`program_id`) REFERENCES `program` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_faculty_program_faculty`
    FOREIGN KEY (`faculty_email`) REFERENCES `faculty` (`email`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

INSERT INTO `faculty_program` (`program_id`, `faculty_email`) VALUES
(1, 'jasinski'),
(2, 'slaboch'),
(3, 'cetaaudio'),
(4, 'tatoglu'),
(5, 'asaki'),
(6, 'xshen'),
(7, 'moslehpou'),
(8, 'dhorowitz'),
(9, 'tayeen'),
(10, 'sohn');
