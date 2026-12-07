CREATE TABLE IF NOT EXISTS faculty_phone (
  faculty_email VARCHAR(128) NOT NULL,
  extension     SMALLINT     NOT NULL,

  PRIMARY KEY (faculty_email),
  UNIQUE KEY (extension),

  FOREIGN KEY (faculty_email) REFERENCES faculty (email)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

  FOREIGN KEY (extension) REFERENCES phone (extension)
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

-- There's two extensions missing from phone, but are on the contact sheet.
INSERT INTO phone (extension, is_active)
VALUES
    (5015, TRUE),
    (4764, TRUE);

-- phone extensions for all CETA faculty.
INSERT INTO faculty_phone (faculty_email, extension)
VALUES
  (@tayeen,             4104),
  (@bensaoud,           5481),
  (@jung,               4917),
  (@rosiene,            4699),
  (@russell,            4191),
  (@mingjun,            5420),
  (@agboola,            4502),
  (@vanegas,            5925),
  (@aisheh,             5479),
  (@ahmar,              4681),
  (@alnajjar,           5015),
  (@asaki,              4185),
  (@assasi,             4931),
  (@bambury,            5953),
  (@campana,            4629),
  (@canistraro,         5358),
  (@crosbie,            4755),
  (@danesh,             5074),
  (@davis,              4094),
  (@dealmeida,          4758),
  (@fang,               4845),
  (@ghosh,              5523),
  (@hill,               5086),
  (@jerhil,             4947),
  (@horowitz,           4764),
  (@jasinski,           4323),
  (@keshawarz,          4032),
  (@dongbin,            5808),
  (@qisi,               4859),
  (@mahanta,            4866),
  (@mellodge,           5334),
  (@miar,               4224),
  (@milanovic,          4325),
  (@moon,               4763),
  (@moslehpour,         4211),
  (@obst,               4112),
  (@park,               4366),
  (@pines,              4560),
  (@raphael,            4864),
  (@sahay,              4852),
  (@sawruk,             5763),
  (@seddighikhavidak,   4614),
  (@shen,               5563),
  (@shertukde,          4847),
  (@shuman,             5483),
  (@slaboch,            4869),
  (@smith,              4846),
  (@sohn,               4894),
  (@sussmann,           4615),
  (@tatoglu,            4591),
  (@wang,               4855),
  (@yyang,              4316),
  (@yavuzturk,          5554),
  (@yu,                 4752),
  (@hadad,              4308),
  (@yang,               4044);