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
 
 






















