-- Question 1
SELECT DISTINCT CONCAT(first_name, ' ', last_name) AS Name, 
  department AS Department FROM faculty ORDER BY department;

-- Question 2
SELECT DISTINCT CONCAT(f.first_name, ' ', f.last_name) AS Name, 
  f.department AS Department, CONCAT(r.building, ' ', r.number) AS Location 
FROM faculty AS f 
JOIN faculty_room AS fr ON f.email = fr.email 
JOIN room AS r ON fr.room_id = r.id 
WHERE f.department = @cs 
ORDER BY Name;

-- Question 3
SELECT DISTINCT CONCAT(f.first_name, ' ', f.last_name) AS Name, 
  f.department AS Department, CONCAT(r.building, ' ', r.number) AS Location,
  fp.extension AS Extension 
FROM faculty AS f 
JOIN faculty_room AS fr ON f.email = fr.email 
JOIN room AS r ON fr.room_id = r.id 
JOIN faculty_phone AS fp ON f.email = fp.email
WHERE f.department = @cs 
ORDER BY Name;

-- Question 4 _______COMEBACK TO_______
SELECT DISTINCT CONCAT(f.first_name, ' ', f.last_name) AS Name, 
  f.department AS Department, CONCAT(r.building, ' ', r.number) AS Location,
  fp.extension AS Extension 
FROM faculty AS f 
JOIN faculty_room AS fr ON f.email = fr.email 
JOIN room AS r ON fr.room_id = r.id 
JOIN faculty_phone AS fp ON f.email = fp.email
WHERE r.building = 'UT' AND r.number LIKE '2%' 
ORDER BY Department, Location;

-- Question 5
SELECT DISTINCT CONCAT(f.first_name, ' ', f.last_name) AS Faculty, 
  '' AS `...directs...`, CONCAT(p.name, ' (', p.department, ')') AS `Program (Department)`
FROM faculty AS f 
JOIN faculty_program AS fp ON f.email = fp.email 
JOIN program AS p ON fp.program_id = p.id 
ORDER BY `Program (Department)`;

-- Question 6
SELECT DISTINCT CONCAT(first_name, ' ', last_name) AS Faculty, 
  `rank` AS `Rank`
FROM faculty 
WHERE `rank` IN ('Assistant Professor', 'Associate Professor', 'Professor')
ORDER BY `Rank`;

-- Question 7
-- Removing Agboola from the faculty
DELETE FROM faculty
WHERE email = @agboola;
-- Deactivate Agboola's phone extension
UPDATE phone
SET is_active = FALSE
WHERE extension = 4502;
-- Moves Mingjun Li to Agboola's former office
UPDATE faculty_room
SET room_id = 30
WHERE email = @mingjun;
-- Displays updated faculty information
SELECT DISTINCT CONCAT(f.first_name, ' ', f.last_name) AS Name, 
  f.department AS Department, CONCAT(r.building, ' ', r.number) AS Location,
  fp.extension AS Extension 
FROM faculty AS f 
JOIN faculty_room AS fr ON f.email = fr.email 
JOIN room AS r ON fr.room_id = r.id 
JOIN faculty_phone AS fp ON f.email = fp.email
WHERE f.department = @cs 
ORDER BY Name;
-- Displays deactivated phone extension
SELECT extension,
  IF(is_active, 'TRUE', 'FALSE') AS is_active
FROM phone
WHERE extension = 4502;