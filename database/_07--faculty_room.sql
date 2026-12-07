
-- Connect faculty members to their office rooms.
CREATE TABLE `faculty_room` (
  `faculty_email` VARCHAR(128) NOT NULL,
  `room_id` SMALLINT NOT NULL,

  PRIMARY KEY (`faculty_email`),
  KEY `idx_faculty_room_room_id` (`room_id`),

  CONSTRAINT `fk_faculty_room_faculty`
    FOREIGN KEY (`faculty_email`)
    REFERENCES `faculty` (`email`)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

  CONSTRAINT `fk_faculty_room_room`
    FOREIGN KEY (`room_id`)
    REFERENCES `room` (`id`)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

INSERT INTO `faculty_room` (`faculty_email`, `room_id`)
SELECT assignments.faculty_email, room.id
FROM (
  SELECT @aisheh AS faculty_email, 'UT' AS building, '228' AS number UNION ALL
  SELECT @agboola, 'D', '310A' UNION ALL
  SELECT @ahmar, 'UT', '302A' UNION ALL
  SELECT @assasi, 'ABR', '108' UNION ALL
  SELECT @bambury, 'HJG', 'W205B' UNION ALL
  SELECT @bensaoud, 'UT', '304D' UNION ALL
  SELECT @campana, 'UT', '302H' UNION ALL
  SELECT @canistraro, 'UT', '302F' UNION ALL
  SELECT @crosbie, 'HJG', 'W205A' UNION ALL
  SELECT @danesh, 'HJG', 'W205D' UNION ALL
  SELECT @davis, 'HJG', 'W205E' UNION ALL
  SELECT @cetaaudio, 'UT', '239' UNION ALL
  SELECT @dealmeida, 'UT', '239' UNION ALL
  SELECT @fang, 'UT', '232' UNION ALL
  SELECT @ghosh, 'UT', '230' UNION ALL
  SELECT @hill, 'UT', '233' UNION ALL
  SELECT @jerhil, 'ABR', '110' UNION ALL
  SELECT @horowitz, 'HJG', 'W205C' UNION ALL
  SELECT @jasinski, 'UT', '304C' UNION ALL
  SELECT @jung, 'D', '217' UNION ALL
  SELECT @keshawarz, 'UT', '234' UNION ALL
  SELECT @dongbin, 'UT', '304F' UNION ALL
  SELECT @mingjun, 'UT', '302G' UNION ALL
  SELECT @qisi, 'UT', '222' UNION ALL
  SELECT @mahanta, 'UT', '221' UNION ALL
  SELECT @mellodge, 'UT', '304A' UNION ALL
  SELECT @miar, 'UT', '304B' UNION ALL
  SELECT @milanovic, 'UT', '226' UNION ALL
  SELECT @moon, 'UT', '304G' UNION ALL
  SELECT @moslehpour, 'UT', '302M' UNION ALL
  SELECT @obst, 'UT', '302J' UNION ALL
  SELECT @park, 'UT', '302B' UNION ALL
  SELECT @pines, 'UT', '231' UNION ALL
  SELECT @raphael, 'UT', '304J' UNION ALL
  SELECT @rosiene, 'D', '335' UNION ALL
  SELECT @russell, 'D', '343' UNION ALL
  SELECT @sahay, 'UT', '229' UNION ALL
  SELECT @sawruk, 'HJG', 'W205H' UNION ALL
  SELECT @seddighikhavidak, 'ABR', '106' UNION ALL
  SELECT @shen, 'UT', '223' UNION ALL
  SELECT @shertukde, 'UT', '302E' UNION ALL
  SELECT @shuman, 'UT', '224' UNION ALL
  SELECT @slaboch, 'UT', '302I' UNION ALL
  SELECT @smith, 'UT', '237' UNION ALL
  SELECT @sohn, 'UT', '238' UNION ALL
  SELECT @sussmann, 'UT', '236' UNION ALL
  SELECT @tatoglu, 'UT', '235' UNION ALL
  SELECT @tayeen, 'D', '333' UNION ALL
  SELECT @vanegas, 'D', '310B' UNION ALL
  SELECT @wang, 'UT', '304E' UNION ALL
  SELECT @yang, 'UT', '304I' UNION ALL
  SELECT @yavuzturk, 'UT', '304H' UNION ALL
  SELECT @yu, 'UT', '225' UNION ALL
  SELECT @hadad, 'UT', '302D' UNION ALL
  SELECT @alnajjar, 'UT', '205' UNION ALL
  SELECT @asaki, 'UT', '302C'
) AS assignments
JOIN `room`
  ON room.building = assignments.building
  AND room.number = assignments.number;
