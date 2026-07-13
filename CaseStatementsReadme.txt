# SQL CASE Statements Practice

## 📖 Overview

This project contains hands-on SQL practice exercises focused on the **CASE WHEN** statement in MySQL. It includes beginner-friendly examples, business scenarios, and mini projects designed to strengthen conditional logic skills commonly used in Data Analyst roles.

The exercises use sample banking and customer datasets to demonstrate how CASE statements can transform raw data into meaningful business insights.

---

## 🎯 Objectives

After completing these exercises, you will be able to:

- Use `CASE WHEN` for conditional logic.
- Categorize data into meaningful business groups.
- Handle `NULL` values effectively.
- Combine `CASE` with aggregate and window functions.
- Build dashboard-ready reports.
- Solve real-world SQL interview questions.

---

## 🛠 Database

- MySQL

---

## 📊 Dataset

### Customers Table

Contains customer information such as:

- Customer ID
- Customer Name
- Age
- Gender
- City
- Salary
- Credit Score
- Membership
- Loan Amount
- Repayment Status
- Email
- Phone Number

### Orders Table

Contains customer order information:

- Order ID
- Customer ID
- Order Date
- Order Amount

### Students Table

Used for the Student Result Management project.

---

## 📚 Topics Covered

### Basic CASE Statements

- Adult vs Minor
- High Income vs Low Income
- Pass vs Fail
- Gender Mapping
- Excellent Customer
- Repayment Status

---

### Data Categorization

- Age Groups
- Score Categories
- Salary Categories
- Membership Categories
- Region Classification
- Bonus Calculation
- Loan Eligibility

---

### NULL Handling

- Replace NULL Salary
- Replace NULL City
- Replace NULL Score
- Replace NULL Membership
- Replace NULL Email

---

### CASE with Window Functions

- Compare Salary with Average Salary using `AVG() OVER()`

---

### Dashboard Report

Build a customer dashboard including:

- Customer
- Score Category
- Income Level
- Loan Risk
- Membership
- Loan Status

---

## 🚀 Mini Projects

### Project 1 - Customer Segmentation

Segment customers into:

- Bronze
- Silver
- Gold
- Platinum

---

### Project 2 - Loan Eligibility System

Determine whether customers are:

- Approved
- Rejected
- Manual Review

Based on:

- Age
- Salary
- Credit Score

---

### Project 3 - Student Result Management

Generate:

- Grade
- Pass/Fail
- Performance Category
- Remarks

using SQL CASE statements.

---

### Project 4 - Customer 360° Report

Generate a business report containing:

- Income Level
- Age Group
- Membership
- Loan Risk
- Repayment Status
- Overall Rating

This project combines multiple CASE statements to simulate a real-world reporting scenario.

---

## 💡 SQL Concepts Used

- CASE WHEN
- CASE Expression
- Aggregate Functions
- Window Functions
- AVG() OVER()
- COALESCE()
- NULL Handling
- BETWEEN
- Comparison Operators
- Logical Operators

---

## 📁 Files

```
CASE Statements/
│
├── README.md
└── CASE_Statements.sql
```

---

## ▶️ How to Run

1. Open MySQL Workbench (or any MySQL-compatible SQL editor).
2. Run the table creation scripts.
3. Insert the sample data.
4. Execute each query to observe the output.
5. Experiment by modifying the conditions and adding your own CASE expressions.

---

## 🎓 Skills Demonstrated

- SQL Fundamentals
- Conditional Logic
- Business Rule Implementation
- Data Categorization
- NULL Handling
- Customer Analytics
- Banking Analytics
- Report Generation

---

## 📈 Future Enhancements

- Add more CASE WHEN interview questions.
- Include query output screenshots.
- Add advanced CASE scenarios.
- Build Power BI dashboards using the sample data.
- Add SQL interview notes and explanations.

---

## 👨‍💻 Author

**Manoj Medhi**

Aspiring Data Analyst

### Skills

- SQL (MySQL)
- Excel
- Python
- Power BI
- Data Analysis

---

If you found this project helpful, consider giving the repository a ⭐.