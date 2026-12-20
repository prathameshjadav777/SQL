
USE UniversityCourseManagement;

CREATE TABLE Departments (
  DepartmentID INT PRIMARY KEY,
  DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Students (
  StudentID INT PRIMARY KEY,
  FirstName VARCHAR(50) NOT NULL,
  LastName VARCHAR(50) NOT NULL,
  Email VARCHAR(120) NOT NULL UNIQUE,
  BirthDate DATE,
  EnrollmentDate DATE NOT NULL
);


CREATE TABLE Instructors (
  InstructorID INT PRIMARY KEY,
  FirstName VARCHAR(50) NOT NULL,
  LastName VARCHAR(50) NOT NULL,
  Email VARCHAR(120) NOT NULL UNIQUE,
  DepartmentID INT NOT NULL,
  Salary DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Courses (
  CourseID INT PRIMARY KEY,
  CourseName VARCHAR(100) NOT NULL,
  DepartmentID INT NOT NULL,
  Credits INT NOT NULL,
  FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID),
  CHECK (Credits > 0)
);

CREATE TABLE Enrollments (
  EnrollmentID INT PRIMARY KEY,
  StudentID INT NOT NULL,
  CourseID INT NOT NULL,
  EnrollmentDate DATE NOT NULL,
  FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
  FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
  UNIQUE (StudentID, CourseID)
);


INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Michael', 'Brown', 'michael.brown@email.com', '2001-03-12', '2023-08-01'),
(4, 'Emily', 'Davis', 'emily.davis@email.com', '2002-07-19', '2023-08-01'),
(5, 'Daniel', 'Wilson', 'daniel.wilson@email.com', '2000-11-08', '2024-01-15'),
(6, 'Sophia', 'Taylor', 'sophia.taylor@email.com', '2001-09-22', '2024-08-01'),
(7, 'Oliver', 'Thomas', 'oliver.thomas@email.com', '2002-02-14', '2023-08-01'),
(8, 'Ava', 'Martin', 'ava.martin@email.com', '2001-06-30', '2024-01-15'),
(9, 'Ethan', 'Garcia', 'ethan.garcia@email.com', '2000-12-05', '2023-08-01'),
(10, 'Mia', 'Anderson', 'mia.anderson@email.com', '2002-04-17', '2024-08-01'),
(11, 'Noah', 'Thomas', 'noah.thomas@email.com', '2001-10-09', '2023-08-01'),
(12, 'Isabella', 'Moore', 'isabella.moore@email.com', '2000-08-27', '2024-01-15');

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID, Salary) VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 75000.00),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 68000.00);

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Database Systems', 1, 3),
(104, 'Linear Algebra', 2, 4),
(105, 'Computer Networks', 1, 3),
(106, 'Statistics', 2, 3);

INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 1, 102, '2022-08-01'),
(4, 2, 101, '2021-08-01'),
(5, 3, 101, '2023-08-01'),
(6, 4, 101, '2023-08-01'),
(7, 5, 101, '2024-01-15'),
(8, 6, 101, '2024-08-01'),
(9, 3, 102, '2023-08-01'),
(10, 4, 102, '2023-08-01'),
(11, 5, 102, '2024-01-15'),
(12, 6, 102, '2024-08-01'),
(13, 7, 102, '2023-08-01'),
(14, 8, 102, '2024-01-15'),
(15, 9, 102, '2023-08-01'),
(16, 10, 102, '2024-08-01'),
(17, 11, 102, '2023-08-01'),
(18, 12, 102, '2024-01-15');

SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Instructors;
SELECT * FROM Courses;
SELECT * FROM Enrollments;

INSERT INTO Departments VALUES (99, 'Temporary Department');
SELECT * FROM Departments WHERE DepartmentID = 99;
UPDATE Departments SET DepartmentName = 'Updated Temporary Department' WHERE DepartmentID = 99;
DELETE FROM Departments WHERE DepartmentID = 99;

INSERT INTO Students VALUES (99, 'Test', 'Student', 'test.student99@email.com', '2001-01-01', '2025-01-01');
SELECT * FROM Students WHERE StudentID = 99;
UPDATE Students SET LastName = 'Updated' WHERE StudentID = 99;
DELETE FROM Students WHERE StudentID = 99;

INSERT INTO Instructors VALUES (99, 'Test', 'Instructor', 'test.instructor99@univ.com', 1, 50000.00);
SELECT * FROM Instructors WHERE InstructorID = 99;
UPDATE Instructors SET Salary = 52000.00 WHERE InstructorID = 99;
DELETE FROM Instructors WHERE InstructorID = 99;

INSERT INTO Courses VALUES (199, 'Temporary Course', 1, 2);
SELECT * FROM Courses WHERE CourseID = 199;
UPDATE Courses SET Credits = 3 WHERE CourseID = 199;
DELETE FROM Courses WHERE CourseID = 199;

INSERT INTO Enrollments VALUES (99, 99, 199, '2025-01-01');
SELECT * FROM Enrollments WHERE EnrollmentID = 99;
UPDATE Enrollments SET EnrollmentDate = '2025-02-01' WHERE EnrollmentID = 99;
DELETE FROM Enrollments WHERE EnrollmentID = 99;

SELECT * FROM Students WHERE EnrollmentDate >= '2023-01-01';

SELECT c.CourseID, c.CourseName, c.DepartmentID, c.Credits
FROM Courses c JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

SELECT c.CourseID, c.CourseName, COUNT(DISTINCT e.StudentID) AS StudentCount
FROM Courses c JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(DISTINCT e.StudentID) > 5;

SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

SELECT AVG(Credits) AS AverageCourseCredits FROM Courses;

SELECT MAX(i.Salary) AS MaximumSalary
FROM Instructors i JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

SELECT d.DepartmentID, d.DepartmentName, COUNT(DISTINCT e.StudentID) AS StudentCount
FROM Departments d
LEFT JOIN Courses c ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

SELECT s.StudentID, CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
       c.CourseID, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID
ORDER BY s.StudentID, c.CourseID;

SELECT s.StudentID, CONCAT(s.FirstName, ' ', s.LastName) AS StudentName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID
ORDER BY s.StudentID, c.CourseName;

SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
  SELECT CourseID
  FROM Enrollments
  GROUP BY CourseID
  HAVING COUNT(DISTINCT StudentID) > 10
);

SELECT EnrollmentID, StudentID, CourseID, EnrollmentDate,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Enrollments;

SELECT InstructorID, CONCAT(FirstName, ' ', LastName) AS InstructorName
FROM Instructors;

SELECT EnrollmentID, StudentID, CourseID, EnrollmentDate,
       COUNT(*) OVER (
         ORDER BY EnrollmentDate, EnrollmentID
         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningEnrollmentTotal
FROM Enrollments;

SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
         WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
         ELSE 'Junior'
       END AS StudentLevel
FROM Students
ORDER BY StudentID;
