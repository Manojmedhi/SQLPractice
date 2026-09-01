/* Window COUNT() */

CREATE DATABASE WindowFunctionsPractice;

USE WindowFunctionsPractice;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Department VARCHAR(30),
    City VARCHAR(30),
    Salary DECIMAL(10,2),
    JoiningDate DATE
);

INSERT INTO Employees VALUES
(101,'Rahul','IT','Delhi',55000,'2024-01-10'),
(102,'Priya','IT','Delhi',62000,'2024-02-15'),
(103,'Amit','IT','Mumbai',72000,'2024-03-20'),
(104,'Neha','HR','Delhi',48000,'2024-01-18'),
(105,'John','HR','Mumbai',53000,'2024-02-22'),
(106,'Sara','HR','Mumbai',61000,'2024-04-12'),
(107,'David','Finance','Chennai',75000,'2024-01-25'),
(108,'Riya','Finance','Delhi',68000,'2024-03-15'),
(109,'Arjun','Finance','Pune',81000,'2024-05-01'),
(110,'Meera','Sales','Delhi',42000,'2024-02-05'),
(111,'Karan','Sales','Mumbai',47000,'2024-03-08'),
(112,'Anjali','Sales','Chennai',52000,'2024-04-18'),
(113,'Rohit','IT','Delhi',69000,'2024-05-12'),
(114,'Sneha','HR','Pune',57000,'2024-06-01'),
(115,'Vikram','Finance','Delhi',83000,'2024-06-15');

CREATE TABLE Orders(
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(30),
    OrderDate DATE,
    Amount DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(1001,'Rahul','Delhi','2025-01-01',2500),
(1002,'Rahul','Delhi','2025-01-03',3500),
(1003,'Priya','Mumbai','2025-01-05',4200),
(1004,'Amit','Mumbai','2025-01-08',6000),
(1005,'Neha','Delhi','2025-01-10',3800),
(1006,'John','Chennai','2025-01-11',7200),
(1007,'Sara','Chennai','2025-01-15',5500),
(1008,'David','Delhi','2025-01-17',8100),
(1009,'Riya','Pune','2025-01-20',2900),
(1010,'Arjun','Delhi','2025-01-22',6700),
(1011,'Rahul','Delhi','2025-01-25',4500),
(1012,'Priya','Mumbai','2025-01-28',5100),
(1013,'Amit','Mumbai','2025-02-01',7600),
(1014,'Sara','Chennai','2025-02-05',8400),
(1015,'Arjun','Delhi','2025-02-10',9200);

CREATE TABLE Loans(
    LoanID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(30),
    LoanAmount DECIMAL(10,2),
    RepaymentAmount DECIMAL(10,2),
    LoanDate DATE
);

INSERT INTO Loans VALUES
(1,'Rahul','Delhi',150000,5000,'2025-01-05'),
(2,'Priya','Mumbai',80000,3000,'2025-01-10'),
(3,'Amit','Mumbai',250000,7000,'2025-01-12'),
(4,'Neha','Delhi',90000,2500,'2025-01-15'),
(5,'John','Chennai',175000,4000,'2025-01-18'),
(6,'Sara','Chennai',220000,6500,'2025-01-22'),
(7,'David','Delhi',300000,9000,'2025-01-25'),
(8,'Riya','Pune',95000,3500,'2025-01-28'),
(9,'Arjun','Delhi',275000,8500,'2025-02-02'),
(10,'Rahul','Delhi',120000,4500,'2025-02-10'),
(11,'Priya','Mumbai',70000,2500,'2025-02-14'),
(12,'Sara','Chennai',180000,5000,'2025-02-18');


CREATE TABLE Students(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Clas VARCHAR(10),
    Marks INT
);

INSERT INTO Students VALUES
(1,'Rahul','10A',91),
(2,'Priya','10A',84),
(3,'Amit','10A',72),
(4,'Neha','10A',66),
(5,'John','10B',78),
(6,'Sara','10B',95),
(7,'David','10B',69),
(8,'Riya','10B',88),
(9,'Arjun','10C',74),
(10,'Meera','10C',82),
(11,'Karan','10C',58),
(12,'Anjali','10C',99);


-- 1. Display each customer along with the total number of customers.

SELECT
    CustomerName,
    COUNT(*) OVER () AS TotalCustomers
FROM Orders;

-- 2. Display each employee along with the total number of employees in their department.

SELECT
    EmployeeName,
    Department,
    COUNT(*) OVER(PARTITION BY Department) AS DepartmentCount
FROM Employees;

-- 3. Count the number of orders placed by each customer without using GROUP BY.

SELECT CustomerName, COUNT(*) OVER (partition by CustomerName) As OrderCount FROM orders;

-- 4. Count how many customers belong to each city.

SELECT CustomerName,City, COUNT(*) OVER (partition BY City) AS CityCount FROM orders;

-- 5. Display each order along with the total number of orders placed this month.

SELECT OrderID, MONTH(OrderDate), COUNT(*) OVER (partition by MONTH(OrderDate)) AS MonthlyOrders FROM Orders;

-- 7. Count the number of loans issued in each city while keeping every loan record.

SELECT
    LoanID,
    CustomerName,
    city,
    Loanamount,
    COUNT(*) OVER (PARTITION BY city) AS loans_in_city
FROM loans;

-- 8. Display each employee and the number of employees earning more than ₹50,000 in their department.
SELECT * FROM employees;

SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary,
    SUM(CASE
            WHEN Salary > 50000 THEN 1
            ELSE 0
        END) OVER (PARTITION BY Department) AS Employees_Earning_Above_50000
FROM Employees;

                         -- Window SUM() --
-- 9.Display each customer's salary and the total salary of all customers.

SELECT EmployeeID,
    EmployeeName,
    Department,
    Salary,
    SUM(salary) OVER () AS TotalSalary FROM employees;

-- 10. Display each department's employees and the total salary of that department

SELECT EmployeeID,
    EmployeeName,
    Department,
    Salary,
    SUM(salary) OVER (partition by Department) AS Total_Dept_Salary FROM employees;

-- 11. Display each order and the total sales for all orders.

SELECT * FROM Orders;

SELECT OrderID,
CustomerName,
City,
OrderDate,
Amount,
SUM(amount) OVER() AS TotalSales FROM orders;

-- 12. Display each customer's loan amount and the total loan amount issued.

SELECT * FROM loans;

SELECT CustomerName,
LoanAmount,
SUM(LoanAmount) OVER() AS Total_Loan_Issued FROM Loans;

-- 13. Display every employee's salary and cumulative department salary.

SELECT EmployeeID,
    EmployeeName,
    Salary,
    SUM(salary) OVER (partition by Department) AS Total_Dept_Salary FROM employees;

-- 14. Calculate the total monthly sales while displaying every order.

SELECT * FROM orders;

SELECT OrderID, OrderDate, Amount, MONTH(OrderDate) AS Month, SUM(Amount) OVER(partition by MONTH(OrderDate)) AS MonthlySales FROM Orders;

-- 15. Display each repayment and total repayments received from each city.

SELECT * FROM Loans;

SELECT LoanAmount, RepaymentAmount, City, SUM(RepaymentAmount) OVER(partition by City) AS Repayment_City_Wise FROM Loans;

-- Window AVG()
-- 17. Display each employee's salary along with the average salary.

SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary,
    ROUND(AVG(Salary) OVER (), 0) AS AverageSalary
FROM Employees;

-- 18. Display each students marks along with the average marks.

SELECT * FROM students;

SELECT StudentID,
StudentName,
Marks,
ROUND(AVG(Marks) OVER(), 0) AS AvergeMarks FROM students;

-- 19. Display each employee's salary and average salary of their department.

SELECT EmployeeID,
    EmployeeName,
    Department,
    Salary,
    AVG(salary) OVER (partition by Department) AS Avg_Dept_Salary FROM employees;


-- 20. Show whether each employee earns above or below department average.

SELECT EmployeeID,
    EmployeeName,
    Department,
    Salary,
    ROUND(AVG(salary) OVER (partition by Department), 0) AS Avg_Dept_Salary,
    CASE WHEN Salary > AVG(salary) OVER (partition by Department) THEN 'HighSalary'
    WHEN Salary < AVG(Salary) OVER (partition by Department) THEN 'LowSalary'
    ELSE 'NormalSalary'
END AS SalaryCategory FROM employees;


-- 22. Display salary difference from department average.

SELECT EmployeeID,
EmployeeName,
    Department,
    Salary,
    ROUND(AVG(salary) OVER (partition by Department), 0)  AS Avg_Salary,
    Salary- ROUND(AVG(salary) OVER (partition by Department), 0)  AS Salary_Difference
    FROM employees;
    

-- 23. Display loan amount and average loan amount issued in each city.

SELECT * FROM Loans;

SELECT LoanAmount,
City,
ROUND(avg(LoanAmount) OVER (partition BY City),0) AS Average_city_loan FROM Loans;

-- 24. Display order amount and average order amount for each customer.

SELECT * FROM Orders;

SELECT OrderID,
CustomerName,
Amount,
ROUND(avg(Amount) OVER (partition BY CustomerName),0) AS Average_customer_order_amount FROM Orders;

-- Window MIN() and MAX()
-- 25. Display each employee along with the highest salary.

SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary,
    MAX(Salary) OVER () AS Highest_Salary
FROM employees;

-- 26. Display each employee and the minimum salary in their department.

SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary,
    MIN(Salary) OVER (partition BY Department) AS Minimum_Salary
FROM employees;

-- 27. Display each order along with the largest order amount.

SELECT * FROM Orders;

SELECT OrderID,
City,
Amount,
MAX(Amount) OVER() AS Largest_order_amount FROM Orders;

-- 28. Display each student's marks along with highest marks in the class.

SELECT * FROM Students;

SELECT StudentID,
StudentName,
Class,
Marks,
MAX(Marks) OVER (partition by Class) AS Class_Highest_Marks FROM Students;

-- 29. Display each employee's salary and salary difference from highest salary.
SELECT EmployeeID,
EmployeeName,
    Department,
    Salary,
    MAX(Salary) OVER() AS Highest_Salary,
    Salary- MAX(Salary) OVER() AS Salary_Difference
    FROM employees;


-- 30. Display each loan amount and maximum loan issued in each city.

SELECT * FROM Loans;

SELECT LoanID,
City,
LoanAmount,
MAX(LoanAmount) OVER (partition by City) AS Max_loan_amount_citywise FROM Loans;

-- 31. Display each order amount and minimum order amount for each customer.

SELECT * FROM orders;

SELECT CustomerName, Amount, MIN(Amount) OVER (partition by CustomerName) AS Minimum_Amount_Customer FROM orders;

-- Running Total
-- 32. Calculate running total of sales ordered by date.

SELECT * FROM Orders;

SELECT OrderID, OrderDate, Amount, SUM(Amount) OVER (order by OrderDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS SaleByDate FROM Orders;

-- 33. Calculate cumulative loan amount by customer.

SELECT LoanID, CustomerName, LoanAmount, 
SUM(LoanAmount) OVER 
(Partition BY CustomerName Order BY LoanDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) 
AS CumulativeLoanAmount FROM Loans;

-- 34. Calculate cumulative salary while ordering employees by salary.

SELECT * FROM Employees;

SELECT EmployeeID, EmployeeName, Salary, SUM(Salary) OVER 
(Order BY Salary ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) 
AS CumulativeSalary FROM Employees;

-- 35. Calculate cumulative monthly revenue.

SELECT * FROM Orders;

SELECT OrderDate, Month(OrderDate), Amount, SUM(Amount) OVER
(partition by Month(OrderDate) ORDER BY OrderDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS MonthlyRevenue FROM Orders;

-- 36. Display cumulative repayment amount for each customer ordered by repayment date.

SELECT * FROM Loans;

SELECT LoanID, CustomerName, LoanAmount, RepaymentAmount,
SUM(RepaymentAmount) OVER 
(Partition BY CustomerName Order BY LoanDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) 
AS CumulativeRepaymentAmount FROM Loans;

-- Moving Average
-- 37. Calculate a 3-day moving average of sales.

SELECT * FROM Orders;

SELECT
    OrderID,
    OrderDate,
    Amount,
    ROUND(
        AVG(Amount) OVER (
            ORDER BY OrderDate
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS MovingAverage
FROM Orders;

-- 38. Calculate a 5-order moving average of order amount.
SELECT
    OrderID,
    OrderDate,
    Amount,
    ROUND(
        AVG(Amount) OVER (
            ORDER BY OrderDate
            ROWS BETWEEN 4 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS MovingAverage
FROM Orders;


-- Mini Project 1 — Sales Dashboard

-- Build a report showing:

-- | Date | Sales | Running Total | Average Sales | Highest Sale | Lowest Sale |

-- Concepts Used: SUM() OVER(), AVG() OVER(), MIN() OVER(), MAX() OVER()


SELECT OrderDate AS Date,
Amount As Sales,
SUM(Amount) OVER (Order BY OrderDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS Running_Total,
ROUND(AVG(Amount) OVER (), 2) AS Average_Sales,
MAX(Amount) OVER () AS Highest_Sale,
MIN(Amount) OVER () AS Lowest_Sale
FROM Orders;



-- Mini Project 2 — Customer Salary Dashboard

-- Output:

-- | Customer | Salary | Department Avg | Company Avg | Highest Salary | Lowest Salary |

-- Concepts Used: AVG() OVER(), MAX() OVER(), MIN() OVER()

SELECT * FROM Employees;

SELECT EmployeeID, EmployeeName, Salary, Department, 
ROUND(AVG(Salary) OVER (Partition BY Department),2) AS Department_Avg, 
ROUND(AVG(Salary) OVER (),2) AS Company_Avg, 
MAX(Salary) OVER () AS Highest_Salary, 
MIN(Salary) OVER() AS Lowest_Salary
FROM Employees;

-- Mini Project 3 — Banking Dashboard
-- Output:
-- | Customer | Loan | Total Loans | Avg Loan | Running Total | Highest Loan |
-- Concepts Used: SUM() OVER(),AVG() OVER(),MAX() OVER()

SELECT * FROM Loans;

SELECT CustomerName AS Customer,
LoanID, LoanAmount, RepaymentAmount, LoanDate,
COUNT(*) OVER() AS Total_Loans,
ROUND(AVG(LoanAmount) OVER (), 2) AS Average_Loan,
SUM(LoanAmount) OVER (Order BY LoanDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS Running_Total,
MAX(LoanAmount) OVER () AS Highest_Loan FROM Loans;


