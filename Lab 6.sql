use account; 

# String Function

-- CONCAT--> Combines two or more strings use for output puspose.

Select *from customers;

Select Firstname,Lastname, CONCAT(Firstname," ",Lastname) as "Full Name" from customers;

-- b) Substr() / SUBSTRING() --> Extract a portion of text starting at a specific position

Select substr(Firstname,1,3) FROM Customers;

-- c) LEFT(str,len) or RIGHT(STR,LEN):
-- Extarct a set number of characters from the start or end of a string.

Select *from customers;

Select left(BranchName,3) as "City_code" from Branches;

-- INSTR Function -Return the starting position of the first occurence of a substring( 0 if not found).

Select Instr("Mumbai","b") from dual;
Select BranchName,left(BranchName,3),Instr(BranchName,left(BranchName,3)) from Branches;

-- Reverse (): Return the string in reverse order


Select Firstname,upper(Firstname),reverse(Firstname) from Customers;

-- Length () :returns no of character of strings

Select Firstname,upper(Firstname),reverse(Firstname),Length(Firstname) from Customers;
