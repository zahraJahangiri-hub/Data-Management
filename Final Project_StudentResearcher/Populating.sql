USE universityPortal;
GO ---this things makes sure the database is open before we add tables


INSERT INTO HomeSchool
(HomeSchoolID, SchoolName, City, Country)
VALUES
(1, 'Greenfield High', 'Bristol', 'UK'),
(2, 'Riverside School', 'Leeds', 'UK'),
(3, 'Oakwood Academy', 'London', 'UK'),
(4, 'Hillcrest College', 'Cardiff', 'UK'),
(5, 'Meadowview School', 'York', 'UK'),
(6, 'Westbrook High', 'Bath', 'UK'),
(7, 'Lakeside Academy', 'Exeter', 'UK'),
(8, 'Northgate School', 'Derby', 'UK'),
(9, 'Parkside College', 'Reading', 'UK'),
(10, 'Cedar Grove School', 'Newport', 'UK'),
(11, 'Happy School', 'Manchester', 'UK');


INSERT INTO Student
(StudentID, FullName, PlaceOfBirth, DateOfBirth, HomeSchoolID, Nationality, ContactNumber)
VALUES
(5001, 'Peter Morgan', 'Bristol', '2005-04-12', 1, 'British', 'SAMPLE-E-0001'),
(5002, 'Aisha Khan', 'Leeds', '2004-11-03', 2, 'British', 'SAMPLE-E-0002'),
(5003, 'Luca Rossi', 'London', '2005-01-22', 3, 'Italian', 'SAMPLE-E-0003'),
(5004, 'Maya Patel', 'Cardiff', '2004-07-18', 4, 'British', 'SAMPLE-E-0004'),
(5005, 'Noah Williams', 'York', '2005-09-05', 5, 'British', 'SAMPLE-E-0005'),
(5006, 'Eva Chen', 'Bath', '2004-02-25', 6, 'Chinese', 'SAMPLE-E-0006'),
(5007, 'Omar Ali', 'Exeter', '2005-06-14', 7, 'British', 'SAMPLE-E-0007'),
(5008, 'Sofia Garcia', 'Derby', '2004-12-30', 8, 'Spanish', 'SAMPLE-E-0008'),
(5009, 'Jack Taylor', 'Reading', '2005-03-25', 9, 'British', 'SAMPLE-E-0009'),
(5010, 'Amir Jones', 'Newport', '2004-08-21', 10, 'British', 'SAMPLE-E-0010'),
(5011, 'John Smith', 'Manchester', '1988-08-29', 11, 'American', 'SAMPLE-E-0011'),
(5012, 'Taylor Swift', 'Bristol', '1988-08-21', 9, 'American', 'SAMPLE-E-0012');


INSERT INTO Course
(CourseCode, CourseTitle, HostUniversity, DurationMonths, CourseType)
VALUES
('BI0011', 'Bioinformatics', 'U003', 36, 'PhD'),
('DS2221', 'Data Science', 'U002', 12, 'MSc'),
('CS1012', 'Computer Science', 'U001', 36, 'BSc');


INSERT INTO StudentApplication
(StudentID, CourseCode, RecommendationLetterIncluded, HostInvitationIncluded)
VALUES
(5001, 'BI0011', 'Yes', 'No'),
(5002, 'DS2221', 'No', 'Yes'),
(5003, 'BI0011', 'Yes', 'Yes'),
(5004, 'CS1012', 'No', 'No'),
(5005, 'DS2221', 'Yes', 'No'),
(5006, 'BI0011', 'No', 'Yes'),
(5007, 'CS1012', 'Yes', 'Yes'),
(5008, 'DS2221', 'No', 'No'),
(5009, 'BI0011', 'Yes', 'No'),
(5010, 'CS1012', 'No', 'Yes'),
(5011, 'CS1012', 'No', 'No'),
(5012, 'BI0011', 'No', 'Yes');


INSERT INTO Qualification
(QualificationID, StudentID, CourseStudied, Grade)
VALUES
(1, 5001, 'Mathematics',        'A'),
(2, 5002, 'Biology',           'B+'),
(3, 5003, 'Computer Science',  'A-'),
(4, 5004, 'Physics',            'B'),
(5, 5005, 'Chemistry',          'A'),
(6, 5006, 'Statistics',        'B+'),
(7, 5007, 'English Literature','A-'),
(8, 5008, 'Geography',          'B'),
(9, 5009, 'Further Mathematics','A'),
(10, 5010, 'Economics',        'B+'),
(11, 5011, 'Computer Science',  'A'),
(12, 5012, 'Chemistry',         'A');


INSERT INTO University
(UniversityID, UniversityName, City, Country)
VALUES
('U001', 'Cardiff Met University', 'Cardiff', 'UK'),
('U002', 'Swansea University', 'Swansea', 'UK'),
('U003', 'MIT', 'Boston', 'USA'),
('U004', 'Bristol University', 'Bristol', 'UK'),
('U005', 'Porto University', 'Porto', 'Portugal'),
('U006', 'York University', 'York', 'UK'),
('U007', 'Bath University', 'Bath', 'UK'),
('U008', 'Lisbon University', 'Lisbon', 'Portugal'),
('U009', 'Exeter University', 'Exeter', 'UK'),
('U010', 'Newport University', 'Newport', 'UK');


INSERT INTO RGrant
(GrantID, GrantName, AvailableFund, DurationMonths)
VALUES
('G0001', 'Short term', '20K', 6),
('G0002', 'ERC', '200K', 24),
('G0003', 'Welsh Government', '150K', 12);


INSERT INTO Researcher
(ResearcherID, ResearcherName, PlaceOfBirth, DateOfBirth, HomeUniversityID, Nationality, ContactNumber)
VALUES
('R001', 'Dr Alex Reid', 'Cardiff', '1985-02-11', 'U001', 'British', 'SAMPLE-R001'),
('R002', 'Dr Priya Singh', 'Swansea', '1982-07-19', 'U002', 'British', 'SAMPLE-R002'),
('R003', 'Dr Mei Lin', 'Boston', '1988-10-04', 'U003', 'American', 'SAMPLE-R003'),
('R004', 'Dr Sam Evans', 'Bristol', '1980-05-23', 'U004', 'British', 'SAMPLE-R004'),
('R005', 'Dr Ana Costa', 'Porto', '1986-08-16', 'U005', 'Portuguese', 'SAMPLE-R005'),
('R006', 'Dr Tariq Noor', 'York', '1979-09-27', 'U006', 'British', 'SAMPLE-R006'),
('R007', 'Dr Ella Price', 'Bath', '1984-12-01', 'U007', 'British', 'SAMPLE-R007'),
('R008', 'Dr Hugo Silva', 'Lisbon', '1987-06-03', 'U008', 'Portuguese', 'SAMPLE-R008'),
('R009', 'Dr Zoe Brown', 'Exeter', '1985-04-30', 'U009', 'British', 'SAMPLE-R009'),
('R010', 'Dr Jack Evans', 'Newport', '1984-12-01', 'U009', 'British', 'SAMPLE-R010'),
('R011', 'Dr Jack Sparrow', 'Exeter', '1978-03-27', 'U009', 'British', 'SAMPLE-R011'),
('R012', 'Dr Jack Sparrow', 'Exeter', '1979-03-27', 'U010', 'British', 'SAMPLE-R012');


INSERT INTO ResearcherApplication
(ResearcherID, GrantID, RequiredFund, ProposalIntro, ProposalBackground, ProposalRisks, ProposalMethods)
VALUES
('R001', 'G0001', '15K', 'Study access', 'Pilot need', 'Delay', 'Interviews'),
('R002', 'G0002', '200K', 'Climate data', 'Evidence gap', 'Data bias', 'Survey'),
('R003', 'G0003', '120K', 'Health study', 'Local need', 'Recruitment', 'Mixed methods'),
('R004', 'G0003', '30K', 'AI project', 'Prior work', 'Model bias', 'Experiment'),
('R005', 'G0001', '50K', 'Ocean study', 'Risk trend', 'Weather', 'Field study'),
('R006', 'G0001', '70K', 'Education', 'Attainment gap', 'Low response', 'Case study'),
('R007', 'G0002', '90K', 'Energy use', 'Demand growth', 'Cost change', 'Simulation'),
('R008', 'G0002', '110K', 'Bio study', 'Gene evidence', 'Sample size', 'Lab study'),
('R009', 'G0002', '160K', 'Transport', 'Access limitation', 'Timing', 'Observation'),
('R010', 'G0002', '190K', 'Food systems', 'Supply issue', 'Price shift', 'Modelling'),
('R011', 'G0001', '18K', 'Bio study', 'Gene evidence', 'Sample size', 'Lab study'),
('R012', 'G0001', '18K', 'Bio study', 'Gene evidence', 'Sample size', 'Lab study');

