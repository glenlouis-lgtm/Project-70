CREATE TABLE Employees (
    EmployeeID INT,
    EmployeeName VARCHAR(30),
    Department VARCHAR(20),
    Salary INT
);

INSERT INTO Employees VALUES
(1, 'John', 'IT', 50000),
(2, 'Mary', 'HR', 45000),
(3, 'David', 'IT', 60000),
(4, 'Sarah', 'Finance', 55000),
(5, 'James', 'HR', 50000);

SELECT Department,
       COUNT(*) AS Total_Employees,
       AVG(Salary) AS Average_Salary
FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 47000
ORDER BY Average_Salary DESC;