-- Faculty-to-Phone Relationship
-- One-to-one relationship.
-- Each faculty member can have one phone extension.
-- Each phone extension can belong to one faculty member.
USE ceta_faculty;

DROP TABLE IF EXISTS `faculty_phone`;

CREATE TABLE IF NOT EXISTS `faculty_phone` (
  `faculty_email` VARCHAR(128) NOT NULL,
  `extension` SMALLINT NOT NULL,
  PRIMARY KEY (`faculty_email`),
  UNIQUE KEY `uq_faculty_phone_extension` (`extension`),

  CONSTRAINT `fk_faculty_phone_faculty`
    FOREIGN KEY (`faculty_email`) REFERENCES `faculty` (`email`)
    ON DELETE CASCADE ON UPDATE CASCADE,

  CONSTRAINT `fk_faculty_phone_phone`
    FOREIGN KEY (`extension`) REFERENCES `phone` (`extension`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

INSERT INTO `faculty_phone` (`faculty_email`, `extension`) VALUES
('abuaisheh', 5479),
('ahmar', 4681),
('alnajjar', 5015),
('asaki', 4185),
('assasi', 4931),
('bambury', 5953),
('bensaoud', 5481),
('campana', 4629),
('canistrar', 5358),
('crosbie', 4755),
('danesh', 5074),
('ddavis', 4094),
('cetaaudio', 4758),
('fang', 4845),
('ghosh', 5523),
('hadad', 4308),
('kmhill', 5086),
('jerhill', 4947),
('dhorowitz', 4764),
('jasinski', 4323),
('jung', 4917),
('keshawarz', 4032),
('dbk', 5808),
('minli', 5420),
('qliu', 4859),
('mahanta', 4866),
('mellodge', 5334),
('miar', 4224),
('milanovic', 4325),
('semoon', 4763),
('moslehpou', 4211),
('obst', 4112),
('hpark', 4366),
('pines', 4560),
('raphael', 4864),
('rosiene', 4699),
('irussell', 4191),
('sahay', 4852),
('sawruk', 5763),
('sseddighi', 4614),
('xshen', 5563),
('shertukde', 4847),
('shuman', 5483),
('slaboch', 4869),
('sohn', 4894),
('kessmith', 4846),
('sussmann', 4615),
('tatoglu', 4591),
('tayeen', 4104),
('vanegas', 5925),
('sonwang', 4855),
('jinyang', 4044),
('yyang', 4316),
('yavuzturk', 5554),
('yyu', 4752),
('agboola', 4502);
