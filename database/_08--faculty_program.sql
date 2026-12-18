ALTER TABLE `program`
  ADD COLUMN `director_email` VARCHAR(128) NULL;

UPDATE `program`
SET `director_email` = CASE `id`
    WHEN 1 THEN @jasinski
    WHEN 2 THEN @slaboch
    WHEN 3 THEN @dealmeida
    WHEN 4 THEN @tatoglu
    WHEN 5 THEN @asaki
    WHEN 6 THEN @shen
    WHEN 7 THEN @moslehpour
    WHEN 8 THEN @horowitz
    WHEN 9 THEN @tayeen
    WHEN 10 THEN @sohn
END
WHERE `id` BETWEEN 1 AND 10;

ALTER TABLE `program`
  MODIFY COLUMN `director_email` VARCHAR(128) NOT NULL,
  ADD CONSTRAINT `fk_program_director`
    FOREIGN KEY (`director_email`) REFERENCES `faculty` (`email`)
    ON UPDATE CASCADE;
