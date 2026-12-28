-- PCOM7E Relational database (3NF) - SQLite
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS Enrolment;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Teacher;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student (
    StudentNumber INTEGER PRIMARY KEY,
    StudentName   TEXT    NOT NULL,
    ExamScore     INTEGER NOT NULL CHECK (ExamScore BETWEEN 0 AND 100),
    Support       TEXT    NOT NULL CHECK (Support IN ('Yes','No')),
    DateOfBirth   TEXT    NOT NULL            -- ISO format YYYY-MM-DD
);

CREATE TABLE Teacher (
    TeacherID   INTEGER PRIMARY KEY,
    TeacherName TEXT NOT NULL UNIQUE          -- candidate (alternate) key
);

CREATE TABLE Course (
    CourseID   INTEGER PRIMARY KEY,
    CourseName TEXT NOT NULL UNIQUE,          -- candidate (alternate) key
    TeacherID  INTEGER NOT NULL,
    FOREIGN KEY (TeacherID) REFERENCES Teacher(TeacherID)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE Enrolment (
    StudentNumber INTEGER NOT NULL,
    CourseID      INTEGER NOT NULL,
    ExamBoard     TEXT    NOT NULL,
    PRIMARY KEY (StudentNumber, CourseID),    -- composite primary key
    FOREIGN KEY (StudentNumber) REFERENCES Student(StudentNumber)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Secondary indexes
CREATE INDEX idx_enrolment_course ON Enrolment(CourseID);
CREATE INDEX idx_course_teacher   ON Course(TeacherID);
CREATE INDEX idx_student_name     ON Student(StudentName);

INSERT INTO Student VALUES
 (1001,'Bob Baker',78,'No','2001-08-25'),
 (1002,'Sally Davies',55,'Yes','1999-10-02'),
 (1003,'Mark Hanmill',90,'No','1995-06-05'),
 (1004,'Anas Ali',70,'No','1980-08-03'),
 (1005,'Cheuk Yin',45,'Yes','2002-05-01');

INSERT INTO Teacher VALUES
 (1,'Mr Jones'),(2,'Ms Parker'),(3,'Mr Peters'),(4,'Mrs Patel'),(5,'Ms Daniels');

INSERT INTO Course VALUES
 (1,'Computer Science',1),(2,'Maths',2),(3,'Physics',3),(4,'Biology',4),(5,'Music',5);

INSERT INTO Enrolment VALUES
 (1001,1,'BCS'),(1001,2,'EdExcel'),(1001,3,'OCR'),
 (1002,2,'AQA'),(1002,4,'WJEC'),(1002,5,'AQA'),
 (1003,1,'BCS'),(1003,2,'EdExcel'),(1003,3,'OCR'),
 (1004,2,'AQA'),(1004,3,'OCR'),(1004,4,'WJEC'),
 (1005,1,'BCS'),(1005,2,'EdExcel'),(1005,5,'AQA');
