
-- Connect programs to their faculty directors.
CREATE TABLE `faculty_program` (
  `program_id` SMALLINT NOT NULL,
  `faculty_email` VARCHAR(128) NOT NULL,

  PRIMARY KEY (`program_id`),
  KEY `idx_faculty_program_faculty_email` (`faculty_email`),

  CONSTRAINT `fk_faculty_program_program`
    FOREIGN KEY (`program_id`)
    REFERENCES `program` (`id`)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

  CONSTRAINT `fk_faculty_program_faculty`
    FOREIGN KEY (`faculty_email`)
    REFERENCES `faculty` (`email`)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

INSERT INTO `faculty_program` (`faculty_email`, `program_id`)
VALUES
(@jasinski, 1),
(@slaboch, 2),
(@dealmeida, 3),
(@tatoglu, 4),
(@asaki, 5),
(@shen, 6),
(@moslehpour, 7),
(@horowitz, 8),
(@tayeen, 9),
(@sohn, 10);
