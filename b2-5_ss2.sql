CREATE DATABASE quan_ly_hoc_tap;
USE quan_ly_hoc_tap;
CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL
);
CREATE TABLE Subject (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT NOT NULL CHECK (credit > 0)
);
CREATE TABLE Enrollment (
    student_id VARCHAR(10) NOT NULL,
    subject_id VARCHAR(10) NOT NULL,
    enroll_date DATE NOT NULL,

    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id)
        REFERENCES Student(student_id),

    FOREIGN KEY (subject_id)
        REFERENCES Subject(subject_id)
);
CREATE TABLE Teacher (
    teacher_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);
ALTER TABLE Subject
ADD teacher_id VARCHAR(10) NOT NULL;
ALTER TABLE Subject
ADD CONSTRAINT fk_subject_teacher
FOREIGN KEY (teacher_id)
REFERENCES Teacher(teacher_id);
CREATE TABLE Score (
    student_id VARCHAR(10) NOT NULL,
    subject_id VARCHAR(10) NOT NULL,
    process_score DECIMAL(4,2) NOT NULL,
    final_score DECIMAL(4,2) NOT NULL,

    PRIMARY KEY (student_id, subject_id),

    CHECK (process_score BETWEEN 0 AND 10),
    CHECK (final_score BETWEEN 0 AND 10),

    FOREIGN KEY (student_id)
        REFERENCES Student(student_id),

    FOREIGN KEY (subject_id)
        REFERENCES Subject(subject_id)
);
