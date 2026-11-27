CREATE TABLE Person (
    PersonID        INT             NOT NULL,
    FirstName       VARCHAR(50)     NOT NULL,
    MiddleName      VARCHAR(50),
    LastName        VARCHAR(50)     NOT NULL,
    BirthDate       DATE            NOT NULL,
    Gender          VARCHAR(10)     NOT NULL,
    Address         VARCHAR(200),
    Email           VARCHAR(100),
    CONSTRAINT PK_Person        PRIMARY KEY (PersonID),
    CONSTRAINT UQ_Person_Email  UNIQUE (Email)
);
CREATE TABLE Category (
    CategoryID      INT             NOT NULL,
    CategoryName    VARCHAR(100)    NOT NULL,
    Description     VARCHAR(255),
    CONSTRAINT PK_Category      PRIMARY KEY (CategoryID),
    CONSTRAINT UQ_Category_Name UNIQUE (CategoryName)
);


CREATE TABLE Student (
    StudentID           INT         NOT NULL,
    PersonID            INT         NOT NULL,
    RegistrationDate    DATE        NOT NULL,
    CONSTRAINT PK_Student           PRIMARY KEY (StudentID),
    CONSTRAINT UQ_Student_Person    UNIQUE (PersonID),
    CONSTRAINT FK_Student_Person    FOREIGN KEY (PersonID) REFERENCES Person(PersonID)
);

CREATE TABLE StudentPhone (
    StudentID   INT         NOT NULL,
    Phone       VARCHAR(20) NOT NULL,
    CONSTRAINT PK_StudentPhone      PRIMARY KEY (StudentID, Phone),
    CONSTRAINT FK_StudentPhone_Stu  FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
);
CREATE TABLE Instructor (
    InstructorID    INT             NOT NULL,
    PersonID        INT             NOT NULL,
    Specialization  VARCHAR(100)    NOT NULL,
    HireDate        DATE            NOT NULL,
    CONSTRAINT PK_Instructor            PRIMARY KEY (InstructorID),
    CONSTRAINT UQ_Instructor_Person     UNIQUE (PersonID),
    CONSTRAINT FK_Instructor_Person     FOREIGN KEY (PersonID) REFERENCES Person(PersonID)
);

CREATE TABLE Course (
    CourseID        INT             NOT NULL,
    CourseTitle     VARCHAR(150)    NOT NULL,
    Duration        INT             NOT NULL,
    Price           DECIMAL(10,2)   NOT NULL,
    InstructorID    INT             NOT NULL,
    CategoryID      INT             NOT NULL,
    CONSTRAINT PK_Course                PRIMARY KEY (CourseID),
    CONSTRAINT FK_Course_Instructor     FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID),
    CONSTRAINT FK_Course_Category       FOREIGN KEY (CategoryID)   REFERENCES Category(CategoryID)
);

CREATE TABLE Enrollment (
    StudentID       INT             NOT NULL,
    CourseID        INT             NOT NULL,
    EnrollmentID    INT             NOT NULL,
    EnrollmentDate  DATE            NOT NULL,
    FinalGrade      DECIMAL(5,2),
    Status          VARCHAR(20)     NOT NULL,
    CONSTRAINT PK_Enrollment            PRIMARY KEY (StudentID, CourseID),
    CONSTRAINT FK_Enrollment_Student    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    CONSTRAINT FK_Enrollment_Course     FOREIGN KEY (CourseID)  REFERENCES Course(CourseID)
);





INSERT INTO Person VALUES (1, 'Ahmed', 'Mohammed', 'Ali', TO_DATE('1998-05-12', 'YYYY-MM-DD'), 'Male', 'Sanaa', 'ahmed@mail.com');
INSERT INTO Person VALUES (2, 'Sara', 'Hassan', 'Omar', TO_DATE('1995-08-20', 'YYYY-MM-DD'), 'Female', 'Aden', 'sara@mail.com');
INSERT INTO Person VALUES (3, 'Khalid', 'Salem', 'Nasser', TO_DATE('1985-03-15', 'YYYY-MM-DD'), 'Male', 'Sanaa', 'khaled@inst.com');
INSERT INTO Person VALUES (4, 'Noor', 'Ali', 'Saleh', TO_DATE('2000-11-01', 'YYYY-MM-DD'), 'Female', 'Taiz', 'noor@mail.com');
INSERT INTO Person VALUES (5, 'Omar', 'Yahya', 'Faris', TO_DATE('1990-07-25', 'YYYY-MM-DD'), 'Male', 'Ibb', 'omar@mail.com');
INSERT INTO Person VALUES (6, 'Layla', 'Ahmed', 'Saeed', TO_DATE('1988-02-10', 'YYYY-MM-DD'), 'Female', 'Sanaa', 'layla@inst.com');
INSERT INTO Person VALUES (7, 'Hana', 'Mohammed', 'Saleh', TO_DATE('1992-09-15', 'YYYY-MM-DD'), 'Female', 'Sanaa', 'hana@inst.com');
INSERT INTO Category VALUES (1, 'Programming', 'Programming languages');
INSERT INTO Category VALUES (2, 'Database', 'Database management');
INSERT INTO Category VALUES (3, 'Networking', 'Computer networks');
INSERT INTO Category VALUES (4, 'AI', 'Artificial Intelligence');
INSERT INTO Category VALUES (5, 'Design', 'Web and graphic design');
INSERT INTO Student VALUES (101, 1, TO_DATE('2023-01-15', 'YYYY-MM-DD'));
INSERT INTO Student VALUES (102, 2, TO_DATE('2023-02-20', 'YYYY-MM-DD'));
INSERT INTO Student VALUES (103, 4, TO_DATE('2023-03-10', 'YYYY-MM-DD'));
INSERT INTO Student VALUES (104, 5, TO_DATE('2023-04-05', 'YYYY-MM-DD'));
INSERT INTO Student VALUES (105, 6, TO_DATE('2023-05-01', 'YYYY-MM-DD'));
INSERT INTO StudentPhone VALUES (101, '777111222');
INSERT INTO StudentPhone VALUES (101, '733444555');
INSERT INTO StudentPhone VALUES (102, '777222333');
INSERT INTO StudentPhone VALUES (103, '777333444');
INSERT INTO StudentPhone VALUES (104, '777444555');
INSERT INTO StudentPhone VALUES (105, '777555666');
INSERT INTO Instructor VALUES (201, 3, 'Programming', TO_DATE('2020-09-01', 'YYYY-MM-DD'));
INSERT INTO Instructor VALUES (202, 6, 'Database', TO_DATE('2019-03-15', 'YYYY-MM-DD'));
INSERT INTO Instructor VALUES (203, 7, 'Networking', TO_DATE('2021-01-10', 'YYYY-MM-DD'));
INSERT INTO Course VALUES (301, 'Java Basics', 30, 150.00, 201, 1);
INSERT INTO Course VALUES (302, 'SQL Mastery', 25, 120.00, 202, 2);
INSERT INTO Course VALUES (303, 'CCNA Fundamentals', 40, 200.00, 203, 3);
INSERT INTO Course VALUES (304, 'Machine Learning Intro', 35, 250.00, 201, 4);
INSERT INTO Course VALUES (305, 'HTML & CSS', 20, 80.00, 202, 5);
INSERT INTO Course VALUES (306, 'Advanced Python', 30, 180.00, 201, 1);
INSERT INTO Enrollment VALUES (101, 301, 1, TO_DATE('2023-06-01', 'YYYY-MM-DD'), 88.50, 'Completed');
INSERT INTO Enrollment VALUES (101, 302, 2, TO_DATE('2023-06-05', 'YYYY-MM-DD'), 92.00, 'Completed');
INSERT INTO Enrollment VALUES (102, 301, 3, TO_DATE('2023-06-10', 'YYYY-MM-DD'), 75.00, 'Completed');
INSERT INTO Enrollment VALUES (103, 304, 4, TO_DATE('2023-07-01', 'YYYY-MM-DD'), NULL, 'In Progress');
INSERT INTO Enrollment VALUES (104, 305, 5, TO_DATE('2023-07-15', 'YYYY-MM-DD'), 85.00, 'Completed');
INSERT INTO Enrollment VALUES (105, 302, 6, TO_DATE('2023-08-01', 'YYYY-MM-DD'), NULL, 'In Progress');

CREATE VIEW SC AS
SELECT 
    s.StudentID,
    p.FirstName || ' ' || p.LastName AS StudentName,
    c.CourseTitle,
    e.EnrollmentDate,
    e.FinalGrade,
    e.Status
FROM Enrollment e
JOIN Student s ON e.StudentID = s.StudentID
JOIN Person p ON s.PersonID = p.PersonID
JOIN Course c ON e.CourseID = c.CourseID;
