Use account;

-- Single Row Subquery
-- Task1 Identify Transactions Above the Average Transaction Amount

Select Avg(Balance) from transactions;

Select *from transactions where 
balance>(Select Avg(Balance) from transactions);

-- Task 2: Identify Accounts with Above-Average Balance

Select Avg(Balance) from Accounts;

Select *from Accounts where 
Balance>(Select Avg(Balance) from Accounts);

Select *from Accounts where 
Balance>(Select Avg(Balance) from Accounts)
order by Balance desc;

-- Task 3: Identify Deposit Accounts Using a Multi-Row Subquery

Select *from Transactions;

Select AccountID from Transactions where
Transactiontype="Deposit";

Select *from Accounts Where AccountId in (Select AccountID from Transactions where
Transactiontype="Deposit");

-- Task 4: Identify the Account with the Highest Balance

Select *from Accounts;

Select *from Accounts;

-- VIEWS

Create View Overdraft_Total_bal_VW as Select Accounttype,Sum(Balance) from accounts group by AccountType having accounttype="Overdraft";

Select *from Accounts Where Balance=(Select Max(Balance) from Accounts);

 Select Accounttype,Sum(Balance) from accounts group by AccountType having accounttype="Current";
 
 Select max(balance) from Accounts;
 Select *from Accounts Where balance=(Select max(balance) from Accounts);
 Create View High_Balance_accounts_VW As Select *from Accounts Where balance=(Select max(balance) from Accounts);

Select *from High_Balance_accounts_VW;

CREATE VIEW High_Balance_Accounts AS
SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance > 30000;