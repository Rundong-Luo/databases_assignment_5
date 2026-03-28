-- problem1
SELECT quantityOnHand
FROM item
WHERE itemDescription = 'bottle of antibiotics';

-- problem2
SELECT volunteerName
FROM volunteer
WHERE volunteerTelephone is not NULL
AND volunteerTelephone NOT LIKE '2%'
AND substr(volunteerName, instr(volunteerName, ' ') + 1) <> 'Jones';

-- problem3
SELECT v.volunteerName
FROM volunteer AS v
JOIN assignment AS a 
ON v.volunteerId = a.volunteerId
JOIN task AS t
ON a.taskCode = t.taskCode
JOIN task_type AS tt
ON t.taskTypeId = tt.taskTypeId
WHERE tt.taskTypeName = 'transporting';

-- problem4
SELECT t.taskDescription
FROM task AS t
LEFT JOIN assignment AS a
ON a.taskCode = t.taskCode
WHERE a.volunteerId is NULL;

-- problem5
SELECT distinct packageTypeName
FROM package_type pt 
JOIN package p
ON p.packageTypeId = pt.packageTypeId
JOIN package_contents pc
ON p.packageId = pc.packageId
JOIN item i 
ON pc.itemId = i.itemId
WHERE i.itemDescription LIKE '%bottle%';

-- Problem6
SELECT i.itemDescription
FROM item i
LEFT JOIN package_contents pc
ON i.itemId = pc.itemId
WHERE pc.packageId is NULL;

-- Problem7
SELECT distinct taskDescription
FROM task t
JOIN assignment a 
ON t.taskCode = a.taskCode
JOIN volunteer v 
ON a.volunteerId = v.volunteerId
WHERE v.volunteerAddress LIKE '%NJ%';


-- Problem8
SELECT volunteerName
FROM volunteer v 
JOIN assignment a 
ON v.volunteerId = a.volunteerId
WHERE a.startDateTime >= '2021-01-01'
and a.startDateTime < '2021-07-01';


-- Problem9
SELECT distinct volunteerName
FROM volunteer v 
JOIN assignment a 
ON v.volunteerId = a.volunteerId
JOIN task t  
ON t.taskCode = a.taskCode
JOIN package p
ON t.taskCode = p.taskCode
JOIN package_contents pc 
ON p.packageId = pc.packageId
JOIN item i 
ON i.itemId = pc.itemId
WHERE i.itemDescription LIKE '%spam%';

-- Problem10
SELECT itemDescription
from item i 
JOIN package_contents pc 
ON i.itemId = pc.itemId
WHERE pc.itemQuantity * i.itemValue = 100;

-- Problem11
SELECT ts.taskStatusName, COUNT(*) AS volunteer_count
FROM volunteer v 
JOIN assignment a 
ON v.volunteerId = a.volunteerId
JOIN task t  
ON t.taskCode = a.taskCode
JOIN task_status ts 
ON t.taskStatusId = ts.taskStatusId
GROUP BY ts.taskStatusName
ORDER BY volunteer_count DESC;

-- Problem12
SELECT t.taskCode, sum(p.packageWeight) AS pweight
from task t 
JOIN package p 
ON t.taskCode = p.taskCode
GROUP BY t.taskCode
ORDER BY pweight DESC
LIMIT 1;

-- Problem13
SELECT COUNT(*)
FROM task t 
JOIN task_type tt 
ON t.taskTypeId = tt.taskTypeId
WHERE tt.taskTypeName <> 'packing';

-- Problem14
SELECT i.itemDescription
from item i 
JOIN package_contents pc 
ON i.itemId = pc.itemId
JOIN package p 
ON p.packageId = pc.packageId
JOIN assignment a 
ON p.taskcode = a.taskcode
GROUP BY i.itemId
having count(a.volunteerId) < 3;

-- Problem15
SELECT p.packageId, sum(i.itemValue*pc.itemQuantity) AS totalvalue
FROM package p 
JOIN package_contents pc 
ON p.packageId = pc.packageId
JOIN item i 
ON i.itemId = pc.itemId
GROUP BY p.packageId
HAVING totalvalue > 100
ORDER BY totalvalue;