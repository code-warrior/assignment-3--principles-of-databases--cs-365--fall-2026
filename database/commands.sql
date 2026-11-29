
-- QUESTION 1
-- Get the unique names of all faculty members
-- and their departments, ordered by department.

SELECT DISTINCT
    CONCAT(first_name, ' ', last_name) AS `Name`,
    department AS `Department`
FROM faculty
ORDER BY department, `Name`;


-- QUESTION 2
-- Get Computing Sciences faculty members
-- and their office locations, ordered by name.

SELECT
    CONCAT(f.first_name, ' ', f.last_name) AS `Name`,
    f.department AS `Department`,
    CONCAT(r.building, ' ', r.number) AS `Location`
FROM faculty AS f
JOIN faculty_room AS fr
    ON f.email = fr.faculty_email
JOIN room AS r
    ON fr.room_id = r.id
WHERE f.department = @cs
ORDER BY `Name`;


-- QUESTION 3
-- Get Computing Sciences faculty members,
-- office locations, and phone extensions.

SELECT
    CONCAT(f.first_name, ' ', f.last_name) AS `Name`,
    f.department AS `Department`,
    CONCAT(r.building, ' ', r.number) AS `Location`,
    fp.extension AS `Extension`
FROM faculty AS f
JOIN faculty_room AS fr
    ON f.email = fr.faculty_email
JOIN room AS r
    ON fr.room_id = r.id
JOIN faculty_phone AS fp
    ON f.email = fp.faculty_email
WHERE f.department = @cs
ORDER BY `Name`;


-- QUESTION 4
-- Get faculty members whose offices are on
-- the second floor of the United Technologies building.

SELECT DISTINCT
    CONCAT(f.first_name, ' ', f.last_name) AS `Name`,
    f.department AS `Department`,
    CONCAT(r.building, ' ', r.number) AS `Location`,
    fp.extension AS `Extension`
FROM faculty AS f
JOIN faculty_room AS fr
    ON f.email = fr.faculty_email
JOIN room AS r
    ON fr.room_id = r.id
JOIN faculty_phone AS fp
    ON f.email = fp.faculty_email
WHERE r.building = 'UT'
    AND r.number LIKE '2%'
ORDER BY r.number, `Name`;


-- QUESTION 5
-- Display faculty members who direct special programs
-- and the department of each program.

SELECT DISTINCT
    CONCAT(f.first_name, ' ', f.last_name) AS `Faculty`,
    '' AS `...directs...`,
    CONCAT(p.name, ' (', p.department, ')')
        AS `Program (Department)`
FROM faculty_program AS fpr
JOIN faculty AS f
    ON fpr.faculty_email = f.email
JOIN program AS p
    ON fpr.program_id = p.id
ORDER BY p.id;


-- QUESTION 6
-- Display assistant professors, associate professors,
-- and professors, ordered by rank.

SELECT
    CONCAT(first_name, ' ', last_name) AS `Faculty`,
    rank AS `Rank`
FROM faculty
WHERE rank IN (
    @asst_prof,
    @ass_prof,
    @prof
)
ORDER BY rank, `Faculty`;


-- QUESTION 7
-- Professor Agboola has left the University.
-- Professor Li has moved into his former office.
-- Deactivate Professor Agboola's phone extension.

-- Move Professor Li to D 310A.
UPDATE faculty_room
SET room_id = (
    SELECT id
    FROM room
    WHERE building = 'D'
      AND number = '310A'
)
WHERE faculty_email = @mingjun;

-- Remove Professor Agboola from the faculty table.
-- Related relationship records are removed through
-- ON DELETE CASCADE, if configured in the foreign keys.
DELETE FROM faculty
WHERE email = @agboola;

-- Deactivate Professor Agboola's old extension.
UPDATE phone
SET is_active = FALSE
WHERE extension = 4502;

-- Display the extension status as TRUE or FALSE.
SELECT
    extension,
    IF(is_active, 'TRUE', 'FALSE') AS `is_active`
FROM phone
WHERE extension = 4502;
