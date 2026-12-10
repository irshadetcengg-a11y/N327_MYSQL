use account;

desc customers;

alter table Customers modify Phone Varchar(25);

INSERT INTO Customers Values(101,"Rahul","Sharma","rahul@gmail.com","9881004222","1998-04-15");
Select *from Customers;
INSERT INTO Customers Values(102,"Ashok","Kumar","ashok.k@gmail.com","9881004344","1999-02-27"),
(103,"Raj","Kohli","raju.k@gmail.com","9881004254","2002-12-12");
Select *from Customers;
Delete from Customers where Customerid=102;
Select *from Customers;
Alter table Customers Add Primary key(Customerid);
INSERT INTO Customers values(102,"Ashok","Kumar","ashok.k@gmail.com","9881004344","1999-02-27"),
(104,"Amit","Singh","amit.k@gmail.com","9881004788","1998-03-17"),(105,"Bhushan","Jadav","bhusan.j.k@gmail.com","988100450","1994-04-12"),(106,"Chetan","Kharpuriya","chetan_k@gmail.com","9881004344","2006-05-10"),(107,"Durgesh","Patel","durgesh.k@gmail.com","9881004556","2001-03-15"),
(108,"Evan","Josephr","evan.k@gmail.com","9881004678","1992-01-01");
DESC Customers;
sELECT *FROM Accounts;
Drop table accounts;
Create table Accounts(Accountsid Varchar(20),AccountType Varchar(20),Balance Int,Customerid Varchar(20));
	
INSERT INTO Accounts
VALUES
(1001,'Saving',500000,103),
(1002,'Current',1500000,105),
(1003,'Over Draft',1200000,102),
(1004,'Saving',550000,101),
(1005,'Current',2000000,104);
UPDATE Customers SET Phone="9999999999" where Customerid=101;
UPDATE Customers SET Firstname="Raja";
SET SQL_SAFE_UPDATES=0;
Select *from Customers where Customerid=104;
UPDATE CUSTOMERS SET 
Email="rahul.s@gmail.com" where Customerid=101;

UPDATE Accounts set Balance=700000 where Accountsid=1001;
Select *from Accounts

CREATE TABLE ABC(TransactionID INT,
TransactionDate DATE,
Amount DECIMAL(10,2),
TransactionType VARCHAR(20));

Show databases;
use account;


CREATE TABLE Transaction(TransactionID INT,TransactioDate Date,Amount Decimal(10,2),Transactiontype Varchar(20));

Select *from Customers;

Select *from Accounts;

CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

Select *from Branches;

CREATE TABLE AccountBranches ( 
		AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
    );
    
    describe Loans;
    
    Show databases;
    
    ALTER TABLE Customers
ADD DateOfBirth DATE;

describe Customers;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

DROP TABLE AccountBranches;

ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
ADD CustomerID INT;
ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

INSERT INTO Transactions
(TransactionID, AccountID, TransactionDate, Amount, TransactionType)
VALUES
(301, 201, '2025-05-10', 5000, 'Deposit'),
(302, 202, '2025-05-11', 2500, 'Withdraw'),
(303, 203, '2025-05-12', 10000, 'Deposit'),
(304, 204, '2025-05-13', 3000, 'Withdraw'),
(305, 205, '2025-05-14', 7000, 'Deposit');

Describe Transaction;

Select *from Transaction;

ALTER Table Transaction Add column AccountId Int After TransactionID;

Select *from Transaction;

INSERT INTO Transaction
VALUES
(301, 201, '2025-05-10', 5000, 'Deposit'),
(302, 202, '2025-05-11', 2500, 'Withdraw'),
(303, 203, '2025-05-12', 10000, 'Deposit'),
(304, 204, '2025-05-13', 3000, 'Withdraw'),
(305, 205, '2025-05-14', 7000, 'Deposit');

Select *from Transaction;

Describe Branches;

INSERT INTO Branches
VALUES
(1, 'Mumbai Branch', 'Andheri, Mumbai', '0221111111'),
(2, 'Pune Branch', 'Shivaji Nagar, Pune', '0202222222'),
(3, 'Nashik Branch', 'College Road, Nashik', '0253222222'),
(4, 'Nagpur Branch', 'Sitabuldi, Nagpur', '0712333333'),
(5, 'Navi Mumbai Branch', 'Vashi, Navi Mumbai', '0224444444');

Select *from Transaction;

Rename Table Transaction to Transactions;

Describe Transactions;

Describe Loans;



Alter table loans Add column Customerid varchar(30);

Select *from loans;

INSERT INTO Loans
VALUES
(301, 500000, 8.50, '2025-01-15', '2030-01-15', 101),
(302, 300000, 9.25, '2025-02-10', '2028-02-10', 102),
(303, 750000, 8.75, '2025-03-20', '2032-03-20', 103),
(304, 250000, 10.00, '2025-04-05', '2029-04-05', 104),
(305, 1000000, 7.95, '2025-05-12', '2035-05-12', 105);

Select *from loans;

Select *from customers;

-- Insert 4 Records into Customers Table
Select *from Accounts;

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(202, 102, 'Current', 40000),
(203, 103, 'Savings', 35000),
(204, 104, 'Current', 60000),
(205, 105, 'Savings', 45000);

Drop table accounts;

Create table Accounts(AccountID Varchar(20), CustomerID Varchar(20), AccountType Varchar(30), Balance INT);

INSERT INTO Accounts
VALUES
(202, 102, 'Current', 40000),
(203, 103, 'Savings', 35000),
(204, 104, 'Current', 60000),
(205, 105, 'Savings', 45000);

Select *from Accounts;

Describe Loans;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Branches
FOREIGN KEY (BranchID)
REFERENCES Branches(BranchID);

Select *from Branches;
Select *from Customers;

Select Firstname,Lastname,Email,Phone from customers;

Select *from Customers;

Select AccountID,AccountType,Balance from Accounts;

-- Task4 Retrieve Specific Customer Transcation
Select *from Accounts Where AccountType="Current";

Select *from Accounts Where AccountType='Savings';

Select *from Accounts Where Balance<=45000;

Select *from transactions Where balance between 2500 and 7000;

Alter table transactions Rename column Amount to Balance;

Select *from Customers;

Select *from Customers where Customerid in(101,103,104);





Select *from transactions Where Balance between 2500 and 7000;

Select *from Customers;


Select *from customers Where Firstname LIKE "____";

Select *from customers Where Firstname LIKE "____";



INSERT INTO Customers
VALUES(102, 'Priya', 'Patil', 'p@gmail.com', '9988776655', '2000-09-20'),
(103, 'Amit', 'Patel', 'amit.p@gmail.com', '9876500001', '1995-06-18'),
(104, 'Sneha', 'Joshi', 'sneha.j@gmail.com', '9876500002', '1997-09-12'),
(105, 'Rohan', 'Kulkarni', 'roha@gmail.com', '9876500003', '1993-11-25');

Select *from customers;
Use account;

INSERT INTO Customers
VALUES(102, 'Priya', 'Patil', 'p@gmail.com', '9988776655', '2000-09-20'),
(103, 'Amit', 'Patel', 'amit.p@gmail.com', '9876500001', '1995-06-18'),
(104, 'Sneha', 'Joshi', 'sneha.j@gmail.com', '9876500002', '1997-09-12'),
(105, 'Rohan', 'Kulkarni', 'roha@gmail.com', '9876500003', '1993-11-25');

Select *from customers;

#Group by Clause -- To sort the table with the help of column values either in -- ASC(Ascending order)/DESC (Descending order)

-- Order by clause bydefault sort column values in ascending order without specifying ASC keyword.
Select *from Customers order by FirstName;

Select *from Customers order by FirstName ASC;

Select *from Customers order by Dateofbirth ASC;

Select *from Customers order by Dateofbirth DESC;

-- dISPLAY THE ACCOUNTS WITH HIGHEST balance
Select *from Accounts order by Dateofbirth ASC;

select *from Accounts;

Set Sql_Safe_updates=0;

Select *from accounts where AccountId=205;

Update accounts set AccountType="Saving" where Accountid in (203,205);

-- Distinct to get unique value
Select Distinct AccountType from Accounts;

-- top 3 highest balance

Select *from Accounts order by balance desc limit 3;

--  LEAST /LOWEST 5 BALANCE
Select *from Accounts order by balance ASC limit 5;

-- OFFSET <no. of rows>: Skips the number of rows from selected rows.(LIMIT row_number)

Select *from transactions order by Balance desc limit 3 offset 1;
Select *from transactions;

-- 2nd highest amount

Select *from transactions order by Balance desc limit 1 offset 1;

-- Skip the first 3 transaction records and display the next 4 records
Select *from transactions limit 4 offset 3;

-- 2nd lowest amount
Select *from transactions order by Balance Asc limit 1 offset 1;

# Task4 find customers without phone no
Select *from Customers WHERE Phone is Null;
Select *from Customers WHERE Phone=Null;

-- 2 Find the customers with Phone is not Null
Select *from Customers WHERE Phone is Not Null;

-- Find customers having Email address
Select Firstname,Email from Customers Where Email is Not Null;
Select *from customers;

-- Dispaly all accounts where balance information is available
Select *from transactions;
Select *from transactions where Balance is  not null;

-- Categorize Customer Accounts Based on Balance

Select *from accounts;

Select AccountiD,Balance,
CASE
 WHEN Balance>=50000 THEN "Premim Account"
 When Balance>=25000 Then "Standard account"
 Else "Basic Accounts"
 end as "Accountcategory"
 From Accounts;
 
 
 -- Aggregation funcation
 Select *from loans;
 Select Count(Customerid) as "Number of Customers" from Customers;
 
 -- Maximum loan
 Select Max(LoanAmount) as "Hihest_Loan" from loans;
 
 -- Minimm loan
  Select Min(LoanAmount) as "lowest_Loan" from loans;
  
  -- Avg loan amount
 Select Avg(LoanAmount) as "Avg_Loan" from loans;
 Select round(Avg(LoanAmount),2) as "Avg_Loan" from loans;
 
 Select *from Accounts;
 
 Select AccountType,Sum(Balance)
 from accounts group by AccountType order by Sum(balance) desc;


 Select Transactiontype,Sum(Balance)
 from transactions group by Transactiontype;
 
 Select *from transactions;
 
  Select Transactiontype,Min(Balance) as "Minimum_Ammount"
 from transactions group by Transactiontype;
 
   Select Transactiontype,round(Avg(Balance),0) as "Avg_Ammount"
 from transactions group by Transactiontype;
 
 -- HAVING USE 
   Select Transactiontype,round(Avg(Balance),0) as "Avg_Ammount"
 from transactions group by Transactiontype HAVING Transactiontype='Withdraw';

 Select Transactiontype,round(Sum(Balance),0) as "Sum_Ammount"
 from transactions  WHERE Transactiontype='Withdraw' group by Transactiontype  HAVING Transactiontype='Withdraw';
 
 use account;
 
 CREATE TABLE sales(
    sales_employee VARCHAR(50) NOT NULL,
    fiscal_year INT NOT NULL,
    sale DECIMAL(14,2) NOT NULL,
    PRIMARY KEY(sales_employee,fiscal_year);

Select 
fiscal_year,
Sales_employee,
sale,
SUM(Sale) OVER (PARTITION BY fiscal_year) as total_sales,
MAX(sale) OVER (PARTITION BY fiscal_year) as highest_sales_Yearwise
FROM sales;

Select 
fiscal_year,
Sales_employee,
sale,
SUM(Sale) OVER (PARTITION BY fiscal_year) as total_sales,
MAX(sale) OVER (PARTITION BY fiscal_year) as highest_sales_Yearwise,
first_value(Sale) OVER (PARTITION BY fiscal_year) as Firstvalue,
last_value(Sale) OVER (PARTITION BY fiscal_year) as Lasttvalue,
FROM sales;

Select fiscal_year,Sum(sale) from sales group by fiscal_year;

-- Window function

Select *from Sa

INSERT INTO sales(sales_employee,fiscal_year,sale)
VALUES('Bob',2016,100),
      ('Bob',2017,150),
      ('Bob',2018,200),
      ('Alice',2016,150),
      ('Alice',2017,100),
      ('Alice',2018,200),
       ('John',2016,200),
      ('John',2017,150),
      ('John',2018,250);
      
      Select *from sales;
 
Select 
fiscal_year,
Sales_employee,
sale,
SUM(Sale) OVER (PARTITION BY fiscal_year) as total_sales,
MAX(sale) OVER (PARTITION BY fiscal_year) as highest_sales_Yearwise
FROM sales;

Select 
fiscal_year,
Sales_employee,
sale,
SUM(Sale) OVER (PARTITION BY fiscal_year) as total_sales,
MAX(sale) OVER (PARTITION BY fiscal_year) as highest_sales_Yearwise,
first_value(Sale) OVER (PARTITION BY fiscal_year) as Firstvalue,
last_value(Sale) OVER (PARTITION BY fiscal_year) as Lasttvalue
From Sales;

-- RANK FUNCTION

Select fiscal_year,sales_employee,sale,
rank() over (order by sale desc) as Highest_rank
from sales;

-- DENSE_RANK Function

Select fiscal_year,sales_employee,sale,
rank() over (order by sale desc) as Highest_rank,
dense_rank() over (order by sale desc) as my_dense_rank
from sales;

-- Row number

Select fiscal_year,sales_employee,
row_number() over(order by sale) from sales;

Select *from sales;

Select fiscal_year,sales_employee,sale,
Sum(sale) over(order by fiscal_year ASC) as running_total from sales;

use account;

Select *from Customers;

Select Firstname,upper(FirstName) from customers;

Select Firstname,lower(FirstName) from customers;

-- Find the total number of characters in each customer FirstName
Select FirstName,LENGTH(FirstName) from Customers;

-- Dispaly the first three character.
Select FirstName,Left(FirstName,3) from Customers;

Select FirstName,right(FirstName,3) from Customers;

-- Combine the First and Last name.
Select FirstName,LastName, CONCAT(FirstName," ",LastName) as Combined from Customers;

-- Round Function
Select *from loans;

Select InterestRate,round(InterestRate) from loans;

Select InterestRate,round(InterestRate,1) from loans;

-- CEIL FINCTION
-- USE TO RETURN THE SMALLEST INTEGER VALUE 

Select CEIL(1.2) from dual;

Select InterestRate,CEIL(InterestRate) from loans;

-- Floor return the largest Integer less than and equl to a number.
Select InterestRate,floor(InterestRate),CEIL(InterestRate) from loans;

-- Absolute() Always return the absolute positive value.
Select ABS(-1400) from dual;

-- MOD( ) 
-- IT return the remainder after devinding one number to another;

Select MOD(10,7) from dual;

-- DATE FUNCTION
-- Dispaly System date
Select curdate();

-- current date and time
Select now();

-- Birth year 
-- Use Year (date columns)

Select DateofBirth from Customers;

Select DateofBirth,Year(DateofBirth) from Customers;

Select DateofBirth,Month(DateofBirth) from Customers;

-- MonthName(date columns)
Select DateofBirth,MonthName(DateofBirth) from Customers;

-- Calculate the no of days since birth date.
-- DATEDIFF()

Select datediff(Curdate(),DateofBirth) from Customers;

-- Comparision operator; > < >= <= !=
Select year(dateofBirth),If(year(dateofBirth)<=1995,"Adult","Young") as category from customers;

-- Display "Not available" if a phone no is null
Select *from customers;
Insert into Customers values(109,"Ishwar","Ramy","ishwar.i@gmail.com",Null,"1989-11-12");

Select Firstname,ifNull(Phone,"Not available") as Phonenumber1 from customers;

-- find the latest birth

Select GREATEST("2000-09-20","1995-06-18","1997-09-12") AS LatestBirthDate from customers;

Select LEAST("2000-09-20","1995-06-18","1997-09-12") AS LatestBirthDate from customers;

Select *from loans;
Select MAx(LoanAmount) as Highestloan,Min(LoanAmount) as lowestloan from loans;
sELECT *FROM CUSTOMERS;

Select FirstName,NULLIF(FirstName,"Ashok") as Result from customers;

Select AccountType,Sum(Balance) as Totalbalance from Accounts group by AccountType;

-- Identify the highest balance across all customers

Select max(Balance) as "HighestBal",Min(Balance) as "minbal" from accounts;

Select *from accounts;

Select Accounttype,Sum(balance) from accounts group by accounttype having Sum(Balance)>45000;
select Count(accountid) as "No.ofaccounts" from accounts;

use account;

Select fiscal_year,Sum(Sales) from sales group by fiscal-year order by  fiscal_year;

Insert into sales Values("Johan",2019,600);

Select *from loans;

## JOINS

-- 1) INNER JOINS

Select *from transactions;

Select A.*,T.*
from Accounts A
INNER JOIN Transactions T
ON A.Accountid=T.Accountid;

Select A.*,T.*
from Accounts A
INNER JOIN Transactions T
ON A.Accountid!=T.Accountid;

Select A.Accountid,A.AccountType,A.balance,T.TransactionId,T.AccountId,T.TransactioDate
from Accounts A
INNER JOIN Transactions T
ON A.Accountid=T.Accountid;

Select fiscal_year,sales_employee,sale,Row_Number() over(order by sale) from sales;

Select *from transactions;

Create database bankingDB;
Describe bankingDB;
use bankingDB;

Create table Customers(ID Int Primary key,CustomerName Varchar(50) Default "Irshad");
Alter table customers Modify Column CustomerName Varchar(30) DEFAULT "MOHAN";
Insert into customers values(101,"Ram"),
(102,"Shyam"),
(103,"Mohan");

Insert into Customers Values(105,"");

Desc Bank;



Select *from Customers;

Create table Bank(OrderID Int Primary Key,Amount Int,ID Varchar(30));

Insert into Bank values(201,20000,101),
(202,10000,102),
(203,15000,103),
(204,25000,104),
(205,30000,105);

Select *from Bank;

Use Account;

-- LEFT JOIN

SELECT A.*,T.* FROM Accounts A LEFT JOIN Transactions T ON A.AccountID=T.AccountID;

SELECT A.*,T.* FROM Accounts A RIGHT JOIN Transactions T ON A.AccountID=T.AccountID;

-- FULL OUTER JOIN=LEFT JOIN + RIGHT JOIN
-- EXAMPLE 

SELECT A.*,T.* FROM Accounts A LEFT JOIN Transactions T ON A.AccountID=T.AccountID
 UNION 
 SELECT A.*,T.* FROM Accounts A RIGHT JOIN Transactions T ON A.AccountID=T.AccountID;
 
 Select *From transactions;
 SELECT A.*,T.* FROM Accounts A 
 INNER JOIN Transactions T ON A.AccountID=T.AccountID
 WHERE T.Transactiontype="Deposit";
 
  Select *From Transactions;
 SELECT A.*,T.* FROM Accounts A 
 INNER JOIN Transactions T ON A.AccountID=T.AccountID
 WHERE T.Transactiontype="Withdraw" and
 Monthname(T.TransactioDate)="May";
 
 -- Generate the high balance account transaction report
Select *from Accounts;

 SELECT A.*,T.* FROM Accounts A 
 INNER JOIN Transactions T ON A.AccountID=T.AccountID
 WHERE A.Balance>30000 Order by A.Balance desc;
 
  SELECT A.*,T.* FROM Accounts A 
 INNER JOIN Transactions T ON A.AccountID=T.AccountID
 WHERE A.Balance>30000 Order by A.Balance ;





















Select *from transactions;