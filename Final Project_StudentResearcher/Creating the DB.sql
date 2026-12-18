CREATE DATABASE universityPortal;
GO --this makes sure the database is created before we use it
USE universityPortal;
GO --this makes sure the database is open before we add tables


---------------- Creating the Student-Side Tables ----------------
CREATE TABLE HomeSchool
(
    HomeSchoolID INT PRIMARY KEY,
    SchoolName VARCHAR(50) NOT NULL,
    City VARCHAR(50),
    Country VARCHAR(50)
);

CREATE TABLE Student
(
    StudentID INT PRIMARY KEY,
    FullName VARCHAR(50) NOT NULL,
    PlaceOfBirth VARCHAR(50),
    DateOfBirth DATE,
    Nationality VARCHAR(50),
    ContactNumber VARCHAR(50),
    HomeSchoolID INT,
    FOREIGN KEY (HomeSchoolID) REFERENCES HomeSchool(HomeSchoolID)
);

CREATE TABLE Course
(
    CourseCode VARCHAR(50) PRIMARY KEY,
    CourseTitle VARCHAR(50) NOT NULL,
    HostUniversity VARCHAR(50),
    DurationMonths INT,
    CourseType VARCHAR(50)
);

CREATE TABLE StudentApplication
(
    StudentID INT NOT NULL,
    CourseCode VARCHAR(50) NOT NULL,
    RecommendationLetterIncluded VARCHAR(3) NOT NULL DEFAULT 'No' CHECK (RecommendationLetterIncluded IN ('Yes', 'No')),
    HostInvitationIncluded VARCHAR(3) NOT NULL DEFAULT 'No' CHECK (HostInvitationIncluded IN ('Yes', 'No')),
    PRIMARY KEY (StudentID, CourseCode),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseCode) REFERENCES Course(CourseCode)
);

CREATE TABLE Qualification
(
    QualificationID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseStudied VARCHAR(50) NOT NULL,
    Grade VARCHAR(50),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
);

CREATE TABLE University
(
    UniversityID VARCHAR(50) PRIMARY KEY,
    UniversityName VARCHAR(50) NOT NULL,
    City VARCHAR(50),
    Country VARCHAR(50)
);

CREATE TABLE RGrant
(
    GrantID VARCHAR(50) PRIMARY KEY,
    GrantName VARCHAR(50) NOT NULL,
    AvailableFund VARCHAR(50),
    DurationMonths INT
);

CREATE TABLE Researcher
(
    ResearcherID VARCHAR(50) PRIMARY KEY,
    ResearcherName VARCHAR(50) NOT NULL,
    PlaceOfBirth VARCHAR(50),
    DateOfBirth DATE,
    HomeUniversityID VARCHAR(50),
    Nationality VARCHAR(50),
    ContactNumber VARCHAR(50),
    FOREIGN KEY (HomeUniversityID) REFERENCES University(UniversityID)
);

CREATE TABLE ResearcherApplication
(
    ResearcherID VARCHAR(50) NOT NULL,
    GrantID VARCHAR(50) NOT NULL,
    RequiredFund VARCHAR(50),
    ProposalIntro VARCHAR(100),
    ProposalBackground VARCHAR(100),
    ProposalRisks VARCHAR(100),
    ProposalMethods VARCHAR(100),
    PRIMARY KEY (ResearcherID, GrantID),
    FOREIGN KEY (ResearcherID) REFERENCES Researcher(ResearcherID),
    FOREIGN KEY (GrantID) REFERENCES RGrant(GrantID)
);

