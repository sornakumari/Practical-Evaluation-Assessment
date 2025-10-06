CREATE DATABASE Empmanagement;
USE Empmanagement;
-- Departments Table
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

-- Employees Table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DepartmentID INT,
    HireDate DATE,
    PerformanceScore INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Salaries Table
CREATE TABLE Salaries (
    EmployeeID INT PRIMARY KEY,
    Salary DECIMAL(10,2),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

-- Attendance Table
CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY,
    EmployeeID INT,
    AttendanceDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

-- Insert Values
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'IT');

INSERT INTO Employees (EmployeeID, FirstName, LastName, DepartmentID, HireDate, PerformanceScore) VALUES
(101, 'Alice', 'Smith', 1, '2025-05-01', 85),
(102, 'Bob', 'Johnson', 2, '2024-11-15', 90),
(103, 'Charlie', 'Brown', 3, '2025-03-20', 70),
(104, 'Diana', 'Evans', 1, '2025-01-10', 95),
(105, 'Ethan', 'Harris', 2, '2024-08-05', 60),
(106, 'Fiona', 'Clark', 3, '2025-07-02', 80);

INSERT INTO Salaries (EmployeeID, Salary) VALUES
(101, 60000),
(102, 75000),
(103, 50000),
(104, 80000),
(105, 65000),
(106, 70000);

INSERT INTO Attendance (AttendanceID, EmployeeID, AttendanceDate, Status) VALUES
(1, 101, '2025-09-01', 'Present'),
(2, 102, '2025-09-01', 'Present'),
(3, 103, '2025-09-01', 'Absent'),
(4, 104, '2025-09-01', 'Present'),
(5, 105, '2025-09-01', 'Present'),
(6, 106, '2025-09-01', 'Present'),
(7, 101, '2025-09-02', 'Present'),
(8, 102, '2025-09-02', 'Absent'),
(9, 103, '2025-09-02', 'Present'),
(10, 104, '2025-09-02', 'Present');


-- Employees earning above average salary
SELECT e.EmployeeID, e.FirstName, e.LastName, s.Salary
FROM Employees e
JOIN Salaries s ON e.EmployeeID = s.EmployeeID
WHERE s.Salary > (SELECT AVG(Salary) FROM Salaries);

-- Highest-paid employee in each department
SELECT DepartmentName, EmployeeID, FirstName, LastName, Salary
FROM (
    SELECT d.DepartmentName,
           e.EmployeeID,
           e.FirstName,
           e.LastName,
           s.Salary,
           RANK() OVER(PARTITION BY e.DepartmentID ORDER BY s.Salary DESC) AS SalaryRank
    FROM Employees e
    JOIN Salaries s ON e.EmployeeID = s.EmployeeID
    JOIN Departments d ON e.DepartmentID = d.DepartmentID
) AS ranked
WHERE SalaryRank = 1;

-- Rank employees by performance using window functions
SELECT EmployeeID, FirstName, LastName, PerformanceScore,
       RANK() OVER(ORDER BY PerformanceScore DESC) AS RankByPerformance,
       DENSE_RANK() OVER(ORDER BY PerformanceScore DESC) AS DenseRankByPerformance
FROM Employees;

--Employees who joined in the last 6 months
DELIMITER $$

CREATE PROCEDURE RecentJoinees()
BEGIN
    SELECT EmployeeID, FirstName, LastName, HireDate
    FROM Employees
    WHERE HireDate >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);
END $$

DELIMITER ;

-- To execute:
CALL RecentJoinees();

SHOW PROCEDURE STATUS WHERE Db = 'Empmanagement';


