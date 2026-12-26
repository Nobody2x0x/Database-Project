use interfaculty_competition_registration;

insert into student (email_addr, student_id, department, name)
values ('cta474@sis.hust.edu.vn', '171474', 'Marketing', 'Cao Thanh An'),
       ('dha475@sis.hust.edu.vn', '171475', 'Comp. Sci.', 'Dao Hai An'),
       ('dta476@sis.hust.edu.vn', '171476', 'Marketing', 'Do Tien An'),
       ('dta477@sis.hust.edu.vn', '171477', 'Marketing', 'Dinh Tung Anh'),
       ('tas478@sis.hust.edu.vn', '171478', 'Bio Engineering', 'Nguyen Thi Anh Sao'),
       ('nha479@sis.hust.edu.vn', '171479', 'Mechanical Engineering', 'Nguyen Huy Anh'),
       ('nnn480@sis.hust.edu.vn', '171480', 'Bio Engineering', 'Nguyen Nhu Nghia'),
       ('nva481@sis.hust.edu.vn', '171481', 'Architecture', 'Nguyen Viet Anh'),
       ('lqb482@sis.hust.edu.vn', '171482', 'Mechanical Engineering', 'Le Quang Bao'),
       ('lnb483@sis.hust.edu.vn', '171483', 'Art', 'Ly Nguyen Bao'),
       ('tlc484@sis.hust.edu.vn', '171484', 'Art', 'Nguyen Thi Linh Chi'),
       ('dtc485@sis.hust.edu.vn', '171485', 'Bio Engineering', 'Do Thanh Cong'),
       ('nvc486@sis.hust.edu.vn', '171486', 'Physics', 'Nguyen Viet Cuong'),
       ('khd487@sis.hust.edu.vn', '171487', 'Political Science', 'Kim Hai Dang'),
       ('ndd488@sis.hust.edu.vn', '171488', 'Automation', 'Nguyen Dinh Dao'),
       ('vmd489@sis.hust.edu.vn', '171489', 'Logistic', 'Nguyen Vu Minh Dao'),
       ('ntd490@sis.hust.edu.vn', '171490', 'Finance', 'Nguyen Thanh Dat'),
       ('hmd491@sis.hust.edu.vn', '171491', 'Finance', 'Ha Minh Duc'),
       ('hmd492@sis.hust.edu.vn', '171492', 'Finance', 'Hoang Minh Duc'),
       ('nad493@sis.hust.edu.vn', '171493', 'Political Science', 'Nguyen Anh Duc'),
       ('nmd494@sis.hust.edu.vn', '171494', 'Political Science', 'Nguyen Minh Duc'),
       ('nmd495@sis.hust.edu.vn', '171495', 'Automation', 'Nguyen Minh Duc'),
       ('ncd496@sis.hust.edu.vn', '171496', 'Automation', 'Nguyen Cong Dung'),
       ('ntd497@sis.hust.edu.vn', '171497', 'Logistic', 'Nguyen Tien Dung'),
       ('tmh498@sis.hust.edu.vn', '171498', 'Bio Engineering', 'Tran Minh Hai'),
       ('nth499@sis.hust.edu.vn', '171499', 'Bio Engineering', 'Nguyen Trung Hieu'),
       ('tbh500@sis.hust.edu.vn', '171500', 'Logistic', 'Tran Bao Hieu'),
       ('dgh501@sis.hust.edu.vn', '171501', 'Logistic', 'Vu Do Gia Hieu'),
       ('lmk502@sis.hust.edu.vn', '171502', 'Mechanical Engineering', 'Le Minh Khai'),
       ('nck503@sis.hust.edu.vn', '171503', 'Mechanical Engineering', 'Nguyen Cu Khoi'),
       ('bbm504@sis.hust.edu.vn', '171504', 'Mechanical Engineering', 'Bui Binh Minh');
-- Note: Students 171500 to 171504 intentionally have 0 registrations.

insert into venue (venue_id, seating_cap, venue_name)
values ('V_000001', 10, 'Job Listing'),
       ('V_000002', 40, 'Talk Show'),
       ('V_000003', 30, 'Quiz Station'),
       ('V_000004', 5,  'Snack Shop'),
       ('V_000005', 10, 'Restaurant');

insert into organizer (organizer_id, phone_num, organizer_name)
values ('O_000001', '0901234567', 'HUST Coding Club'),
       ('O_000002', '0912345678', 'School of Economics Student Union'),
       ('O_000003', '0923456789', 'Robotics & Automation Society'),
       ('O_000004', '0934567890', 'Interfaculty Academic Committee');

insert into event (event_id, organizer_id, venue_id, title, start_time, max_register_cap, event_division)
values ('E_000001', 'O_000001', 'V_000004', 'Speed Debugging Sprint',        '2026-11-10 09:00:00', 4,  'novice'),   -- Small capacity (4/4 full)
       ('E_000002', 'O_000001', 'V_000003', 'Algorithmic Coding Cup',        '2026-11-11 14:00:00', 25, 'advanced'),
       ('E_000003', 'O_000002', 'V_000002', 'Startup Pitch Case Challenge',  '2026-11-12 09:30:00', 35, 'open'),
       ('E_000004', 'O_000002', 'V_000001', 'Marketing Strategy Mini-Case',  '2026-11-13 13:30:00', 8,  'novice'),
       ('E_000005', 'O_000003', 'V_000003', 'Automation & Control Quiz',     '2026-11-14 10:00:00', 20, 'open'),
       ('E_000006', 'O_000004', 'V_000005', 'FinTech Quantitative Duel',     '2026-11-15 15:00:00', 10, 'advanced'),
       ('E_000007', 'O_000003', 'V_000002', 'CAD & Mechanical Design Expo',  '2026-11-16 09:00:00', 30, 'open'),     -- 0 registrations
       ('E_000008', 'O_000004', 'V_000001', 'Bio-Innovation Logic Quiz',     '2026-11-17 14:00:00', 10, 'novice');   -- 0 registrations

insert into registration (student_id, event_id, reg_timestamp, reg_status)
values
       -- E_000001: 4 'registered' (reaches max_register_cap = 4) + 1 'cancelled'
       ('171474', 'E_000001', '2026-11-01 08:15:00', 'registered'),
       ('171475', 'E_000001', '2026-11-01 08:20:00', 'registered'),
       ('171476', 'E_000001', '2026-11-01 08:45:00', 'registered'),
       ('171477', 'E_000001', '2026-11-01 09:10:00', 'registered'),
       ('171478', 'E_000001', '2026-11-01 09:30:00', 'cancelled'),

       -- E_000002: 7 'registered' + 1 'cancelled' (cap = 25)
       ('171475', 'E_000002', '2026-11-02 10:00:00', 'registered'),
       ('171479', 'E_000002', '2026-11-02 10:15:00', 'registered'),
       ('171480', 'E_000002', '2026-11-02 10:30:00', 'registered'),
       ('171481', 'E_000002', '2026-11-02 11:00:00', 'registered'),
       ('171482', 'E_000002', '2026-11-02 11:20:00', 'registered'),
       ('171483', 'E_000002', '2026-11-02 12:05:00', 'registered'),
       ('171484', 'E_000002', '2026-11-02 12:40:00', 'registered'),
       ('171485', 'E_000002', '2026-11-02 13:10:00', 'cancelled'),

       -- E_000003: 7 'registered' + 1 'cancelled' (cap = 35)
       ('171474', 'E_000003', '2026-11-03 09:00:00', 'registered'),
       ('171486', 'E_000003', '2026-11-03 09:25:00', 'registered'),
       ('171487', 'E_000003', '2026-11-03 09:50:00', 'registered'),
       ('171488', 'E_000003', '2026-11-03 10:15:00', 'registered'),
       ('171489', 'E_000003', '2026-11-03 10:40:00', 'registered'),
       ('171490', 'E_000003', '2026-11-03 11:05:00', 'registered'),
       ('171491', 'E_000003', '2026-11-03 11:30:00', 'registered'),
       ('171492', 'E_000003', '2026-11-03 11:55:00', 'cancelled'),

       -- E_000004: 5 'registered' + 1 'cancelled' (cap = 8)
       ('171476', 'E_000004', '2026-11-04 14:00:00', 'registered'),
       ('171477', 'E_000004', '2026-11-04 14:15:00', 'registered'),
       ('171493', 'E_000004', '2026-11-04 14:30:00', 'registered'),
       ('171494', 'E_000004', '2026-11-04 14:45:00', 'registered'),
       ('171495', 'E_000004', '2026-11-04 15:00:00', 'registered'),
       ('171496', 'E_000004', '2026-11-04 15:15:00', 'cancelled'),

       -- E_000005: 5 'registered' + 1 'cancelled' (cap = 20)
       ('171488', 'E_000005', '2026-11-05 08:30:00', 'registered'),
       ('171495', 'E_000005', '2026-11-05 08:45:00', 'registered'),
       ('171496', 'E_000005', '2026-11-05 09:00:00', 'registered'),
       ('171497', 'E_000005', '2026-11-05 09:15:00', 'registered'),
       ('171498', 'E_000005', '2026-11-05 09:30:00', 'registered'),
       ('171499', 'E_000005', '2026-11-05 09:45:00', 'cancelled'),

       -- E_000006: 5 'registered' (cap = 10)
       ('171490', 'E_000006', '2026-11-06 16:00:00', 'registered'),
       ('171491', 'E_000006', '2026-11-06 16:10:00', 'registered'),
       ('171492', 'E_000006', '2026-11-06 16:20:00', 'registered'),
       ('171497', 'E_000006', '2026-11-06 16:30:00', 'registered'),
       ('171499', 'E_000006', '2026-11-06 16:40:00', 'registered');