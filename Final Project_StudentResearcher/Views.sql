USE universityPortal;
GO --this makes sure the database is open before we add tables

-------Creates a view (table) from 3 tables to show student and qualification and grade and school information-------
CREATE VIEW COURSESTUDENT AS(
    SELECT s.StudentID, s.FullName, q.CourseStudied, q.Grade, h.SchoolName
    FROM Student s
    JOIN Qualification q ON s.StudentID = q.StudentID
    JOIN HomeSchool h ON s.HomeSchoolID = h.HomeSchoolID
);
SELECT * FROM COURSESTUDENT;

-------Showing the aggregate function making use of group by and alias--shows the number of students per qualification subject----
SELECT q.CourseStudied, COUNT(DISTINCT q.StudentID) AS NumberOfStudents
FROM Qualification AS q
GROUP BY q.CourseStudied


------shows few record(s) using Wildcard operators---
SELECT * FROM Student
WHERE FullName LIKE 'X%'; --shows all students whose name starts with X

-------Left Outer Join between 2 tables----students without host invitation----
SELECT s.FullName, sa.CourseCode, sa.HostInvitationIncluded
FROM Student AS s
LEFT JOIN StudentApplication AS sa
    ON s.StudentID = sa.StudentID
WHERE sa.HostInvitationIncluded = 'No'
   
---full Outer Join between 2 tables----
SELECT * FROM Student AS s
FULL OUTER JOIN StudentApplication AS sa
    ON s.StudentID = sa.StudentID
    WHERE sa.HostInvitationIncluded= 'No'


--SELECT * FROM homeSchool;
--SELECT * FROM student;
SELECT * FROM StudentApplication;
--SELECT * FROM course;
--SELECT * FROM University;
--SELECT * FROM RGrant;
--SELECT * FROM Researcher;
--SELECT * FROM ResearcherApplication;
SELECT * from Qualification;


