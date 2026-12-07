DROP TABLE IF EXISTS `faculty_program`;

CREATE TABLE IF NOT EXISTS `faculty_program`
(
  `program_id`  SMALLINT  NOT NULL,
  `email`   VARCHAR(128)  NOT NULL,

  PRIMARY KEY (program_id),

  FOREIGN KEY (program_id)
    REFERENCES `program` (id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

  FOREIGN KEY (email)
    REFERENCES `faculty` (email)
    ON DELETE CASCADE
    ON UPDATE CASCADE
)ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

INSERT INTO `faculty_program`
(program_id, email)
VALUES
(1, @jasinski),
(2, @slaboch),
(3, @dealmeida),
(4, @tatoglu),
(5, @asaki),
(6, @shen),
(7, @moslehpour),
(8, @horowitz),
(9, @tayeen),
(10, @sohn);