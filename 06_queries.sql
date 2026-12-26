-- 1. All events with organizer and venue names and their division, ordered by start time
select e.event_id, o.organizer_name, v.venue_name, e.event_division, e.start_time
from event e, organizer o, venue v
where e.organizer_id = o.organizer_id and e.venue_id = v.venue_id
order by e.start_time;

-- 2. Each student with the number of non-cancelled registrations, including students with zero.
SELECT s.student_id, s.name, COUNT(r.reg_status) AS registration_count
FROM student s
LEFT JOIN registration r
    ON s.student_id = r.student_id
    AND r.reg_status = 'registered'
GROUP BY s.student_id, s.name;

-- 3. Events with zero non-cancelled registrations
select e.event_id, e.title
from event e
where not exists(
    select 1
    from registration r
    where e.event_id = r.event_id
    and r.reg_status = 'registered'
);

-- 4. Events with more than three non-cancelled registrations (use GROUP BY/HAVING)
select e.event_id, e.title
from event e, registration r
where e.event_id = r.event_id and r.reg_status = 'registered'
group by e.event_id, e.title
having count(r.reg_status) > 3;

-- 5. Students registered for at least one event organized by a specified organizer.
SELECT s.student_id, s.name
FROM event e, registration r, organizer o, student s
WHERE e.event_id = r.event_id
AND e.organizer_id = o.organizer_id
AND s.student_id = r.student_id
AND r.reg_status = 'registered'
AND o.organizer_name = 'HUST Coding Club'
GROUP BY s.student_id, s.name
HAVING COUNT(r.reg_status) >= 1;

-- 6. Students whose number of non-cancelled registrations exceeds the average count per student (include
-- zero-registration students in the average).
with student_count as(
    select s.student_id, s.name, count(r.reg_status) as registration_count
    from student s 
    left join registration r
        on s.student_id = r.student_id
        and r.reg_status = 'registered'
    group by s.student_id, s.name
)
select student_id, name
from student_count
where registration_count > (
    select avg(registration_count)
    from student_count
);

-- 7. For each division represented in the data, list the number of distinct students with at least one
-- non-cancelled entry in that division, including divisions with zero active entrants.
select e.event_division, count(distinct r.student_id) as student_count
from event e
left join registration r
    on e.event_id = r.event_id
    and r.reg_status = 'registered'
group by e.event_division;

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

