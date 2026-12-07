CREATE TABLE IF NOT EXISTS faculty_room (
  faculty_email VARCHAR(128) NOT NULL,
  room_id       SMALLINT     NOT NULL,

  PRIMARY KEY (faculty_email),

  FOREIGN KEY (faculty_email) REFERENCES faculty (email)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

  FOREIGN KEY (room_id) REFERENCES room (id)
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

-- Faculty Member Offices
INSERT INTO faculty_room (faculty_email, room_id)
VALUES
  (@aisheh,           99),
  (@ahmar,           113),
  (@alnajjar,         84),
  (@asaki,           115),
  (@assasi,            3),
  (@bambury,          67),
  (@bensaoud,        127),
  (@campana,         120),
  (@canistraro,      118),
  (@crosbie,          66),
  (@danesh,           69),
  (@davis,            70),
  (@dealmeida,       110),
  (@fang,            103),
  (@ghosh,           101),
  (@hill,            104),
  (@jerhil,            4),
  (@horowitz,         68),
  (@jasinski,        126),
  (@jung,             25),
  (@keshawarz,       105),
  (@dongbin,         129),
  (@mingjun,         119),
  (@qisi,             94),
  (@mahanta,          93),
  (@mellodge,        124),
  (@miar,            125),
  (@milanovic,        98),
  (@moon,            130),
  (@moslehpour,      123),
  (@obst,            122),
  (@park,            114),
  (@pines,           102),
  (@raphael,         131),
  (@rosiene,          42),
  (@russell,          45),
  (@sahay,           100),
  (@sawruk,           72),
  (@seddighikhavidak, 92),
  (@shen,             95),
  (@shertukde,       117),
  (@shuman,           96),
  (@slaboch,         121),
  (@smith,           108),
  (@sohn,            109),
  (@sussmann,        107),
  (@tatoglu,         112),
  (@tayeen,           41),
  (@vanegas,          31),
  (@wang,            128),
  (@yyang,           133),
  (@yavuzturk,       132),
  (@yu,               97),
  (@hadad,           116),
  (@agboola,          30),
  (@yang,            111);