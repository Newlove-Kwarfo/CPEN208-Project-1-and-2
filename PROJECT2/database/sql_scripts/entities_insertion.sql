-- LECTURERS TABLE
INSERT INTO lecturers (staff_id, title_status, other_names, surname, sex, date_of_birth, email, phone_number, citizenship)
VALUES
('UG830142', 'Professor', 'Robert Adjetey', 'Sowah', 'M', '1976-03-06', 'rasowah@ug.edu.gh', '+233271043321', 'Ghanaian'),
('UG194823', 'Professor', 'Godfrey Augustus', 'Mills', 'M', '1965-11-27', 'gmills@ug.edu.gh', '+233278196001', 'Ghanaian'),
('UG502914', 'Dr', 'Gifty Buah', 'Osei', 'F', '1988-06-21', 'gbuah@ug.edu.gh', '+233548908386', 'Ghanaian'),
('UG371058', 'Dr', 'John', 'Assiamah', 'M', '1964-06-27', 'jassiamah@ug.edu.gh', '+233209402654', 'Ghanaian'),
('UG629481', 'Dr', 'Nii Longdon', 'Sowah', 'M', '1974-07-17', 'nlsowah@ug.edu.gh', '+233545116155', 'Ghanaian'),
('UG418305', 'Dr', 'Isaac Adjaye', 'Aboagye', 'M', '1967-07-30', 'iaaboagye@ug.edu.gh', '+233550781618', 'Ghanaian'),
('UG904127', 'Dr', 'Margaret Richardson', 'Ansah', 'F', '1994-09-02', 'marichardson@ug.edu.gh', '+233579593103', 'Ghanaian'),
('UG157392', 'Dr', 'Percy', 'Okae', 'M', '1964-08-25', 'pokae@ug.edu.gh', '+233551316475', 'Ghanaian');
 
-- TA TABLE
INSERT INTO teaching_assistants (nss_id, surname, other_names, sex, date_of_birth, email, phone_number, citizenship)
VALUES
('NSSEEE38570826', 'Mensah', 'Yaw Aboagye', 'M', '2003-09-09', 'yaw.mensah38@ug.edu.gh', '+233557357143', 'Ghanaian'),
('NSSGCC17853724', 'Addo', 'Akosua Boakye', 'F', '2002-09-02', 'akosua.addo91@ug.edu.gh', '+233576631674', 'Ghanaian'),
('NSSGCC19546626', 'Oppong', 'Kwame Asare', 'M', '2003-03-10', 'kwame.oppong19@ug.edu.gh', '+233206073815', 'Ghanaian'),
('NSSCPN55049225', 'Frimpong', 'Abena Osei', 'F', '2003-03-19', 'abena.frimpong33@ug.edu.gh', '+233551265972', 'Ghanaian'),
('NSSCSC84280125', 'Darko', 'Emmanuel Aboagye', 'M', '2002-02-02', 'emmanuel.darko83@ug.edu.gh', '+233558719972', 'Ghanaian'),
('NSSGCC38721224', 'Asante', 'Jessica Boakye', 'F', '2002-12-12', 'jessica.asante58@ug.edu.gh', '+233240885703', 'Ghanaian'),
('NSSENG51424726', 'Osei', 'Samuel Asare', 'M', '2003-03-12', 'samuel.osei24@ug.edu.gh', '+233505314200', 'Ghanaian'),
('NSSCSC97905324', 'Amankwah', 'Akorfa Osei', 'F', '2003-04-28', 'akorfa.amankwah94@ug.edu.gh', '+233548985502', 'Ghanaian');

-- STUDENTS
INSERT INTO students (student_id, surname, other_names, sex, date_of_birth, level, email, phone_number, citizenship) 
VALUES
('24809570', 'Osei Asante', 'Emmanuel Nana Kwame', 'M', '2010-10-01', 100, 'enkoseiasante@st.ug.edu.gh', '+233819600133', 'Ghanaian'),
('24717889', 'Antwi', 'Fiifi', 'M', '2008-02-13', 100, 'fantwi@st.ug.edu.gh', '+233402654235', 'Ghanaian'),
('24865179', 'Adjei', 'Isaac Nathaniel', 'M', '2010-04-23', 100, 'inadjei@st.ug.edu.gh', '+233781618495', 'Ghanaian'),
('24205907', 'Boateng', 'Nana Kwame Samuel', 'M', '2010-11-21', 100, 'nksboateng@st.ug.edu.gh', '+233647525534', 'Ghanaian'),
('24271339', 'Tetteh', 'Kwesi', 'M', '2009-07-09', 100, 'ktetteh@st.ug.edu.gh', '+233764835030', 'Ghanaian'),
('24514850', 'Darko', 'Nii Ayi Michael', 'M', '2009-10-13', 100, 'namdarko@st.ug.edu.gh', '+233724238849', 'Ghanaian'),
('24214975', 'Acheampong Mensah', 'Yaa Rachel', 'F', '2010-05-18', 100, 'yracheampongmensah@st.ug.edu.gh', '+233226916697', 'Ghanaian'),
('24887352', 'Ankrah', 'Kwabena', 'M', '2010-03-17', 100, 'kankrah@st.ug.edu.gh', '+233451462704', 'Ghanaian'),
('24738551', 'Ntim', 'Samuel', 'M', '2009-01-04', 100, 'sntim@st.ug.edu.gh', '+233325288095', 'Ghanaian'),
('24694916', 'Osei Kufuor', 'Grace', 'F', '2008-05-17', 100, 'goseikufuor@st.ug.edu.gh', '+233117182278', 'Ghanaian'),
('22375367', 'Osei-Safo', 'Afia Beaa', 'F', '2008-01-10', 200, 'aboseisafo@st.ug.edu.gh', '+233794026542', 'Ghanaian'),
('22397756', 'Agbemavi', 'Ryan', 'M', '2006-04-22', 200, 'ragbemavi@st.ug.edu.gh', '+233116155940', 'Ghanaian'),
('22369321', 'Agormeda', 'Nathaniel Tetteh', 'M', '2008-08-14', 200, 'ntagormeda@st.ug.edu.gh', '+233161849593', 'Ghanaian'),
('22339520', 'Amprofi', 'Yaa Obeng', 'F', '2006-02-01', 200, 'yoamprofi@st.ug.edu.gh', '+233534192832', 'Ghanaian'),
('22333597', 'Asante', 'Esme Lilian', 'F', '2006-08-24', 200, 'elasante@st.ug.edu.gh', '+233483503056', 'Ghanaian'),
('22268986', 'Asante', 'Gabriel Kwaku', 'M', '2007-11-25', 200, 'gkasante@st.ug.edu.gh', '+233395376724', 'Ghanaian'),
('22381577', 'Botchway', 'Daniel', 'M', '2008-04-07', 200, 'dbotchway@st.ug.edu.gh', '+233884969653', 'Ghanaian'),
('22315830', 'Assibey-Yeboah', 'Brian', 'M', '2006-02-02', 200, 'bassibeyyeboah@st.ug.edu.gh', '+233710122691', 'Ghanaian'),
('22388189', 'Mensah', 'Caleb', 'M', '2006-09-17', 200, 'cmensah@st.ug.edu.gh', '+233978480184', 'Ghanaian'),
('22300896', 'Doe', 'Collins Kweku', 'M', '2008-09-03', 200, 'ckdoe@st.ug.edu.gh', '+233570154303', 'Ghanaian'),
('22382302', 'Ankrah', 'Edward Kakra', 'M', '2009-07-19', 200, 'ekankrah@st.ug.edu.gh', '+233150983930', 'Ghanaian'),
('22370498', 'Nartey', 'Ethan Edric Kweku', 'M', '2006-09-15', 200, 'eeknartey@st.ug.edu.gh', '+233656670106', 'Ghanaian'),
('22382425', 'Sarkodie Yeboah', 'Gilbert Akwasi', 'M', '2005-11-26', 200, 'gasarkodieyeboah@st.ug.edu.gh', '+233333872624', 'Ghanaian'),
('22398562', 'Amankwah', 'Joseph', 'M', '2007-03-11', 200, 'jamankwah@st.ug.edu.gh', '+233773602606', 'Ghanaian'),
('22385323', 'Addo', 'Jude Gyampoh', 'M', '2008-10-25', 200, 'jgaddo@st.ug.edu.gh', '+233009788208', 'Ghanaian'),
('22407837', 'Quartey', 'Kingsley Caldicock', 'M', '2006-10-10', 200, 'kcquartey@st.ug.edu.gh', '+233838425135', 'Ghanaian'),
('22412615', 'Boateng Oware-Tano', 'Kofi', 'M', '2007-12-04', 200, 'kboatengowaretano@st.ug.edu.gh', '+233784980841', 'Ghanaian'),
('22411009', 'Aninkorah Barimah', 'Kwaku', 'M', '2008-07-07', 200, 'kaninkorahbarimah@st.ug.edu.gh', '+233118244935', 'Ghanaian'),
('22310922', 'Baffour', 'Comfort', 'F', '2004-06-01', 300, 'cbaffour@st.ug.edu.gh', '+233465787133', 'Ghanaian'),
('22161733', 'Boateng', 'Kwame', 'M', '2004-09-05', 300, 'kboateng@st.ug.edu.gh', '+233310518347', 'Ghanaian'),
('22551989', 'Darko Ankrah', 'Elorm Naa Dede', 'F', '2004-04-07', 300, 'enddarkoankrah@st.ug.edu.gh', '+233566701065', 'Ghanaian'),
('22585100', 'Antwi', 'Kwaku', 'M', '2004-03-14', 300, 'kantwi@st.ug.edu.gh', '+233317810801', 'Ghanaian'),
('22102260', 'Kufuor Amoah', 'Naa Adjeley', 'F', '2005-04-02', 300, 'nakufuoramoah@st.ug.edu.gh', '+233647468723', 'Ghanaian'),
('22627276', 'Mensah', 'Yaw', 'M', '2006-04-13', 300, 'ymensah@st.ug.edu.gh', '+233820812191', 'Ghanaian'),
('22141672', 'Osei', 'Nii Ayi', 'M', '2006-12-11', 300, 'naosei@st.ug.edu.gh', '+233916998543', 'Ghanaian'),
('22888387', 'Sarpong', 'Kwaku Samuel', 'M', '2006-05-05', 300, 'kssarpong@st.ug.edu.gh', '+233107991183', 'Ghanaian'),
('22559469', 'Yeboah', 'Afia', 'F', '2005-02-04', 300, 'ayeboah@st.ug.edu.gh', '+233849808412', 'Ghanaian'),
('22820892', 'Ofori', 'Nathaniel Nana Yaw', 'M', '2004-06-25', 300, 'nnyofori@st.ug.edu.gh', '+233487401640', 'Ghanaian'),
('21678478', 'Appiah', 'Emmanuel', 'M', '2005-09-05', 400, 'eappiah@st.ug.edu.gh', '+233680112805', 'Ghanaian'),
('21141832', 'Kufuor', 'Grace Priscilla', 'F', '2003-03-26', 400, 'gpkufuor@st.ug.edu.gh', '+233533158692', 'Ghanaian'),
('21448321', 'Appiah', 'Kwame', 'M', '2003-08-12', 400, 'kappiah@st.ug.edu.gh', '+233634216073', 'Ghanaian'),
('21517821', 'Osei Darko', 'Afia', 'F', '2003-02-09', 400, 'aoseidarko@st.ug.edu.gh', '+233541458685', 'Ghanaian'),
('21462479', 'Mensah Antwi', 'Emmanuel', 'M', '2003-12-14', 400, 'emensahantwi@st.ug.edu.gh', '+233569816934', 'Ghanaian'),
('21877991', 'Ankrah', 'Fiifi', 'M', '2005-05-22', 400, 'fankrah@st.ug.edu.gh', '+233356159514', 'Ghanaian'),
('21797229', 'Agyeman', 'Grace Comfort', 'F', '2004-04-14', 400, 'gcagyeman@st.ug.edu.gh', '+233629946804', 'Ghanaian'),
('21596171', 'Ankrah', 'Sedinam', 'F', '2003-04-05', 400, 'sankrah@st.ug.edu.gh', '+233214895134', 'Ghanaian'),
('21577538', 'Sackey', 'Selorm Nathaniel', 'M', '2003-07-08', 400, 'snsackey@st.ug.edu.gh', '+233693676320', 'Ghanaian'),
('21989545', 'Sarpong Osei', 'Elikem', 'M', '2005-12-17', 400, 'esarpongosei@st.ug.edu.gh', '+233172788957', 'Ghanaian');



--COURSES TABLE
INSERT INTO courses (course_code, course_name, credits, level, is_graduation_requirement) 
VALUES
    ('CPEN 101', 'Engineering Progress', 1, 100, TRUE),
    ('CPEN 102', 'Introduction to Software Engineering', 3, 100, TRUE),
    ('CPEN 201', 'C++ Programming', 3, 200, TRUE),
    ('CPEN 202', 'Digital Circuits Design', 3, 200, TRUE),
    ('CPEN 203', 'Digital Computer Fundamentals', 3, 200, TRUE),
    ('CPEN 204', 'Data Structures and Algorithms', 3, 200, TRUE),
    ('CPEN 206', 'Linear Circuits', 3, 200, TRUE),
    ('CPEN 301', 'Object Oriented Data Structures', 3, 300, TRUE),
    ('CPEN 302', 'Computer Architecture', 3, 300, TRUE),
    ('CPEN 303', 'Embedded Systems', 3, 300, TRUE),
    ('CPEN 304', 'Digital Signal Processing', 3, 300, TRUE),
    ('CPEN 305', 'Artificial Intelligence', 3, 300, TRUE),
    ('CPEN 306', 'Operating Systems', 3, 300, TRUE),
    ('CPEN 307', 'System Programming', 3, 300, TRUE),
    ('CPEN 308', 'Software Engineering', 3, 300, TRUE),
    ('CPEN 309', 'Programming Language Fundamentals', 3, 300, FALSE),
    ('CPEN 312', 'Web Engineering', 3, 300, TRUE),
    ('CPEN 314', 'Industrial Internship', 1, 300, TRUE),
    ('CPEN 400', 'Project', 3, 400, TRUE),
    ('CPEN 401', 'Control Systems Analysis and Design', 3, 400, TRUE),
    ('CPEN 402', 'Advanced Computer Architecture', 3, 400, TRUE),
    ('CPEN 403', 'Computer Graphics', 3, 400, FALSE),
    ('CPEN 404', 'Computer Networks and Security', 3, 400, TRUE),
    ('CPEN 405', 'VLSI Design', 3, 400, FALSE),
    ('CPEN 406', 'Neural Networks and Fuzzy Logic', 3, 400, FALSE),
    ('CPEN 407', 'Software Engineering II', 3, 400, FALSE),
    ('CPEN 408', 'Human-Computer Interface', 3, 400, FALSE),
    ('CPEN 409', 'Computer Systems Security', 3, 400, FALSE),
    ('CPEN 411', 'Distributed Systems', 3, 400, FALSE),
    ('CPEN 412', 'Wireless Communication and Systems', 3, 400, FALSE),
    ('CPEN 413', 'Microprocessor Systems', 3, 400, FALSE),
    ('CPEN 414', 'DSP Systems Design', 3, 400, FALSE),
    ('CPEN 422', 'Mobile Computing', 3, 400, TRUE);

-- PAYMENTS TABLE
INSERT INTO payments (
    student_id, 
    payment_reference, 
    amount_paid, 
    payment_type, 
    payment_date
) 
VALUES
('24809570', 'PAY-2026-0001-UG', 1500.00, 'Facility', '2026-01-10 09:15:00+00'),
('24717889', 'PAY-2026-0002-UG', 150.00,  'Departmental Dues', '2026-01-11 10:30:00+00'),
('24865179', 'PAY-2026-0003-UG', 200.00,  'Other', '2026-01-12 14:20:00+00'),
('24205907', 'PAY-2026-0004-UG', 1500.00, 'Facility', '2026-01-15 11:05:00+00'),
('24271339', 'PAY-2026-0005-UG', 150.00,  'Departmental Dues', '2026-01-16 16:45:00+00'),
('22375367', 'PAY-2026-0006-UG', 1800.00, 'Facility', '2026-01-18 08:30:00+00'),
('22397756', 'PAY-2026-0007-UG', 150.00,  'Departmental Dues', '2026-01-20 12:10:00+00'),
('22369321', 'PAY-2026-0008-UG', 350.00,  'Other', '2026-01-22 13:50:00+00'),
('22339520', 'PAY-2026-0009-UG', 1800.00, 'Facility', '2026-01-25 09:00:00+00'),
('22333597', 'PAY-2026-0010-UG', 150.00,  'Departmental Dues', '2026-01-28 15:25:00+00'),
('22310922', 'PAY-2026-0011-UG', 2100.00, 'Facility', '2026-02-01 10:15:00+00'),
('22161733', 'PAY-2026-0012-UG', 150.00,  'Departmental Dues', '2026-02-03 11:40:00+00'),
('22551989', 'PAY-2026-0013-UG', 500.00,  'Other', '2026-02-05 14:05:00+00'),
('22585100', 'PAY-2026-0014-UG', 2100.00, 'Facility', '2026-02-07 08:50:00+00'),
('22102260', 'PAY-2026-0015-UG', 150.00,  'Departmental Dues', '2026-02-10 16:10:00+00'),
('21678478', 'PAY-2026-0016-UG', 2500.00, 'Facility', '2026-02-12 09:30:00+00'),
('21141832', 'PAY-2026-0017-UG', 150.00,  'Departmental Dues', '2026-02-14 13:20:00+00'),
('21448321', 'PAY-2026-0018-UG', 400.00,  'Other', '2026-02-15 15:00:00+00'),
('21517821', 'PAY-2026-0019-UG', 2500.00, 'Facility', '2026-02-18 10:45:00+00'),
('21462479', 'PAY-2026-0020-UG', 150.00,  'Departmental Dues', '2026-02-20 12:00:00+00');