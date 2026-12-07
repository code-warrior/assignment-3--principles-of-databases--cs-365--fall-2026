DROP TABLE IF EXISTS `faculty_program`;

CREATE TABLE IF NOT EXISTS `faculty_program` (
  `email` VARCHAR(128) NOT NULL,
  `program_id` SMALLINT NOT NULL,

  PRIMARY KEY (program_id),
  FOREIGN KEY (email) REFERENCES `faculty` (email)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  FOREIGN KEY (program_id) REFERENCES `program` (id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

INSERT INTO `faculty_program`
(`email`, `program_id`)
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
