CREATE TABLE IF NOT EXISTS faculty_program (
  program_id    SMALLINT     NOT NULL,
  faculty_email VARCHAR(128) NOT NULL,

  PRIMARY KEY (program_id),

  FOREIGN KEY (program_id) REFERENCES program (id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

  FOREIGN KEY (faculty_email) REFERENCES faculty (email)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

-- Faculty Director for each program.
INSERT INTO faculty_program (program_id, faculty_email)
VALUES
  (1,  @jasinski),
  (2,  @slaboch),
  (3,  @dealmeida),
  (4,  @tatoglu),
  (5,  @asaki),
  (6,  @shen),
  (7,  @moslehpour),
  (8,  @horowitz),
  (9,  @tayeen),
  (10, @sohn);