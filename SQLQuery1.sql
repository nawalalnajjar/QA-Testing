USE TrainingDB;
GO

-- Test 1
SELECT * FROM Employees;
GO

-- Test 2
SELECT COUNT(*) AS TotalEmployees
FROM Employees;
GO

-- Test 3
SELECT EmployeeID, COUNT(*) AS DuplicateCount
FROM Employees
GROUP BY EmployeeID
HAVING COUNT(*) > 1;
GO

-- Test 4
SELECT *
FROM Employees
WHERE EmployeeName IS NULL;
GO

-- Test 5
SELECT * FROM Departments;
GO

-- Test 6
SELECT COUNT(*) AS TotalDepartments
FROM Departments;
GO

-- Test 7
SELECT DepartmentName, COUNT(*) AS DuplicateCount
FROM Departments
GROUP BY DepartmentName
HAVING COUNT(*) > 1;
GO

-- Test 8
SELECT E.EmployeeName, D.DepartmentName
FROM Employees E
LEFT JOIN Departments D
ON E.DepartmentID = D.DepartmentID;
GO

-- Test 9
SELECT *
FROM Employees
WHERE DepartmentID IS NULL;
GO

-- Test 10
SELECT E.*
FROM Employees E
LEFT JOIN Departments D
ON E.DepartmentID = D.DepartmentID
WHERE E.DepartmentID IS NOT NULL
AND D.DepartmentID IS NULL;
GO

-- Test 11
SELECT E.EmployeeID,
       E.EmployeeName AS Employee,
       ISNULL(M.EmployeeName, 'CEO') AS Manager
FROM Employees E
LEFT JOIN Employees M
ON E.ManagerID = M.EmployeeID;
GO

-- Test 12
SELECT *
FROM Employees
WHERE ManagerID IS NULL;
GO

-- Test 13
SELECT E.*
FROM Employees E
LEFT JOIN Employees M
ON E.ManagerID = M.EmployeeID
WHERE E.ManagerID IS NOT NULL
AND M.EmployeeID IS NULL;
GO
-- بدي أطلع الموظفين اللي عندهم رقم مدير، لكن رقم المدير هذا مش موجود ضمن أرقام الموظفين عندي


-- Test 14
SELECT M.EmployeeName AS Manager,
       COUNT(E.EmployeeID) AS TotalEmployees
FROM Employees M
LEFT JOIN Employees E
ON M.EmployeeID = E.ManagerID
GROUP BY M.EmployeeName;
GO

-- Test 15
SELECT *
FROM Employees
ORDER BY EmployeeName ASC;
GO

-- Test 16
SELECT *
FROM Employees
ORDER BY EmployeeName DESC;
GO

-- Test 17
SELECT DISTINCT DepartmentID
FROM Employees;
GO