-- CASE STATEMENTS

CREATE DATABASE SQLPractices;
USE SQLPractices;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    Age INT,
    Gender CHAR(1),
    City VARCHAR(30),
    Salary DECIMAL(10,2),
    Score INT,
    Membership CHAR(1),
    LoanAmount DECIMAL(10,2),
    RepaymentStatus INT,
    Email VARCHAR(100),
    Phone VARCHAR(15)
);

INSERT INTO Customers VALUES
(101,'Rahul',25,'M','Delhi',45000,82,'G',150000,1,'rahul@gmail.com','9876543210'),
(102,'Priya',19,'F','Mumbai',32000,67,'S',50000,2,'priya@gmail.com','9876543211'),
(103,'Amit',45,'M','Kolkata',90000,91,'P',350000,1,'amit@gmail.com','9876543212'),
(104,'Neha',NULL,'F','Delhi',28000,55,'S',NULL,3,NULL,'9876543213'),
(105,'John',31,'M',NULL,75000,NULL,'G',250000,2,'john@gmail.com',NULL),
(106,'Sara',52,'F','Chennai',120000,97,'P',600000,1,'sara@gmail.com','9876543215'),
(107,'David',17,'M','Hyderabad',15000,35,'R',10000,3,NULL,''),
(108,'Riya',28,'F','Pune',54000,78,NULL,180000,2,'riya@gmail.com','9876543217'),
(109,'Arjun',38,'M','Delhi',NULL,88,'G',220000,1,'arjun@gmail.com','9876543218'),
(110,'Meera',60,'F','Mumbai',68000,73,'S',NULL,NULL,'meera@gmail.com','9876543219'),
(111,'Karan',22,'M','Delhi',25000,49,'R',40000,2,'karan@gmail.com','9876543220'),
(112,'Anjali',34,'F',NULL,87000,94,'P',420000,1,NULL,'9876543221'),
(113,'Rohit',41,'M','Bangalore',65000,61,'G',210000,3,'rohit@gmail.com','9876543222'),
(114,'Sneha',26,'F','Chennai',39000,NULL,'S',80000,2,'sneha@gmail.com',NULL),
(115,'Vikram',29,'M','Delhi',105000,99,'P',700000,1,'vikram@gmail.com','9876543224');


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(1001,101,'2025-01-10',2500),
(1002,103,'2025-01-15',7000),
(1003,105,'2025-02-01',1500),
(1004,110,'2025-02-15',4500),
(1005,112,'2025-03-10',12000),
(1006,115,'2025-03-25',18000),
(1007,120,'2025-04-01',5000),
(1008,109,'2025-04-15',8500),
(1009,108,'2025-05-02',4000),
(1010,121,'2025-05-20',10000);


-- 1. Display "Adult" if age ≥18 otherwise "Minor".
SELECT CustomerName,
Age,
CASE WHEN AGE > 17 THEN 'Adult' 
ELSE 'Minor' END AgeCategory
FROM Customers;

-- 2. Show whether a customer is "High Income" or "Low Income".

SELECT CustomerName, Salary,
CASE WHEN Salary > 50000 THEN 'High Income'
ELSE 'Low Income' END Salary_Category
FROM customers;


-- 3. Display "Passed" if score ≥40.

SELECT CustomerName, Score,
CASE WHEN Score > 39 THEN 'Passed'
ELSE 'Failed' END CustomerName
FROM customers;

/* 5. Display
Male
Female
Other */

SELECT CustomerName, Age, Gender,
CASE WHEN Gender='M' THEN 'Male'
WHEN Gender='F' THEN 'Female'
ELSE 'Other' END GenderFull FROM customers;


/* If salary is above average display
Above Average
Else
Below Average
(Hint: AVG() OVER()) */

SELECT
    CustomerName,
    Salary,
    ROUND(AVG(Salary) OVER (), 2) AS AverageSalary,
    CASE WHEN SALARY> AVG(Salary) OVER() THEN 'Above Average'
    ELSE 'Below Average' END SalaryCategory 
FROM customers;

/* 7. Display
Excellent Customer
if score >90
Else
Regular Customer */

SELECT CustomerName, coalesce(score,0),
CASE WHEN Score>90 THEN 'Excellent Customer'
ELSE 'Regular Customer' END CustomerCategory
FROM customers;

/* 8. If repayment_status='Paid'
Display
Good Customer
Else
Needs Follow-up */

SELECT CustomerName, Age, Gender,
CASE WHEN RepaymentStatus=1 THEN 'GoodCustomer'
ELSE 'Needs Follow-up' END CustomerRepaymentStatus FROM customers;

/* Part 2 — Categorizing Data
9. Categorize customers into
Child
Teenager
Adult
Senior Citizen
using age. */

SELECT
    CustomerName,
    Age,
    CASE
        WHEN Age IS NULL THEN 'Invalid Age'
        WHEN Age <= 12 THEN 'Child'
        WHEN Age BETWEEN 13 AND 19 THEN 'Teenager'
        WHEN Age BETWEEN 20 AND 59 THEN 'Adult'
        ELSE 'Senior Citizen'
    END AS AgeCategory
FROM customers;

/* 10. Categorize score
Excellent
Good
Average
Poor */

SELECT
    CustomerName,
    Score,
    CASE
        WHEN Score IS NULL THEN 'Invalid Score'
        WHEN Score <= 25 THEN 'Poor'
        WHEN Score BETWEEN 26 AND 60 THEN 'Average'
        WHEN Score BETWEEN 61 AND 80 THEN 'Good'
        ELSE 'Excellent'
    END AS ScoreCategory
FROM customers;

/* 11. Categorize salary into
Bronze
Silver
Gold
Platinum */

SELECT
    CustomerName,
    Salary,
    CASE
        WHEN Salary IS NULL THEN 'Invalid Salary'
        WHEN Salary <= 20000 THEN 'Bronze'
        WHEN Salary BETWEEN 20001 AND 30000 THEN 'Silver'
        WHEN Salary BETWEEN 30001 AND 40000 THEN 'Gold'
        ELSE 'Platinum'
    END AS SalaryGroup
FROM customers;


/* 14. Categorize customers based on membership
Premium
Gold
Silver
Regular */

SELECT * FROM Customers;

SELECT CustomerName, Age, City, Membership, Email, Phone,
CASE WHEN Membership IS NULL THEN 'No membership'
WHEN Membership='G' THEN 'Gold'
WHEN Membership='S' THEN 'Silver'
WHEN Membership='R' THEN 'Regular'
ELSE 'Premimum'
END MembershipStatus
FROM customers;

/* Part 3 — CASE Rules
16. Return
NULL
if salary is negative.
Else display salary.*/

SELECT CustomerName, Salary,
CASE WHEN Salary<0 THEN NULL
ELSE Salary END SalaryDetails
FROM customers;

/* 17. If city is Delhi display "North"
Mumbai- West
Chennai - South
Else Other */

SELECT CustomerName, City,
CASE WHEN City IS NULL THEN 'Invalid City'
WHEN City='Delhi' THEN 'North'
WHEN City= 'Mumbai' THEN 'West'
WHEN City= 'Chennai' THEN 'South'
ELSE 'Other' END AS Region FROM Customers;


/* 18. Display Bonus
Salary >100000 →20%
Salary >70000 →10%
Else →5% */

SELECT CustomerName, Salary,
CASE WHEN Salary IS NULL THEN 'No bonus'
WHEN Salary >100000 THEN '20%'
WHEN Salary >70000 THEN '10%'
ELSE '5%' END AS Bonus
FROM customers;

/* 19. Display
Eligible/Not Eligible for loan. Condition Salary>40000 AND Score>70 */

SELECT CustomerName, Salary, Score,
CASE WHEN Salary>40000 AND Score>70 THEN 'Eligible for loan'
ELSE 'Not Eligible for loan' END Eligiblity
FROM customers;

/* Part 5 — Handling NULLs */
-- 27. Replace NULL salary with 0.
SELECT Salary,
CASE WHEN Salary IS NULL THEN 0
ELSE Salary
END AS UpdatedSalary FROM customers;

-- 28. Replace NULL city with Unknown
SELECT City,
CASE WHEN City IS NULL THEN 'Unknown'
ELSE City END AS CityName FROM customers;

-- 29. Replace NULL score with class average.
SELECT Score,
CASE WHEN Score IS NULL THEN ROUND(avg(score)OVER())
ELSE Score END AS UpdatedScore FROM customers;

-- 30. Replace NULL membership with Regular
SELECT Membership,
CASE WHEN Membership IS NULL THEN 'R'
ELSE Membership END AS UpdatedMembership FROM customers;

-- 31. Display No Email if email is NULL.
SELECT Email,
CASE WHEN Email IS NULL THEN 'No email'
ELSE Email END AS EmailDetails FROM customers;


/* 40. Build a Customer Dashboard
Output
|Customer|Score|Category|Loan Risk|Income Level|Membership|Loan Status|
using multiple CASE statements. */

SELECT CustomerName,
Score,
Membership,
-- Score Category
CASE WHEN SCORE >= 90 THEN 'Excellent'
WHEN SCORE >= 80 THEN 'Good'
WHEN SCORE >=60 THEN 'Average'
ELSE 'Poor' END AS ScoreCategory,

-- Loan Risk Category
    CASE
        WHEN LoanAmount IS NULL THEN 'Unknown'
        WHEN LoanAmount < 50000 THEN 'Low Risk'
        WHEN LoanAmount BETWEEN 50000 AND 200000 THEN 'Medium Risk'
        ELSE 'High Risk'
    END AS LoanRisk,

    -- Income Level
    CASE
        WHEN Salary IS NULL THEN 'Unknown'
        WHEN Salary < 30000 THEN 'Low Income'
        WHEN Salary BETWEEN 30000 AND 70000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS IncomeLevel,

    -- Membership
    CASE Membership
        WHEN 'P' THEN 'Platinum'
        WHEN 'G' THEN 'Gold'
        WHEN 'S' THEN 'Silver'
        WHEN 'R' THEN 'Regular'
        ELSE 'Unknown'
    END AS Membership,

    -- Loan Status
    CASE RepaymentStatus
        WHEN 1 THEN 'Paid'
        WHEN 2 THEN 'Pending'
        WHEN 3 THEN 'Failed'
        ELSE 'Unknown'
    END AS LoanStatus

FROM Customers;


/* Mini Projects */
-- Project 1
-- Customer Segmentation using CASE WHEN Categorize customers into Bronze, Silver, Gold, Platinum.
SELECT
    CustomerID,
    CustomerName,
    Salary,
    CASE
        WHEN Salary IS NULL THEN 'Unknown'
        WHEN Salary < 30000 THEN 'Bronze'
        WHEN Salary BETWEEN 30000 AND 59999 THEN 'Silver'
        WHEN Salary BETWEEN 60000 AND 99999 THEN 'Gold'
        ELSE 'Platinum'
    END AS CustomerSegment
FROM Customers;

-- Project 2
-- Loan Eligibility System-: Build a SQL query that decides whether customers qualify for a loan using salary, score, and age.

SELECT
    CustomerID,
    CustomerName,
    Age,
    Salary,
    Score,
    CASE
        WHEN Age IS NULL
             OR Salary IS NULL
             OR Score IS NULL
        THEN 'Manual Review'

        WHEN Age >=21
         AND Salary >=40000
         AND Score >=70
        THEN 'Approved'

        ELSE 'Rejected'
    END AS LoanEligibility
FROM Customers;

-- Project 3
-- Student Result Management: Generate Grades, Pass/Fail, Percentage Categories, and Remarks using CASE.

CREATE TABLE Students(
StudentID INT,
StudentName VARCHAR(50),
Percentage DECIMAL(5,2)
);

INSERT INTO Students VALUES
(1,'Rahul',91),
(2,'Priya',78),
(3,'Amit',65),
(4,'John',45),
(5,'Sara',32),
(6,'David',NULL);

SELECT
    StudentName,
    Percentage,

    CASE
        WHEN Percentage IS NULL THEN 'No Grade'
        WHEN Percentage>=90 THEN 'A'
        WHEN Percentage>=75 THEN 'B'
        WHEN Percentage>=60 THEN 'C'
        WHEN Percentage>=40 THEN 'D'
        ELSE 'F'
    END AS Grade,

    CASE
        WHEN Percentage>=40 THEN 'Pass'
        WHEN Percentage IS NULL THEN 'Not Available'
        ELSE 'Fail'
    END AS Result,

    CASE
        WHEN Percentage>=90 THEN 'Excellent'
        WHEN Percentage>=75 THEN 'Good'
        WHEN Percentage>=60 THEN 'Average'
        WHEN Percentage>=40 THEN 'Needs Improvement'
        ELSE 'Poor'
    END AS Category,

    CASE
        WHEN Percentage>=90 THEN 'Outstanding Performance'
        WHEN Percentage>=75 THEN 'Very Good'
        WHEN Percentage>=60 THEN 'Good'
        WHEN Percentage>=40 THEN 'Can Improve'
        ELSE 'Needs Extra Coaching'
    END AS Remarks

FROM Students;



-- Project 5 
-- Customer 360° Report
-- Create a single SQL query that returns:
-- |Customer|Income Level|Age Group|Membership|Loan Risk|Repayment Status|Overall Rating|
/* This project combines multiple CASE statements in one query and 
closely resembles real-world business reporting. It's an excellent portfolio piece because it demonstrates 
conditional logic, categorization, value mapping, and NULL handling—all skills that employers expect from SQL data analysts. */
SELECT

    CustomerID,
    CustomerName,

    CASE
        WHEN Salary IS NULL THEN 'Unknown'
        WHEN Salary <30000 THEN 'Low Income'
        WHEN Salary BETWEEN 30000 AND 70000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS IncomeLevel,

    CASE
        WHEN Age IS NULL THEN 'Unknown'
        WHEN Age<=12 THEN 'Child'
        WHEN Age BETWEEN 13 AND 19 THEN 'Teenager'
        WHEN Age BETWEEN 20 AND 59 THEN 'Adult'
        ELSE 'Senior Citizen'
    END AS AgeGroup,

    CASE Membership
        WHEN 'P' THEN 'Platinum'
        WHEN 'G' THEN 'Gold'
        WHEN 'S' THEN 'Silver'
        WHEN 'R' THEN 'Regular'
        ELSE 'Unknown'
    END AS Membership,

    CASE
        WHEN LoanAmount IS NULL THEN 'Unknown'
        WHEN LoanAmount<50000 THEN 'Low Risk'
        WHEN LoanAmount BETWEEN 50000 AND 200000 THEN 'Medium Risk'
        ELSE 'High Risk'
    END AS LoanRisk,

    CASE RepaymentStatus
        WHEN 1 THEN 'Paid'
        WHEN 2 THEN 'Pending'
        WHEN 3 THEN 'Failed'
        ELSE 'Unknown'
    END AS RepaymentStatus,

    CASE
        WHEN Score IS NULL THEN 'No Rating'
        WHEN Score>=90 AND RepaymentStatus=1 THEN '★★★★★'
        WHEN Score>=75 THEN '★★★★'
        WHEN Score>=60 THEN '★★★'
        WHEN Score>=40 THEN '★★'
        ELSE '★'
    END AS OverallRating

FROM Customers;