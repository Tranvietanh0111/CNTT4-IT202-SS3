CREATE DATABASE qldt_bai6;
USE qldt_bai6;

DROP TABLE IF EXISTS Score;
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Subject;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birthday DATE
);

CREATE TABLE Subject (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL
);

CREATE TABLE Enrollment (
    enroll_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(10),
    subject_id VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

CREATE TABLE Score (
    score_id INT AUTO_INCREMENT PRIMARY KEY,
    enroll_id INT,
    score_value DECIMAL(4,2),
    FOREIGN KEY (enroll_id) REFERENCES Enrollment(enroll_id)
);


INSERT INTO Student (student_id, full_name, birthday)
VALUES ('SV01', 'Nguyen Van A', '2005-10-15');

INSERT INTO Subject (subject_id, subject_name)
VALUES 
('SQL01', 'Co so du lieu SQL'),
('JAVA01', 'Lap trinh Java co ban');

INSERT INTO Enrollment (student_id, subject_id)
VALUES ('SV01', 'SQL01');

INSERT INTO Score (enroll_id, score_value)
VALUES (1, 5.0);

UPDATE Score
SET score_value = 8.5
WHERE enroll_id = 1;


INSERT INTO Student (student_id, full_name, birthday)
VALUES ('SV02', 'Tran Thi B', '2006-09-22');

INSERT INTO Enrollment (student_id, subject_id)
VALUES 
('SV02', 'SQL01'),
('SV02', 'JAVA01');

INSERT INTO Score (enroll_id, score_value)
VALUES 
(2, 6.5),
(3, 7.0);

UPDATE Score
SET score_value = 8.0
WHERE enroll_id = 2;

INSERT INTO Enrollment (student_id, subject_id)
VALUES ('SV02', 'SQL01');

DELETE FROM Score WHERE enroll_id = 4;
DELETE FROM Enrollment WHERE enroll_id = 4;


SELECT 
    s.student_id,
    s.full_name,
    sj.subject_name,
    sc.score_value
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Subject sj ON e.subject_id = sj.subject_id
LEFT JOIN Score sc ON e.enroll_id = sc.enroll_id
ORDER BY s.student_id;
