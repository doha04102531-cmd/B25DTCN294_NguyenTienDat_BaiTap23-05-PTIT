CREATE DATABASE class_management;
USE class_management;

-- Bai 1
CREATE TABLE Class (
	class_id VARCHAR(5) PRIMARY KEY,
    class_name VARCHAR(20),
    school_year YEAR
);

CREATE TABLE Students (
	student_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(50),
    dob DATETIME,
    class_id VARCHAR(5),
    FOREIGN KEY (class_id) REFERENCES Class(class_id)
);

-- Bai 2:
CREATE TABLE Students (
	student_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(50)
);

CREATE TABLE Subjects (
	subject_id VARCHAR(5) PRIMARY KEY,
    subject_name VARCHAR(50),
    credits INT CHECK(credits > 0)
);

-- Bai 3
CREATE TABLE Enrollment (
	student_id VARCHAR(5),
    subject_id VARCHAR(5),
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id),
    regis_date DATE DEFAULT (CURRENT_DATE())
);