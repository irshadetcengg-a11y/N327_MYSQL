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

CREATE TABLE Transactions (TransactionID INT,TransactionDate DATE,Amount DECIMAL(10,2),TransactionType VARCHAR(20)
);