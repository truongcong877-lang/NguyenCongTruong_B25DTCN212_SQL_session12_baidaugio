CREATE DATABASE StudentDB;
USE StudentDB;

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

INSERT INTO Course (CourseID, CourseName, Credits) VALUES
('C001', 'Database', 3),
('C002', 'Java Programming', 4),
('C003', 'Web Development', 3),
('C004', 'Data Structures', 4),
('C005', 'Computer Networks', 3);

INSERT INTO Enrollment (StudentID, CourseID, Score) VALUES
('S00001', 'C001', 8.5),
('S00002', 'C002', 7.0),
('S00003', 'C001', 9.0),
('S00002', 'C003', 8.0),
('S00004', 'C002', 6.5),
('S00006', 'C004', 7.8),
('S00008', 'C005', 8.9),
('S00005', 'C003', 9.2);

-- Phần A
-- Câu 1
CREATE VIEW ViewStudentBasic AS
SELECT StudentID,
	   FullName
FROM Student;

SELECT * FROM ViewStudentBasic;

-- Câu 2
CREATE INDEX idxFullName ON Student(FullName);

-- Câu 3

DELIMITER //
CREATE PROCEDURE GetStudentsIT ()
BEGIN
	SELECT s.*, d.DeptName
    FROM Student s
    JOIN Department d ON s.DeptID = d.DeptID
    WHERE d.DeptName = 'Information Technology';
END //

DELIMITER ;

CALL GetStudentsIT ();

-- Phần B
-- Câu 4
-- a)
CREATE VIEW ViewStudentCountByDept AS
SELECT d.DeptName, COUNT(s.DeptID) TotalStudents
FROM Student s
JOIN Department d ON s.DeptID = d.DeptID
GROUP BY s.DeptID, d.DeptName;

-- b)
SELECT DeptName, TotalStudents 
FROM ViewStudentCountByDept
ORDER BY TotalStudents DESC
LIMIT 1;

-- Câu 5
-- a)
DELIMITER //
CREATE PROCEDURE GetTopScoreStudent (IN varCourseID VARCHAR(6))
BEGIN
	SELECT s.* 
    FROM Student s
    JOIN Enrollment e ON s.StudentID = e.StudentID
    JOIN Course c ON e.CourseID = c.CourseID
    WHERE c.CourseName = 'Database'
    ORDER BY e.Score DESC
    LIMIT 1;
END //

DELIMITER ;

-- b)
CALL GetTopScoreStudent ();
