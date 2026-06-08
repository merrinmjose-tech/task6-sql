create database employee;
use employee;
CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary INT,
    DeptID INT
);
INSERT INTO Department VALUES
(1,'HR'),
(2,'IT'),
(3,'Finance');

INSERT INTO Employee VALUES
(101,'John',50000,1),
(102,'Mary',70000,2),
(103,'David',60000,2),
(104,'Sarah',80000,3),
(105,'Mike',55000,1);
SELECT *
FROM Employee
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM Employee
);
SELECT EmpName
FROM Employee
WHERE DeptID IN
(
    SELECT DeptID
    FROM Department
    WHERE DeptName='IT'
);
SELECT *
FROM Department d
WHERE EXISTS
(
    SELECT *
    FROM Employee e
    WHERE e.DeptID=d.DeptID
);
SELECT
EmpName,
Salary,
(
    SELECT AVG(Salary)
    FROM Employee
) AS AverageSalary
FROM Employee;
SELECT *
FROM
(
    SELECT DeptID, AVG(Salary) AS AvgSalary
    FROM Employee
    GROUP BY DeptID
) AS DeptAverage;
SELECT e1.EmpName, e1.Salary
FROM Employee e1
WHERE Salary >
(
    SELECT AVG(e2.Salary)
    FROM Employee e2
    WHERE e1.DeptID = e2.DeptID
);


