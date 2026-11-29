
-- Add extensions missing from the original phone table.
INSERT INTO `phone` (`extension`, `is_active`)
VALUES
(4764, TRUE),
(5015, TRUE);

-- Connect faculty members to their phone extensions.
CREATE TABLE `faculty_phone` (
  `faculty_email` VARCHAR(128) NOT NULL,
  `extension` SMALLINT NOT NULL,

  PRIMARY KEY (`faculty_email`),
  KEY `idx_faculty_phone_extension` (`extension`),

  CONSTRAINT `fk_faculty_phone_faculty`
    FOREIGN KEY (`faculty_email`)
    REFERENCES `faculty` (`email`)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

  CONSTRAINT `fk_faculty_phone_phone`
    FOREIGN KEY (`extension`)
    REFERENCES `phone` (`extension`)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

INSERT INTO `faculty_phone` (`faculty_email`, `extension`)
VALUES
(@aisheh, 5479),
(@agboola, 4502),
(@ahmar, 4681),
(@assasi, 4931),
(@bambury, 5953),
(@bensaoud, 5481),
(@campana, 4629),
(@canistraro, 5358),
(@crosbie, 4755),
(@danesh, 5074),
(@davis, 4094),
(@cetaaudio, 4758),
(@dealmeida, 4758),
(@fang, 4845),
(@ghosh, 5523),
(@hill, 5086),
(@jerhil, 4947),
(@horowitz, 4764),
(@jasinski, 4323),
(@jung, 4917),
(@keshawarz, 4032),
(@dongbin, 5808),
(@mingjun, 5420),
(@qisi, 4859),
(@mahanta, 4866),
(@mellodge, 5334),
(@miar, 4224),
(@milanovic, 4325),
(@moon, 4763),
(@moslehpour, 4211),
(@obst, 4112),
(@park, 4366),
(@pines, 4560),
(@raphael, 4864),
(@rosiene, 4699),
(@russell, 4191),
(@sahay, 4852),
(@sawruk, 5763),
(@seddighikhavidak, 4614),
(@shen, 5563),
(@shertukde, 4847),
(@shuman, 5483),
(@slaboch, 4869),
(@smith, 4846),
(@sohn, 4894),
(@sussmann, 4615),
(@tatoglu, 4591),
(@tayeen, 4104),
(@vanegas, 5925),
(@wang, 4855),
(@yang, 4316),
(@yavuzturk, 5554),
(@yu, 4752),
(@hadad, 4308),
(@alnajjar, 5015),
(@asaki, 4185);
