-- 1. All events with organizer and venue names and their division, ordered by start time
SELECT e.event_id, o.organizer_name, v.venue_name, e.event_division, e.start_time
FROM event e
JOIN organizer o ON e.organizer_id = o.organizer_id
JOIN venue v ON e.venue_id = v.venue_id
ORDER BY e.start_time;

-- 2. Each student with the number of non-cancelled registrations, including students with zero.
SELECT s.student_id, s.name, COUNT(r.reg_status) AS registration_count
FROM student s
LEFT JOIN registration r
    ON s.student_id = r.student_id
    AND r.reg_status = 'registered'
GROUP BY s.student_id, s.name;

-- 3. Events with zero non-cancelled registrations
SELECT e.event_id, e.title
FROM event e
WHERE NOT EXISTS(
    SELECT 1
    FROM registration r
    WHERE e.event_id = r.event_id
    AND r.reg_status = 'registered'
);

-- 4. Events with more than three non-cancelled registrations (use GROUP BY/HAVING)
SELECT e.event_id, e.title
FROM event e
JOIN registration r ON e.event_id = r.event_id
WHERE r.reg_status = 'registered'
GROUP BY e.event_id, e.title
HAVING COUNT(r.reg_status) > 3;

-- 5. Students registered for at least one event organized by a specified organizer.
SELECT s.student_id, s.name
FROM event e
JOIN registration r ON e.event_id = r.event_id
JOIN organizer o ON e.organizer_id = o.organizer_id
JOIN student s ON s.student_id = r.student_id
WHERE r.reg_status = 'registered'
AND o.organizer_id = 'O_000001'
GROUP BY s.student_id, s.name
HAVING COUNT(r.reg_status) >= 1;

-- 6. Students whose number of non-cancelled registrations exceeds the average count per student (include
-- zero-registration students in the average).
WITH student_count AS(
    SELECT s.student_id, s.name, COUNT(r.reg_status) AS registration_count
    FROM student s 
    LEFT JOIN registration r
        ON s.student_id = r.student_id
        AND r.reg_status = 'registered'
    GROUP BY s.student_id, s.name
)
SELECT student_id, name
FROM student_count
WHERE registration_count > (
    SELECT AVG(registration_count)
    FROM student_count
);

-- 7. For each division represented in the data, list the number of distinct students with at least one
-- non-cancelled entry in that division, including divisions with zero active entrants.
SELECT e.event_division, COUNT(DISTINCT r.student_id) AS student_count
FROM event e
LEFT JOIN registration r
    ON e.event_id = r.event_id
    AND r.reg_status = 'registered'
GROUP BY e.event_division;

-- 8. A transaction demonstrating a cancellation while retaining the registration record; show the resulting state
-- and roll back the demonstration or run it against a disposable copy.
START TRANSACTION;

-- Before cancellation
SELECT *
FROM registration
WHERE student_id = '171474' AND event_id = 'E_000001';

-- Cancel the registration
UPDATE registration
SET reg_status = 'cancelled'
WHERE student_id = '171474' AND event_id = 'E_000001'
AND reg_status = 'registered';

-- After cancellation
SELECT *
FROM registration
WHERE student_id = '171474' AND event_id = 'E_000001';

-- Undo the cancellation
ROLLBACK;

-- Verify the original state
SELECT *
FROM registration
WHERE student_id = '171474' AND event_id = 'E_000001';

