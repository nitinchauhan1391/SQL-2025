--> Nitin Chauhan
--> 12-MARCH-2024
--> Practice SQL Server Management Studio Sessions & Assingement

----------------------------------------------------------------------------
					----> Structured Query Language <----
----------------------------------------------------------------------------
	--> SQL is structured Query Language which is a computer language for storing, 
	--  manipulating and retrieving data stored in relational database.

	--> SQL Query --> Query Language Processor --> DBMS Engine --> DATABASE 

--> Categories of SQL Statements:-

		--> Data Definition Language (DDL)		= CREATE, ALTER, DROP
		--> Data Manipulation Language (DML)	= INSERT, UPDATE, DELETE
		--> Data Query Language (DQL)			= SELECT
		--> Data Control Language (DCL)			= GRANT , REVOKE

----------------------------------------------------------------------------
					----> Create Statement <---- (DDL)
----------------------------------------------------------------------------
-- CREATE DATABASE Statement
create DATABAse	LEARN37 ;

USE LEARN37;

---------
create database test;

use test
---------

-- CREATE TABLE Statement

-- CREATE TABLE table_EID(
-- column1 datatype (Size), 
-- column2 datatype (Size), 
-- column3 datatype, 
-- ..... 
-- columnN datatype);

---------
CREATE TABLE STU
( RNO INT,
NAME CHAR (5),
AGE INT ) ;
---------
--INSERT Statement

INSERT INTO STU (RNO, NAME, AGE)
VALUES (1,'AJAY', 12);

INSERT INTO STU
VALUES(2,'KAPIL', 14);

INSERT INTO STU (RNO, NAME)
VALUES(3, 'RAM');

INSERT INTO STU (NAME, RNO, AGE)
VALUES('AJEET', 4,14);

---------
--SQL SELECT Statement

SELECT RNO, NAME , AGE FROM STU;

SELECT * FROM STU;

----------------------------------------------------------------------------

-- QUESTION Why phone is taken as a char not INT
-- ANSWER - Because we not going to perform any calculation on phone number 
--       - In some case countery code and special character like +91xxxxx 

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 1 <--------------------------
----------------------------------------------------------------------------
	-- 1. Create a database DEMO
	-- 2. Create table EMP with the following fields: 
	--	  EID NAME ADDR CITY DOB PHONE NO. EMAIL, EID should be like  E0001' 
	-- 3. Insert 10 appropriate records in the Emp table 
	-- 4. Use SELECT command to view the contents of emp table
----------------------------------------------------------------------------

create database DEMO;

use DEMO;

create table EMP
(EID CHAR (5),
NAME Varchar (30) NOT NULL,
ADDR Varchar (40),
CITY Varchar (20) DEFAULT 'DELHI',
DOB Date,
PHONE CHAR (15) UNIQUE,
EMAIL Varchar (50),
PRIMARY KEY (EID)
);


INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0001', 'NITIN CHAUHAN', 'W-12, CANAL COLONY, OKHLA', 'NEW DELHI', 'NOVEMBER 13,1991', 8802435219, 'nitinchauhan1391@gmail.com') ;

INSERT INTO EMP 
VALUES ('E0002', 'SACHIN SINGH', 'H/NO. 8A, KHATU SHYAM ENCLAVE, SEC-16, GREATER NOIDA WEST', 'UTTAR PARDESH' , 'FEBRUARY 19,1990', 7011350432, 'dopetravellers@gmail.com') ;

INSERT INTO EMP 
VALUES ('E0003', 'VINEET', 'PRADHAN - KARANPUR, MORADABAD', 'UTTAR PARDESH', 'DECEMBER 07,2002', 9997542378, 'iamvineet007@gmail.com') ;

INSERT INTO EMP 
VALUES ('E0004', 'SHIKHA', '204, EAST OF HEIGHTS, INDRAPURAM', 'UTTAR PARDESH', 'JANUARY 01,2000', 9999900099, 'hotstrike123@gmail.com') ;

INSERT INTO EMP 
VALUES ('E0005', 'SATPAL TANWAR', 'VILLAGE KIRYAKI DHAM, PALWAL', 'HARYANA', 'MARCH 14,1983', 8800987009, 'protinehub@gmail.com') ;

INSERT INTO EMP 
VALUES ('E0006', 'KOMAL SAINI', '123, KAROL BAGH', 'NEW DELHI', 'DECEMBER 17,1999', 9997777755, 'komalluv@gmail.com') ;

INSERT INTO EMP 
VALUES ('E0007', 'LESHIA TOMAR', 'HNO. 47, SONIPAT', 'HARYANA', 'JUNE 07,2004', 9997512345, 'leshhot47@gmail.com') ;

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0008', 'SHREYA KHOLI', '8B, BANGLOW ROAD, NEW DELHI', 'NEW DELHI', 'APRIL 25,2006', 9991234578, 'shreyalink@gmail.com') ;

INSERT INTO EMP 
VALUES ('E0009', 'YUGANK VERMA', '15-GTB ROAD', 'NEW DELHI', 'JANUARY 18,1997', 9123452378, 'tatooart@gmail.com') ;

INSERT INTO EMP 
VALUES ('E0010', 'NIMISHA', 'B-123, SEC 30, NOIDA', 'UTTAR PARDESH', 'DECEMBER 07,2002', 9991234568, 'sde2nerd@gmail.com') ;

SELECT * FROM EMP;

----------------------------------------------------------------------------
----------------------------------------------------------------------------

----------------------------------------------------------------------------
					----> SQL CLAUSES <----
----------------------------------------------------------------------------

	-- SQL WHERE Clause:-

		-- ~ The WHERE clause in SQL is used to filter records based on a specific condition.
		-- ~ It can be used to filter data based on a single criterion or multiple criteria.

		-- SELECT * FROM EMP
		-- WHERE CITY = 'NEW DELHI';

		-- SELECT * FROM EMP
		-- WHERE EID = 'E0007';
----------------------------------------------------------------------------

	-- LIKE - PATERN MATCHING % - ANY NO OF CHARACTERS _ A SINGLE CHARACTER:-

		-- SELECT * FROM EMP
		-- WHERE NAME LIKE 'R%';

		-- SELECT * FROM EMP
		-- WHERE NAME LIKE '%GUPTA';

		-- SELECT * FROM EMP
		-- WHERE ADDRESS2 LIKE '%DWArka%';

		-- SELECT * FROM EMP
		-- WHERE NAME LIKE '_____';
----------------------------------------------------------------------------

		-- SQL TOP Clause:-

		-- SELECT TOP 10 * FROM EMP;

		-- SELECT TOP 3 NAME FROM EMP;
----------------------------------------------------------------------------

		SELECT * FROM EMP
		WHERE CITY = 'NEW DELHI';

		SELECT * FROM EMP
		WHERE EID = 'E0007';

		SELECT * FROM EMP
		WHERE NAME LIKE 'N%';

		SELECT * FROM EMP
		WHERE NAME LIKE '%CHAUHAN';

		SELECT * FROM EMP
		WHERE ADDR LIKE '%nOIDA%';

		SELECT * FROM EMP
		WHERE NAME LIKE '______';

		SELECT * FROM EMP
		WHERE NAME LIKE 'NITIN%';

		SELECT TOP 10 * FROM EMP;

		SELECT TOP 3 NAME FROM EMP;
----------------------------------------------------------------------------
					----> SQL UPDATE Statement <---- (DML) 
----------------------------------------------------------------------------

UPDATE EMP SET NAME = 'ARJUN SHARMA'
WHERE EID = 'E0010';

UPDATE EMP SET NAME = 'KOMAL SHARMA'
WHERE EID = 'E0006';

SELECT * FROM EMP_SAL;

--------------------------
USE LEARN37;
					
SELECT * FROM STU;

UPDATE STU SET AGE = 13
WHERE RNO = 3;


-- Do not UPDATE without WHERE Clause if try to excute will impact the entire column values 
UPDATE STU SET AGE = 12;
-- WHERE CLAUES REQURIED (SET is the KEY)

----------------------------------------------------------------------------
					----> SQL DELETE Statement: <---- (DML) 
----------------------------------------------------------------------------
-- Once deleted means deleted you will never get it back


-- Only delete the specific row
DELETE FROM STU
WHERE RNO = 4;

-- Only delete the specific row from key is optional 
DELETE STU 
WHERE RNO = 3;

-- Table is there but all the records will be deleted
DELETE FROM STU;

-- Table is there but all the records will be deleted
-- it can never delete a Table because table is  part of (DDL) can never impact the data.
DELETE STU;

SELECT * FROM STU;

----------------------------------------------------------------------------
					----> SQL ALTER TABLE Statement: <---- (DDL) 
----------------------------------------------------------------------------

-- Structural changes could be (Add a column - Remove a existing column - Change the Attributes of a paticular column)

-- Adding a column 
ALTER TABLE STU
ADD CLASS CHAR(5);

-- All column record fill with 7TH
UPDATE STU SET CLASS = '7TH';

-- Remove the class column
ALTER TABLE STU
DROP COLUMN CLASS;

-- Inserting one more record 
INSERT INTO STU
VALUES (5, 'RAMANDEEP', 13);
-- Getting a error 
-- [we have given a size of  character 5 (NAME CHAR (5), now we are Restoring the value which is more than 5 ]


-- We have a requriment of changing the size of the column so again alteration,
ALTER TABLE STU
ALTER COLUMN NAME VARCHAR(20);


SELECT * FROM STU;

----------------------------------------------------------------------------
					----> SQL DROP TABLE Statement: <---- (DDL) 
----------------------------------------------------------------------------
-- DROP means Destroyed & Removed
DROP TABLE STU;
-- Very Powerful command do not use

DROP DATABASE LEARN37;
-- cannot drop, Why? because we are currently in the database LEARN37
-- we need to go to some other database to delete the database
-- Do not use very powerful command

SELECT * FROM STU;

----------------------------------------------------------------------------
					----> SQL TRUNCATE TABLE Statement : <---- (DDL) 
----------------------------------------------------------------------------
-- The worldly meaning of the word TRUNCATE is to empty

TRUNCATE TABLE STU;

-- All the record has been removed or deleted
-- Truncate work like a delete command 
	
		-- What is the difference between TRUNCATE & DROP?
				-- WHERE Clause not accepted in Turnicate
				-- Truncate will delete & empty the entire records will be deleted with the help of truncate
				-- Truncate Structrual change and memory will relese VS in Delete 
				-- Truncate is a part of (DDL) VS Delete is a part of (DML)

TRUNCATE TABLE STU
WHERE RNO = 4;
-- Getting an error

DELETE FROM STU
WHERE RNO = 4;
-- Able to delete the record

		-- The difference between TRUNCATE & DROP is Truncate does not accept the WHERE Clause however delete does

SELECT * FROM STU;

----------------------------------------------------------------------------
					----> SQL OPERATORS <----
----------------------------------------------------------------------------
	--  An operator is a reserved word or a character used primarily in an SQL statement's WHERE clause to perform operation(s), 
	--	such as comparisons and arithmetic operations. 
	--  Operators are used to specify conditions in an SQL statement

		--Type of Operators
		--  Arithmetic Operators (+, -, /, *, %)
		--  Comparison Operators (=, <>, !=, >, <, >= ,<=, !>, !<)
		--  Logical Operators (AND, OR, NOT)
		--  Other Operators (BETWEEN , IN, LIKE, IS NULL, DISTINCT, EXISTS

----------------------------------------------------------------------------
		--  Arithmetic Operators (+, -, /, *, %)
SELECT 5 / 2, 5%2, 5.0/2, 5+2, 5-2;

	USE DEMO;

	SELECT * FROM EMP_SAL;

		--  Comparison Operators (=, <>, !=, >, <, >= ,<=, !>, !<)
SELECT * FROM EMP_SAL
WHERE DEPT = 'RETAIL';

SELECT * FROM EMP_SAL
WHERE SALARY > 300000;

SELECT * FROM EMP_SAL
WHERE SALARY <= 50000;

SELECT * FROM EMP_SAL
WHERE SALARY !> 50000;

SELECT * FROM EMP_SAL
WHERE DEPT != 'OPS';

		--  Logical Operators (AND, OR, NOT) 
				-- Combines the conditions
		-- AND is used when we want all the specified condition should be satisfied
		-- OR  is used when we want the specified condition should be satisfied
		-- NOT is used when we want the specified condition should not be satisfied

SELECT * FROM EMP_SAL
WHERE DEPT = 'OPS' AND DESI = 'MANAGER';


SELECT * FROM EMP_SAL
WHERE DEPT = 'OPS' OR DESI = 'MANAGER';

SELECT * FROM EMP_SAL
WHERE DEPT = 'OPS';

SELECT * FROM EMP_SAL
WHERE DEPT != 'OPS';

SELECT * FROM EMP_SAL
WHERE NOT DEPT = 'OPS';

SELECT * FROM EMP_SAL
WHERE DEPT <> 'OPS';

		--  Other Operators (BETWEEN , IN, LIKE, IS NULL, DISTINCT, EXISTS
		
		-- BETWEEN - RANGE

SELECT * FROM EMP_SAL
WHERE SALARY >= 20000 AND SALARY <= 30000;

SELECT * FROM EMP_SAL
WHERE SALARY BETWEEN 20000 AND 30000;

		-- IN - LIST

SELECT * FROM EMP_SAL
WHERE DEPT = 'IT' OR DEPT = 'MIS' OR DEPT = 'HR' OR DEPT = 'ADMIN';

SELECT * FROM EMP_SAL
WHERE DEPT IN ('IT', 'MIS', 'HR', 'ADMIN');

		-- LIKE - PATERN MATCHING - % - ANY NO OF CHARACTERS _ A SINGLE CHARACTER

SELECT * FROM EMP_SAL
WHERE DESI LIKE '%MANAGER%';

		-- IS NULL - CHECK FOR THE NULL VALUE

SELECT * FROM EMP_SAL
WHERE SALARY IS NULL;

		-- DISTINCT - GIVES UNIQUE VALUES OF A FIELD

SELECT DISTINCT DEPT  FROM EMP_SAL;


----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 2 <--------------------------
----------------------------------------------------------------------------
	-- In the DEMO database create table EMP _SAL with the following fields: 
	--		  EID DEPT DESI DOJ SALARY
	--		  Insert 7 appropriate records in the EMP _SAL table 
	--		  Use SELECT command to view the contents of EMP _SAL table

	-- From the EMP table list all the employees with last name as Sharma.

	-- Increase the salary of all Managers by 10%
----------------------------------------------------------------------------

create table EMP_SAL
(EID CHAR (5),
DEPT Varchar (10),
DESI Varchar (20),
DOJ DATE,
SALARY INT,
);

SELECT * FROM EMP_SAL;

INSERT INTO EMP_SAL
VALUES ('E0001', 'OPS', 'DIRECTOR', 'NOVEMBER 13,1991', '400000');

INSERT INTO EMP_SAL 
VALUES('E0002', 'OPS', 'MANAGER', 'AUG 15,1995', '300000');

INSERT INTO EMP_SAL 
VALUES('E0003', 'RETAIL', 'DEPT. MANAGER', 'DEC 7,1992', '35000');

INSERT INTO EMP_SAL 
VALUES('E0004', 'MARKTING', 'GENERAL MANAGER', 'JULY 25,2001', '30000');

INSERT INTO EMP_SAL 
VALUES('E0005', 'DEVELOPER', 'SOFTWARE DEVELOPER', 'SEP 5,2004', '25000');

INSERT INTO EMP_SAL 
VALUES('E0006', 'RETAIL', 'CONTRACTOR', 'APR 1,2022', '30000');

INSERT INTO EMP_SAL 
VALUES('E0007', 'RETAIL', 'SLAES', 'MAY 12,2023', '50000');

SELECT * FROM EMP_SAL;

SELECT * FROM EMP
WHERE NAME LIKE '%SHARMA';

UPDATE EMP_SAL SET SALARY =	SALARY + SALARY * 0.1
WHERE DESI = 'MANAGER';

----------------------------------------------------------------------------
----------------------------------------------------------------------------

----------------------------------------------------------------------------
					----> Normalization <----
----------------------------------------------------------------------------

		-- Database normalization is the process of efficiently organizing data in a database.
		-- It is a set or rules/ guidelines / statements that we follow while storing the data.
		-- There are two reasons of the normalization process: 
		--   Eliminating redundant data, for example, storing the same data in more than one tables. 
		--   Ensuring data dependencies make sense.

		---------------------------------

				-- First Normal Form (1NF)

		--   Define the data items. This means looking at the data to be stored, organizing the data into columns,
		--	 defining what type of data each column contains, and finally putting related columns into their own table.
		--   Ensure that there are no repeating groups of data
		--   Ensure that there is a primary key.

		---------------------------------

				-- Second Normal Form (2NF)

		--   It should meet all the rules for 1NF
		--   There must be no partial dependences of any of the columns on the primary key

		---------------------------------

				-- Third Normal Form (3NF)

		--   It should meet all the rules for 2NF
		--   Tables should have relationship.


		---------------------------------




----------------------------------------------------------------------------
					----> SQL CONSTRAINTS <----
----------------------------------------------------------------------------

	-- Constraints are the rules enforced on data columns on table. These are used to limit the type of 
	-- data that can go into a table. This ensures the accuracy and reliability of the data in the database.

	--Following are commonly used constraints available in SQL:
		
		--  PRIMARY Key: Uniquely identified each rows/records in a database table.
		--  UNIQUE Constraint: Ensures that all values in a column are different.	
		--  NOT NULL Constraint: Ensures that a column cannot have NULL value.
		--  DEFAULT Constraint : Provides a default value for a column when none is specified.
		--  CHECK Constraint: The CHECK constraint ensures that all values in a column satisfy certain conditions.
		--  FOREIGN Key: Uniquely identified a rows/records in any another database table.

----------------------------------------------------------------------------
		-- NOT NULL Constraint:-

			-- By default, a column can hold NULL values. If we do not want a column to have a NULL value then we need
			-- to define such constraint on this column specifying that NULL is now not allowed for that column.

					-- NAME VARCHAR(20) NOT NULL,
					-- AGE INT NOT NULL,
					-- EID VARCHAR (20) NOT NULL,
----------------------------------------------------------------------------
	-- intentially not putting the name:- 
INSERT INTO EMP (EID, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0011', '47 B BLOCK, JHORI FARM, OKHLA', 'NEW DELHI', 'FEB 01,1998', 9881234568, 'dntknow@gmail.com') ;

SELECT * FROM EMP;

	-- Should be done at creation of table 
ALTER TABLE EMP
ALTER COLUMN NAME VARCHAR(30) NOT NULL;
	-- Getting an error because of voilating the statement 

	-- Deleting a record 
DELETE FROM EMP WHERE EID = 'E0011';

	-- Creating new row with name column.
INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0011', 'JHON CARTER', '47 B BLOCK, JHORI FARM, OKHLA', 'NEW DELHI', 'FEB 01,1998', 9881234568, 'dntknow@gmail.com') ;

	-- Adding a Name in NULL value into records 
UPDATE EMP SET NAME = 'ARJUN CHAUHAN'
WHERE EID = 'E0011';


SELECT * FROM EMP;
----------------------------------------------------------------------------
		-- DEFAULT Constraint:-

		-- The DEFAULT constraint provides a default value to a column when the INSERT INTO statement does not provide a specific value

					-- CITY VARCHAR(30) DEFAULT 'DELHI',
					-- SALARY DECIMAL (18, 2) DEFAULT 5000.00

ALTER TABLE EMP
ADD CONSTRAINT R1 DEFAULT 'DELHI' FOR CITY;
-- By Default the city would be DELHI and if you wish to insert another city it will be accepted 
----------------------------------------------------------------------------
		-- UNIQUE Constraint:

		-- The UNIQUE constraint provides a unique value to a column.

ALTER TABLE EMP
ADD CONSTRAINT R2 UNIQUE (PHONE);
----------------------------------------------------------------------------
		-- CHECK Constraint:

		-- The CHECK Constraint enables a condition to check the value being entered into a record. 
		-- If the condition evaluates to false, the record violates the constraint and it s not entered into the table.

ALTER TABLE EMP
ADD CONSTRAINT R3 CHECK (DOB < '01-JAN-2007');

	-- Can do this while the creation of the table 
DOB DATE CHECK (DOB < '01-JAN-2007'),
----------------------------------------------------------------------------
		-- PRIMARY KEY Constraint:

		-- A primary key is a field in a table which uniquely identifies the each rows/records in a database table.
		-- Primary keys must contain unique values. A primary key column cannot have NULL values.
		-- A table can have only one primary key which may consist of single or multiple fields. When multiple fields are
		-- used as a primary key, they are called a composite key.

ALTER TABLE EMP
ADD CONSTRAINT PKID PRIMARY KEY (EID);
-- Getting an error, because of conflict between two keys, 
-- so in order to immplement the primary key we need to resolve this conflict

-- How to resolve this conflict by making it as NOT NULL
ALTER TABLE EMP
ALTER COLUMN EID CHAR (5) NOT NULL;
-- Now can run the above primary key command conflict resolved


-- If want to implement the primary key while the creation of table 
PRIMARY KEY (EID);
----------------------------------------------------------------------------
		-- FOREIGN KEY Constraint:

		-- A foreign key is a key used to link two tables together. This is sometimes called a referencing key.

		SELECT * FROM EMP;
		SELECT * FROM EMP_SAL;

ALTER TABLE EMP_SAL
ADD CONSTRAINT FKID FOREIGN KEY (EID) REFERENCES EMP (EID); 
----------------------------------------------------------------------------
-- IMPORTANT QUESTION:- 
-- What is the difference between UNIQUE KEY & PRIMARY KEY?

-- ANSWER 
		1 -- PRIMARY KEY does not allow the null values where the UNIQUE KEY do allow.
		2 -- In Unique Field you can have null values but remeber only once because in records multiple NULL means Duplicate.
		3 -- There could be only one primary key in the table, but there could be muliple unique key.

----------------------------------------------------------------------------
----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 3 <--------------------------
----------------------------------------------------------------------------
				
	-- CREATE TWO TABLES EMP & EMP_SAL AS PER THE BELOW STRUCTURE: 

	
--							EMP
--				Field EID		Constraints
				----------		-------------
--				EMPID			Primary Key
--				NAME			NOT NULL
--				ADDR			No employee from UTTAM NAGAR
--				CITY			DEL, GGN, FBD, NOIDA
--				PHNO			UNIQUE
--				EMAIL			Should be on Gmail / Yahoo Domain
--				DOB				<= '1-Jan-2000'



--						 EMP_SAL
--				Field EID		Constraints
				----------		------------
--				EMPID			Foreign Key
--				DEPT			HR, MIS, OPS , IT ADMIN, TEMP
--				DESI			ASSO, MGR, VP, DIR
--				BASIC			>=20000
--				DOJ -
--				By default DEPT should be TEMP
----------------------------------------------------------------------------
				-- EMPID Primary Key

ALTER TABLE EMP
ADD CONSTRAINT PKID PRIMARY KEY (EID);
-- Getting an error, because of conflict between two keys,
-- so in order to implement the primary key we need to resolve this conflict

-- How to resolve this conflict by making it as NOT NULL
ALTER TABLE EMP
ALTER COLUMN EID CHAR (5) NOT NULL;

-- Now can run the above primary key command conflict resolved
ALTER TABLE EMP
ADD CONSTRAINT PKID PRIMARY KEY (EID);


				-- NAME NOT NULL
ALTER TABLE EMP
ALTER COLUMN NAME VARCHAR (20) NOT NULL;

				-- CHECK CONSTRAIN

SELECT * FROM EMP
WHERE NOT ADDR = '204, EAST OF HEIGHTS, UTTAM NAGAR';

SELECT * FROM EMP;

				-- IN OPERATOR

SELECT * FROM EMP
WHERE ADDR IN ('DELHI', 'GURGAON', 'FARIDABAD', 'NOIDA');

				-- UNIQUE CONSTRAINT
ALTER TABLE EMP
ADD CONSTRAINT R2 UNIQUE (PHONE);

SELECT * FROM EMP
CHECK WHERE EMAIL LIKE %GMAIL %YAHOO;


ALTER TABLE EMP
ADD CONSTRAINT R3 CHECK (DOB < '01-JAN-2000');

------------
-- EMPID		Foreign Key

SELECT * FROM EMP;
SELECT * FROM EMP_SAL;

ALTER TABLE EMP_SAL
ADD CONSTRAINT FKID FOREIGN KEY (EID) REFERENCES EMP (EID); 


SELECT * FROM EMP_SAL
WHERE DEPT IN ('HR', 'MIS', 'OPS', 'IT', 'ADMIN', 'TEMP'); 

SELECT * FROM EMP_SAL
WHERE DESI IN ('ASSOCIATE', 'MANAGER', 'VP', 'DIRECTOR'); 

ALTER TABLE EMP_SAL
ADD CONSTRAINT R5 CHECK (SALARY >= '20000');

ALTER TABLE EMP_SAL
ADD CONSTRAINT R6 DEFAULT 'DOJ' FOR TEMP;


----------------------------------------------------------------------------
----------------------------------------------------------------------------

----------------------------------------------------------------------------
					----> SQL CLAUSES -2 <----
----------------------------------------------------------------------------

				-- SQL COUNT Clause:-
					-- SELECT COUNT(column_EID) FROM table_EID WHERE CONDITION;
-- Count how many record are there
SELECT COUNT(*) FROM EMP_SAL;

SELECT COUNT(SALARY) FROM EMP_SAL;

				-- SQL DISTINCT Clause
					-- SELECT DISTINCT (column) FROM table_EID;

-- It gives you a Unique value of a particular field
SELECT DISTINCT DESI FROM EMP_SAL;

SELECT DISTINCT CITY FROM EMP;

				-- SQL ORDER BY Clause:-
					-- SELECT column1, column2....columnN
					-- FROM table_EID
					-- WHERE CONDITION
					-- ORDER BY column_EID {ASC|DESC};
-- getting the list in a ascending order of OPS team members arrarenged minimun to maximum salary
SELECT * FROM EMP_SAL 
WHERE DEPT = 'OPS'
ORDER BY SALARY;

-- it want to descending order , Highest to the Lowest
SELECT * FROM EMP_SAL 
WHERE DEPT = 'OPS'
ORDER BY SALARY DESC;

-- it want to ascending order , Lowest to the Highest
SELECT * FROM EMP_SAL 
WHERE DEPT = 'OPS'
ORDER BY SALARY ASC;

-- you can also sort on the basics of the multiple fields in Descending order
SELECT * FROM EMP_SAL 
ORDER BY DEPT , SALARY DESC;

				-- SQL GROUP BY Clause:-
					-- SELECT SUM(column_EID)
					-- FROM table_EID
					-- WHERE CONDITION
					-- GROUP BY column_EID;

-- Total salary distributed in each department
SELECT DEPT, SUM(SALARY)
FROM EMP_SAL
GROUP BY DEPT;
-- we are not getting a column name because this is not a existing column in a table this we have calculated 

-- if you want put some lable as column name TOTAL SALARY 
			-- (This is not the name of the column we giving a lable )
			-- (We will not able to use it for calculaton  )
SELECT DEPT, SUM(SALARY) AS 'TOTAL SALARY'
FROM EMP_SAL
GROUP BY DEPT;

-- if you want DEPARTMENT WISE Total Salary arranged in a desending order 
SELECT DEPT, SUM(SALARY) AS 'TOTAL SALARY'
FROM EMP_SAL
GROUP BY DEPT
ORDER BY SUM(SALARY) DESC;

-- if you want to along with the department and also want to show the designation 
SELECT DEPT, DESI, SUM(SALARY) AS 'TOTAL SALARY'
FROM EMP_SAL
GROUP BY DEPT;
-- getting an error because whenever we use a group by we can only display the field
	-- which we have used in the group by or we have used as a part of the function.


-- if you want to display the designation have to use it here
SELECT DEPT, DESI, SUM(SALARY) AS 'TOTAL SALARY'
FROM EMP_SAL
GROUP BY DEPT, DESI;

-- if you want to give the number of the Team Member also the designation have to use it here
SELECT DEPT, DESI, COUNT (EID) AS 'TEAM MEMBER', SUM(SALARY) AS 'TOTAL SALARY'
FROM EMP_SAL
GROUP BY DEPT, DESI;

					-- SQL HAVING Clause:-
						-- SELECT SUM(column_EID)
						-- FROM table_EID
						-- WHERE CONDITION GROUP BY column_EID
						-- HAVING (arithematic function condition);


-- Now we want to see only those department where the total salary being distributed more than 190,000
SELECT DEPT, SUM(SALARY) AS 'TOTAL SALARY'
FROM EMP_SAL
GROUP BY DEPT
HAVING SUM(SALARY) > 190000 ;

		-- HAVING is clause which is used to specify the condition on a Group.
		-- There is used to specify a condition on a filed whereas HAVING is used to provide a condition on a group. 
		-- HAVING is used with the aggreate function.

			-- WHERE & HAVING cannot be interchange 
			-- WHERE is used to specify the condition on the filed
			-- HAVING is used to specify the condition on the group 

 
----------------------------------------------------------------------------
-- Question & Answers on ORDER BY, GROUP BY, HAVING CLAUSE
----------------------------------------------------------------------------
-- Q1. Can HAVING and WHERE use interchangeably ?
-- A1. NO, becuase WHERE is used to put a condition on a FILED and HAVING is used to put a condition on GROUP.

-- Q2. It is mandatory to use the GROUP BY with ORDER BY ?
-- A1. NO, there is no-connection ORDER BY used for SORTING and GROUP BY is used for GROUPING.

-- Q3. Is it mandatory to use HAVING with GROUP BY ?
-- A1. NO, HAVING is used only when we have to specify the condition. 

-- Q4. Is it mandatory to use GROUP BY if i using HAVING ?
-- A1. YES, because untill we create a group, how can we put a condition on a group.

-- Q5. Put it in a correct sequence 
--			1. HAVING 
--			2. WHERE
--			3. ORDER BY 
--			4. GROUP BY

-- A5.		Sequence would be (2413 ANSWER) -- WHERE - HAVING - GROUP BY - ORDER BY 

--			WHERE		- FIRST		- we will put a condition on the Field 			
--			GROUP BY	- SECOND	- we will creating a Group
--			HAVING		- THIRD		- we will putting a condition on the Group that is having and order 
--			ORDER BY	- FOURTH	- the Order By always comes in the end because order means arranging 
--									  (when all data avalible you arranging it)

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 4 <--------------------------
----------------------------------------------------------------------------
	-- In the EMP table display : 

	-- CITY WISE COUNT OF EMPLOYEES ARRANGED IN DESCENDING ORDER

	-- DETAILS OF THE EMPLOYEES WHO DOES NOT HAVE AN ACCOUNT ON YAHOO DOMAIN

	-- From the Emp_Sal table display:
	-- DESIGNATION WISE TOTAL COST AND NUMBER OF MEMBERS ARRANGED IN DESCENDING ORDER OF THE TOTAL COST
----------------------------------------------------------------------------

SELECT COUNT(EID) FROM EMP;

SELECT DISTINCT CITY FROM EMP;

		-- CITY WISE COUNT OF EMPLOYEES ARRANGED IN DESCENDING ORDER

SELECT CITY, COUNT(EID) AS 'CITY COUNT'
FROM EMP
GROUP BY CITY
ORDER BY COUNT(EID) DESC;

		-- DETAILS OF THE EMPLOYEES WHO DOES NOT HAVE AN ACCOUNT ON YAHOO DOMAIN
SELECT COUNT(EMAIL) FROM EMP
WHERE EMAIL = 'GMAIL.COM';

SELECT * FROM EMP_SAL;

		-- From the Emp_Sal table display:
		-- DESIGNATION WISE TOTAL COST AND NUMBER OF MEMBERS ARRANGED IN DESCENDING ORDER OF THE TOTAL COST

SELECT DEPT, DESI, COUNT(EID) AS 'TEAM MEMBER', SUM(SALARY) AS 'TOTAL COST'
FROM EMP_SAL
GROUP BY DEPT, DESI
ORDER BY SUM(SALARY) DESC;
----------------------------------------------------------------------------
----------------------------------------------------------------------------
					----> SQL JOINTS <----
----------------------------------------------------------------------------

		-- *** JOIN are requried when we need to retrive the data from more than one table. *** --

	-- The SQL Joins clause is used to combine records from two or more tables in a database. 
	-- A JOIN is a means for combining fields from two tables by using values common to each.

			-- SQL Join Types:-

	--  INNER JOIN: returns rows when there is a match in both tables.
	
	--  LEFT JOIN: returns all rows from the left table, even if there are no matches in the right table. 
	
	--  RIGHT JOIN: returns all rows from the right table, even if there are no matches in the left table.
	
	--  FULL JOIN: returns rows when there is a match in one of the tables. 
	
	--  CARTESIAN JOIN: returns the cartesian product of the sets of records from the two or more joined tables.
	
	--  SELF JOIN: is used to join a table to itself, as if the table were two tables, temporarily renaming at least one table in the SQL statement.
----------------------------------------------------------------------------

				-- INNER JOIN:-  (MULTIPLE STATEMENT TO DO THIS)
	-- The most frequently used and important of the joins is the INNER JOIN. They are also referred to as an EQUIJOIN.. 

			-- SELECT table1.column1, table2.column2... 
			-- FROM table1 
			-- INNER JOIN table2 
			-- ON table1.common_filed = table2.common_field;

SELECT *FROM EMP SELECT * FROM EMP_SAL;

SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP
INNER JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID;

-- ONLY REQURIMENT IS ONE COMMON FILED 
-- Anyone can be table1 or table2 or vice versa, could not be impact overhere
-- There is no new table this is the output of the joins.

	-- we can give a name to both TABLE insted of writing again & again  
SELECT E1.EID, E1.NAME, E1.CITY, E2.DOJ, E2.DEPT, E2.DESI, E2.SALARY
FROM EMP E1
INNER JOIN EMP_SAL E2
ON E1.EID = E2.EID;
	-- E1 & E2 are known as Table Alias
	-- Notice here we are not use AS function to giving table name 
	-- AS is used for LABLES

SELECT EMP.EID, NAME, CITY, DOJ, DEPT, DESI, SALARY
FROM EMP
INNER JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID;
	-- In the above statement we did'nt specify that from which table we need & SQL should pick up the which column
----------------------------------------------------------------------------

				-- LEFT JOIN:-
	-- The SQL Left Join returns all the values from the left table, 
	-- plus matched values from the right table or NULL in case of no matching. 
		
			-- SELECT table1.column1, table2.column2... 
			-- FROM table1 
			-- LEFT JOIN table2 
			-- ON table1.common_filed = table2.common_field;

SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP
LEFT JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID;
	-- All the record from the left and matching record from the right table
----------------------------------------------------------------------------

				-- RIGHT JOIN
	-- The SQL Right Join returns all the values from the right table, plus matched values from the left table or NULL in case of no matching. 

			-- SELECT table1.column1, table2.column2... 
			-- FROM table1 
			-- RIGHT JOIN table2 
			-- ON table1.common_filed = table2.common_field;

SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP
RIGHT JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID;

----------------------------------------------------------------------------

				-- FULL JOIN
	-- The SQL FULL JOIN combines the results of both left and right outer joins.
			-- SELECT table1.column1, table2.column2... 
			-- FROM table1 
			-- FULL JOIN table2 
			-- ON table1.common_filed = table2.common_field;


----------------------------------------------------------------------------

				-- CARTESIAN JOIN
		--   The CARTESIAN JOIN or CROSS JOIN returns the cartesian product of the sets of records from the two or more joined tables. 
		--   It produces a result set which is the number of rows in the first table multiplied by the number of rows in the second 
		--	 table if no WHERE clause is used along with CROSS JOIN.
		--   If WHERE clause is used with CROSS JOIN, it functions like an INNER JOIN.

			-- SELECT table1.column1, table2.column2... 
			-- FROM table1 
			-- CROSS JOIN table2 
			-- SELECT table1.column1, table2.column2... 
			-- FROM table1 
			-- CROSS JOIN table2 
			-- WHERE table1.common_filed = table2.common_field;


----------------------------------------------------------------------------

				-- SELF JOIN
-- The SQL SELF JOIN is used to join a table to itself, as if the table were two tables, temporarily renaming at least one table in the SQL statement.

			-- SELECT a.column_EID, b.column_EID... 
			-- FROM table1 a, table1 b
			-- WHERE a.common_filed = b.common_field;

			-- THERE IS NOTHING KNOWN AS SELF JOINS --
			-- When we compare the Table itself is known as SELF JOIN
			-- SELF Join is a conceptual it exist as a concept where as the other join are exist synthetically 
----------------------------------------------------------------------------
----------------------------------------------------------------------------
		-- FOR BETTER UNDERSTANDING CARTESIAN JOIN CREATNG A DATABASE NAME JOINS - TABLE1 = CJ1 & TABLE2 = CJ2

	CREATE DATABASE JOINS;

	USE JOINS;

	CREATE TABLE CJ1
	(RNO INT,
	NAME CHAR (4)
	);

	-- We have a requriment of changing the size of the column so again alteration,
ALTER TABLE CJ1
ALTER COLUMN NAME VARCHAR(20);

	--	INSERTING RECORDS 

	INSERT INTO CJ1 (RNO,NAME)
	VALUES (1, 'KAPIL');

	INSERT INTO CJ1 (RNO,NAME)
	VALUES (2, 'ROHAN');

	INSERT INTO CJ1 (RNO,NAME)
	VALUES (3, 'RAJAT');

	INSERT INTO CJ1 (RNO,NAME)
	VALUES (4, 'AMIT');

	INSERT INTO CJ1 (RNO,NAME)
	VALUES (5, 'MOHAN');

SELECT * FROM CJ1;

--------------------------

CREATE TABLE CJ2
	(RNO INT,
	MARKS INT
	);

		--	INSERTING RECORDS 

	INSERT INTO CJ2 (RNO,MARKS)
	VALUES (1, 90);

	INSERT INTO CJ2 (RNO,MARKS)
	VALUES (2, 95);

	INSERT INTO CJ2 (RNO,MARKS)
	VALUES (3, 80);

	INSERT INTO CJ2 (RNO,MARKS)
	VALUES (10, 90);

	INSERT INTO CJ2 (RNO,MARKS)
	VALUES (11, 90);

	UPDATE CJ2 SET MARKS = 79
	WHERE RNO =	10;

	UPDATE CJ2 SET MARKS = 94
	WHERE RNO =	11;

	SELECT * FROM CJ2;

--------------------------

	SELECT* FROM CJ1;
	SELECT * FROM CJ2;

	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	FULL JOIN CJ2
	ON CJ1.RNO = CJ2.RNO;

	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS, CJ2.RNO
	FROM CJ1
	FULL JOIN CJ2
	ON CJ1.RNO = CJ2.RNO;


	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	RIGHT JOIN CJ2
	ON CJ1.RNO = CJ2.RNO;


	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	LEFT JOIN CJ2
	ON CJ1.RNO = CJ2.RNO;


	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	INNER JOIN CJ2
	ON CJ1.RNO = CJ2.RNO;


	-- (IMP - QUESTION)

	-- QUESTION	- Relationship between CROSS & INNER JOIN 
	-- ANSWER	- CROSS JOIN + WHERE = INNER JOIN  
	-- Explained below:-
	-- If you use WHERE CLAUSE along with the CROSS JOIN it will act as a INNER JOIN

	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	CROSS JOIN CJ2;
	-- Here we had not specified the ON keyword 
	-- ON has o been used 

	-- If try to use get an error 
	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	CROSS JOIN CJ2
	WHERE CJ1.RNO = CJ2.RNO;
	-- Cross Join does not accept ON keyword

	-- However WHERE Clause 
	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	CROSS JOIN CJ2
	WHERE CJ1.RNO = CJ2.RNO;
	-- We will get a same output as Inner Join  

---------------------------------------------------------------------------
----------------------------------------------------------------------------

----------------------------------------------------------------------------
					----> SQL CLAUSES -3 <----  (SET -CLAUSES)
----------------------------------------------------------------------------

						-- UNION CLAUSE:-

		-- The SQL UNION clause/operator is used to combine the results of two or more SELECT statements 
		-- without returning any duplicate rows.
		-- To use UNION, each SELECT must have the same number of columns selected, the same number of column expressions, 
		-- the same data type, and have them in the same order but they do not have to be the same length.

				-- SELECT column1 [, column2 ] 
				-- FROM table1 [, table2 ]
				-- [WHERE condition] 
				-- UNION 
				-- SELECT column1 [, column2 ] 
				-- FROM table1 [, table2 ] 
				-- [WHERE condition]

----------------------------------------------------------------------------

					-- UNION ALL CLAUSE:-

		-- The SQL UNION ALL clause/operator is used to combine the results of two SELECT 
		-- statements including duplicate rows.
		-- The same rules that apply to UNION apply to the UNION ALL operator.

				-- SELECT column1 [, column2 ] 
				-- FROM table1 [, table2 ]
				-- [WHERE condition] 
				-- UNION ALL
				-- SELECT column1 [, column2 ] 
				-- FROM table1 [, table2 ] 
				-- [WHERE condition]


----------------------------------------------------------------------------

					-- INTERSECT CLAUSE:-

		-- The SQL INTERSECT clause/operator is used to combine two SELECT statements, but returns 
		-- rows only from the first SELECT statement that are identical to a row in the second SELECT 
		-- statement. This means INTERSECT returns only common rows returned by the two SELECT statements. 
		-- The same rules that apply to UNION apply to the INTERSECT operator.

				-- SELECT column1 [, column2 ] 
				-- FROM table1 [, table2 ]
				-- [WHERE condition] 
				-- INTERSECT
				-- SELECT column1 [, column2 ] 
				-- FROM table1 [, table2 ] 
				-- [WHERE condition]


----------------------------------------------------------------------------

					-- EXCEPT CLAUSE :-
		
		-- The SQL EXCEPT clause/operator is used to combine two SELECT statements and returns 
		-- rows from the first SELECT statement that are not returned by the second SELECT 
		-- statement. This means EXCEPT returns only rows which are not available in second SELECT statement. 
		-- The same rules that apply to UNION apply to the EXCEPT operator.
	
				-- SELECT column1 [, column2 ] 
				-- FROM table1 [, table2 ]
				-- [WHERE condition] 
				-- EXCEPT
				-- SELECT column1 [, column2 ] 
				-- FROM table1 [, table2 ] 
				-- [WHERE condition]

----------------------------------------------------------------------------
			-- IMPORTANT

	-- In the SET CLAUSES whenever you are uniting the two query the structure of the query should be the same.
		-- Structure means same number of column, same name of the column, same sequence of column and same data type.
			-- Number of rows does not make a difference

		-- There is no comparison between the JOINS & SET CALUSES 
				-- Joins is a concept which work with multiple TABLE 
				-- SET Clauses is a concept which work with multiple QUERY

--					A = { 1 2 3 4 5 }
--					B = { 4 5 6 7 8 9 }

--					AUB = { 1 2 3 4 5 6 7 8 9 } - UNION

--					AnB = { 4 5 } - INTERSECT

----------------------------------------------------------------------------
-- I have two seprate Query 

-- Query.1
	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	LEFT JOIN CJ2
	ON CJ1.RNO = CJ2.RNO;

-- Query.2
	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	RIGHT JOIN CJ2
	ON CJ1.RNO = CJ2.RNO;

-- SET CLAUSES ARE USED TO COMBINE TWO QUERY 

--					A = { 1 2 3 4 5 }
--					B = { 4 5 6 7 8 9 }

--					AUB = { 1 2 3 4 5 6 7 8 9 } - UNION

	-- If we execute above both Query together 
	-- We got output of first query and the output of the second query two seprate output

-- IF I WANT TO UNITE THE OUTPUT 
	-- Common record are appeling only once

	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	LEFT JOIN CJ2
	ON CJ1.RNO = CJ2.RNO
	UNION
	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	RIGHT JOIN CJ2
	ON CJ1.RNO = CJ2.RNO;

-- If we apply UNION ALL
	
	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	LEFT JOIN CJ2
	ON CJ1.RNO = CJ2.RNO
	UNION ALL
	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	RIGHT JOIN CJ2
	ON CJ1.RNO = CJ2.RNO;
	-- In case of UNION ALL it has simply offended the output of the second query wihout elimaniting the duplicate once 
	-- You can see the duplicate records there
----------------------------------------------------------------------------

--					A = { 1 2 3 4 5 }
--					B = { 4 5 6 7 8 9 }

--					AnB = { 4 5 } - INTERSECT

	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	LEFT JOIN CJ2
	ON CJ1.RNO = CJ2.RNO
	INTERSECT 
	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	RIGHT JOIN CJ2
	ON CJ1.RNO = CJ2.RNO;

	-- The common records between the two table records 

----------------------------------------------------------------------------
--					A = { 1 2 3 4 5 }
--					B = { 4 5 6 7 8 9 }

--					AEB = { 1 2 3 } - EXCEPT


	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	LEFT JOIN CJ2
	ON CJ1.RNO = CJ2.RNO
	EXCEPT 
	SELECT CJ1.RNO, CJ1.NAME, CJ2.MARKS
	FROM CJ1
	RIGHT JOIN CJ2
	ON CJ1.RNO = CJ2.RNO;

--	
--

	-- Query.1 EXCEPT Query.2
	-- All element in Table A of a which are not there in Table B 
	-- We are getting those record of firsty query which are not exists in the second query 
----------------------------------------------------------------------------
	-- EXAMPLE

SELECT EID, NAME, CITY FROM EMP WHERE CITY = 'NEW DELHI'
UNION
SELECT EID, NAME, CITY FROM EMP WHERE CITY = 'UTTAR PARDESH';
----------------------------------------------------------------------------

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 5 <--------------------------
----------------------------------------------------------------------------

	-- IN THE EMP TABLE DISPLAY : 
		
		-- 1 ) EID NAME CITY DOJ DEPT DESI SALARY OF THE DELHI EMPLOYEES	
		-- 2 ) DETAILS OF ALL THE EMPLOYEES WHOSE SALARY DETAILS ARE NOT AVAILABLE. 
		
	-- IN THE INVENTORY STRUCTURE DISPLAY :
	
		-- 1) PID, PDESC, CATEGORY, SNAME, SCITY
		-- 2) DISPLAY OID , ODATE , CNAME, CADDRESS, CPHONE, PDESC, PRICE,OQTY, AMT
----------------------------------------------------------------------------


-- SOME (DML) REQURIED

UPDATE EMP SET CITY = 'DELHI'
WHERE EID = 'E0006';

UPDATE EMP SET CITY = 'DELHI'
WHERE EID = 'E0001';

UPDATE EMP SET CITY = 'HARYANA'
WHERE EID = 'E0005';

-- Display status od DELHI EMPLOYEES

SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP
INNER JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID
WHERE CITY = 'NEW DELHI';

SELECT * FROM EMP;
SELECT * FROM EMP_SAL;

-------
--  THOSE RECORDS WHICH ARE IN THE EMP NOT IN THE EMP-SAL

SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP.DOB, EMP.PHONE, EMP.EMAIL, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP
LEFT JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID
EXCEPT
SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP.DOB, EMP.PHONE, EMP.EMAIL, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP
RIGHT JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID;

-------

------------+++++++++++++++++++++++---------


-->  ELECTRONICS Inventory Database:-


CREATE DATABASE ELECTRONICS_INVENTORY;


USE ELECTRONICS_INVENTORY;

	----> { TABLE 1 SUPPLIER } <----

CREATE TABLE SUPPLIER
(SID CHAR (5),
SNAME VARCHAR (20),
SADD VARCHAR (40),
SCITY VARCHAR (20),
SPHONE CHAR (20),
EMAIL VARCHAR (50)
);

SELECT * FROM SUPPLIER;

	-- Assinging the requried CONSTRAINT to the fields of the TABLE 1 SUPPLIER

ALTER TABLE SUPPLIER
ALTER COLUMN SID CHAR (5) NOT NULL;

ALTER TABLE SUPPLIER
ALTER COLUMN SNAME VARCHAR (25) NOT NULL;

ALTER TABLE SUPPLIER
ALTER COLUMN SADD VARCHAR (40) NOT NULL;

ALTER TABLE SUPPLIER
ADD CONSTRAINT S1 DEFAULT 'DELHI' FOR SCITY;

ALTER TABLE SUPPLIER 
ADD CONSTRAINT S2 UNIQUE (SPHONE);


	----> { TABLE 2 PRODUCT } <----

CREATE TABLE PRODUCT
(PID CHAR(5),
PDESC VARCHAR (20),
PRICE DECIMAL(20, 4),
CATEGORY VARCHAR(50),
SID CHAR (5)
);

SELECT * FROM PRODUCT;

	-- Assinging the requried CONSTRAINT to the fields of the TABLE 2 PRODUCT

ALTER TABLE PRODUCT 
ALTER COLUMN PID CHAR(5) NOT NULL;

ALTER TABLE PRODUCT 
ALTER COLUMN PDESC VARCHAR (80) NOT NULL;

ALTER TABLE PRODUCT 
ADD CONSTRAINT P1 CHECK (PRICE > 0);

ALTER TABLE PRODUCT 
ADD CONSTRAINT P2 CHECK (CATEGORY IN ('IT', 'HA', 'HC'));


	----> { TABLE 3 CUST } <----

CREATE TABLE CUST
(CID CHAR (5),
CNAME VARCHAR (25),
CADD VARCHAR (80),
CITY VARCHAR (20),
PHONE CHAR (15),
EMAIL VARCHAR (50),
DOB DATE
);

SELECT * FROM CUST;

select column_name, data_type 
from INFORMATION_SCHEMA.columns
where table_name='Cust'

	-- Assinging the requried CONSTRAINT to the fields of the TABLE 3 CUST 


ALTER TABLE CUST
ALTER COLUMN CID CHAR (5) NOT NULL;

ALTER TABLE CUST
ALTER COLUMN CNAME VARCHAR (25) NOT NULL;

------------------------

ALTER TABLE CUST
ALTER COLUMN CITY VARCHAR (20) NOT NULL;

ALTER TABLE CUST
ALTER COLUMN PHONE CHAR (10) NOT NULL;

ALTER TABLE CUST
ALTER COLUMN EMAIL VARCHAR (50) NOT NULL;

ALTER TABLE CUST
ADD CONSTRAINT C1 CHECK (DOB < '01-JAN-2000');


	----> { TABLE 4 ORDERS } <----

CREATE TABLE ORDERS
(OID CHAR(5),
ODATE DATE,
CID CHAR(5),
PID CHAR(5),
OQTY DECIMAL (20,4),
);

SELECT* FROM ORDERS;

	-- Assinging the requried CONSTRAINT to the fields of the TABLE 4 ORDERS 

ALTER TABLE ORDERS 
ALTER COLUMN OID CHAR (5) NOT NULL;

ALTER TABLE ORDERS 
ADD CONSTRAINT Q1 CHECK (OQTY >=1);


	----> { TABLE 5 STOCK } <----

CREATE TABLE STOCK 
(PID CHAR(5),
SQTY DECIMAL(15,4),
ROL DECIMAL(15,4),
MOQ DECIMAL(15,4),
);

SELECT * FROM STOCK;

	-- Assinging the requried CONSTRAINT to the fields of the TABLE 5 STOCK 

ALTER TABLE STOCK 
ADD CONSTRAINT ST1 CHECK (SQTY >=0);

ALTER TABLE STOCK 
ADD CONSTRAINT ST2 CHECK (ROL >=0);

ALTER TABLE STOCK 
ADD CONSTRAINT ST3 CHECK (MOQ >=5);

---------------------------------------------------------

	-- ADD PRIMARY KEY AND FORIGN KEY TO THE TABLES --

ALTER TABLE SUPPLIER 
ADD CONSTRAINT S3 PRIMARY KEY (SID);

---------

ALTER TABLE PRODUCT
ADD CONSTRAINT P3 PRIMARY KEY (PID);

ALTER TABLE PRODUCT
ADD CONSTRAINT P4FK FOREIGN KEY(SID) REFERENCES SUPPLIER (SID); 

---------

ALTER TABLE CUST
ADD CONSTRAINT C2 PRIMARY KEY (CID);

---------

ALTER TABLE ORDERS
ADD CONSTRAINT O2 PRIMARY KEY (OID);

ALTER TABLE ORDERS 
ADD CONSTRAINT O3FK FOREIGN KEY(CID) REFERENCES CUST (CID); 

ALTER TABLE ORDERS 
ADD CONSTRAINT O4FK FOREIGN KEY(PID) REFERENCES PRODUCT (PID); 

---------

ALTER TABLE STOCK
ADD CONSTRAINT ST4FK FOREIGN KEY(PID) REFERENCES PRODUCT (PID); 

---------------------------------------------------------
select column_name, data_type 
from INFORMATION_SCHEMA.columns
where table_name='PRODUCT'

select column_name, data_type 
from INFORMATION_SCHEMA.columns
where table_name='ORDERS'

select column_name, data_type 
from INFORMATION_SCHEMA.columns
where table_name='STOCK'

select column_name, data_type 
from INFORMATION_SCHEMA.columns
where table_name='CUST'

select column_name, data_type 
from INFORMATION_SCHEMA.columns
where table_name='SUPPLIER'

---------- INSERTING THE VALUES TO THE FILEDS IN THE TABLE ----------

	--  TABLE 1 SUPPLIER DETAILS  --

SELECT * FROM SUPPLIER; 

INSERT INTO SUPPLIER (SID, SNAME, SADD, SCITY ,SPHONE, EMAIL)
VALUES ('S0001', 'LENOVO STORE', 'SECTOR 13, DWARKA', 'DELHI', '9123456789','customer.service@gmail.com');

INSERT INTO SUPPLIER (SID, SNAME, SADD, SCITY ,SPHONE, EMAIL)
VALUES ('S0002', 'MEDICARE', '204-tulip lemon', 'GURUGRAM', '9234567891','medicon@gmail.com');

INSERT INTO SUPPLIER (SID, SNAME, SADD, SCITY ,SPHONE, EMAIL)
VALUES ('S0003', 'RETAIL SHOPPERS', '74 store khan market', 'DELHI', '9345678912','recontact@gmail.com');

INSERT INTO SUPPLIER (SID, SNAME, SADD, SCITY ,SPHONE, EMAIL)
VALUES ('S0004', 'IT PICKUP', '23 sunrise socity', 'GURUGRAM', '9567891244', 'picingss@yahoo.com');

INSERT INTO SUPPLIER (SID, SNAME, SADD, SCITY ,SPHONE, EMAIL)
VALUES ('S0005', 'HOME FINISHER', 'CEMENT HOUSE, 121, MAHARSHI KARVE ROAD', 'MUMBAI', '9567891234','uniocon@gmail.com');

INSERT INTO SUPPLIER (SID, SNAME, SADD, SCITY ,SPHONE, EMAIL)
VALUES ('S0006', 'START NOWS', '13011 SW industrial area, okhla', 'DELHI', '9678912345','biliga@yahoo.com');

INSERT INTO SUPPLIER (SID, SNAME, SADD, SCITY ,SPHONE, EMAIL)
VALUES ('S0007', 'ARTENGO KELN', 'Villeneuve dAscq, sec 6', 'GREATER NOIDA', '9789123456','newrt123@gmail.com');

INSERT INTO SUPPLIER (SID, SNAME, SADD, SCITY ,SPHONE, EMAIL)
VALUES ('S0008', 'HP WORLD', 'D4 Boulevard ', 'GURUGRAM', '9891234567','qwert34@yahoo.com');

INSERT INTO SUPPLIER (SID, SNAME, SADD, SCITY ,SPHONE, EMAIL)
VALUES ('S0009', 'DELL SERVIES', 'NO 502, SMR VINAY ESTATE, KALYAN NAGAR', 'BANGALORE', '9912345678','47rule@gmail.com');

INSERT INTO SUPPLIER (SID, SNAME, SADD, SCITY ,SPHONE, EMAIL)
VALUES ('S0010', 'ACER REPAIR', '4 Professeur Langevin', 'BANGALORE', '9991234567','74mixin@gmail.com');

SELECT * FROM SUPPLIER; 


	--  TABLE 2 PRODUCT DETAILS  --


SELECT * FROM PRODUCT;

INSERT INTO PRODUCT (PID, PDESC, PRICE, CATEGORY, SID)
VALUES ('P0001', 'LAPTOP CHARGER & CABLES', 4499, 'IT', 'S0001');

INSERT INTO PRODUCT (PID, PDESC, PRICE, CATEGORY, SID)
VALUES ('P0002', 'MIXER GRINDER - PROCESSOR', 2599, 'HA', 'S0002');

INSERT INTO PRODUCT (PID, PDESC, PRICE, CATEGORY, SID)
VALUES ('P0003', 'MOBILE PHONE & ACCESOCRIES', 9999, 'HC', 'S0003');

INSERT INTO PRODUCT (PID, PDESC, PRICE, CATEGORY, SID)
VALUES ('P0004', 'STREMMER', 2549, 'HA', 'S0004');

INSERT INTO PRODUCT (PID, PDESC, PRICE, CATEGORY, SID)
VALUES ('P0005', 'WIRELESS ROUTER', 1599, 'IT', 'S0005');

INSERT INTO PRODUCT (PID, PDESC, PRICE, CATEGORY, SID)
VALUES ('P0006', 'MONITOR SCREEN', 11999, 'IT', 'S0006');

INSERT INTO PRODUCT (PID, PDESC, PRICE, CATEGORY, SID)
VALUES ('P0007', 'KEYOARD', 2499, 'IT', 'S0007');

INSERT INTO PRODUCT (PID, PDESC, PRICE, CATEGORY, SID)
VALUES ('P0008', 'FIFA Pro F900 Green', 1999, 'HC', 'S0008');

INSERT INTO PRODUCT (PID, PDESC, PRICE, CATEGORY, SID)
VALUES ('P0009', 'EXAHUST FAN', 3499, 'HA', 'S0009');

INSERT INTO PRODUCT (PID, PDESC, PRICE, CATEGORY, SID)
VALUES ('P0010', 'HARD DISK PORTABLE - 2TB', 5999, 'IT', 'S0010');

SELECT * FROM PRODUCT;


	--  TABLE 3 CUST DETAILS  --

SELECT * FROM CUST;

INSERT INTO CUST (CID,CNAME, CADD, CITY, PHONE, EMAIL, DOB)
VALUES ('C0001','NITIN CHAUHAN', 'H/NO. 8A, KHATU SHYAM ENCLAVE, SEC-16A, GREATER NOIDA WEST', 'GREATER NOIDA', 8802435219, 'nitinchauhan1391@gmail.com', '1991-11-13');

INSERT INTO CUST
VALUES ('C0002','YOGWATI SINGH', 'W-12, CANAL COLONY, OKHLA', 'NEW DELHI', 9988776655, 'dopetravellers@gmail.com', '1991-11-13');

INSERT INTO CUST
VALUES ('C0003','RAM KRISHAN', '24 - BB STREET', 'GURUGRAM', 9977665544, 'ramchran@gmail.com', '1992-05-02');

INSERT INTO CUST
VALUES ('C0004','AARUSH SHARMA', 'F32 TREE APARTMENT', 'BANGALORE', 9966554433, 'imaarush@gmail.com', '1997-03-23');

INSERT INTO CUST
VALUES ('C0005','AMAN SINGH', '123, KAROL BAGH', 'NEW DELHI', 9955443322, 'amanji@gmail.com', '1994-04-14');

INSERT INTO CUST
VALUES ('C0006','SRASWATI SINGH', '8B, BANGLOW ROAD', 'NEW DELHI', 9944332211, 'sars112@gmail.com', '1992-08-21');

INSERT INTO CUST
VALUES ('C0007','YOGESH KUMAR', 'HNO. 47, TULIP ORANGE', 'GURUGRAM', 9933221100, 'yog1991@gmail.com', '1996-09-25');

INSERT INTO CUST
VALUES ('C0008','ANUVENDER KUMAR', '204, EAST OF HEIGHTS', 'GREATER NOIDA', 9922110099, 'tring654@gmail.com', '1998-07-12');

INSERT INTO CUST
VALUES ('C0009','DEEPAK RANA', '15-GTB ROAD, GUDGES APARTMENT', 'BANGALORE', 9911009988, 'imlive@gmail.com', '1999-08-16');

INSERT INTO CUST
VALUES ('C0010','KOMAL SHARMA', 'B-123, SEC 30, SUNRISE APARTMENT', 'GURUGRAM', 9900998877, 'meetagn@gmail.com', '1989-01-15');

SELECT * FROM CUST;

	--  TABLE 4 ORDERS DETAILS  --

SELECT * FROM ORDERS;

INSERT INTO ORDERS (OID, ODATE, CID, PID, OQTY)
VALUES ( 'O0001', '15-JULY-2018', 'C0005', 'P0010', 1 );

INSERT INTO ORDERS
VALUES ( 'O0002', '02-AUG-2017', 'C0005', 'P0008', 4 );

INSERT INTO ORDERS 
VALUES ( 'O0003', '05-JAN-2016', 'C0005', 'P0007', 2 );

INSERT INTO ORDERS 
VALUES ( 'O0004', '07-JUNE-1998', 'C0005', 'P0003', 6 );

INSERT INTO ORDERS 
VALUES ( 'O0005', '10-MAR-2015', 'C0005', 'P0005', 7 );

SELECT * FROM ORDERS;

	--  TABLE 5 STOCK DETAILS  --

SELECT * FROM STOCK;

-- SQTY (Stock Quantity)
-- ROL (Rate on Line)
-- MOQ (Minimum Order Quantity)

INSERT INTO STOCK (PID, SQTY, ROL, MOQ)
VALUES ('P0005', 3,4,8);

INSERT INTO STOCK 
VALUES ('P0007', 2,5,20);

INSERT INTO STOCK 
VALUES ('P0008', 2,1,8);

SELECT * FROM STOCK;

---------------------------------------------------------
	--  ASSIGNMENT QUERY  --

SELECT PID, PDESC, CATEGORY, SNAME, SCITY
FROM SUPPLIER
INNER JOIN
ON SUPPLIER.SID = PRODUCT.SID;
--GETTING ERROR

---------------------------------------------------------

SELECT OID,ODATE,CNAME,CADD,PHONE,PDESC,PRICE,OQTY,PRICE*OQTY AS 'AMT'
FROM ORDERS
INNER JOIN CUST
ON ORDERS.CID=CUST.CID
INNER JOIN PRODUCT
ON ORDERS.PID=PRODUCT.PID
INNER JOIN SUPPLIER
ON SUPPLIER.SID=PRODUCT.SID
ORDER BY ODATE;

----------------------------------------------------------------------------
----------------------------------------------------------------------------
						----> SQL INDEXES <----  
----------------------------------------------------------------------------
-- Indexes are special lookup tables that the database search engine can use to speed up data retrieval.

-- Indexes is faster the data retrival, but it's slows down the data manuplation(DDM)

-- An index helps speed up SELECT queries and WHERE clauses, but it slows down data input,
-- with UPDATE and INSERT statements. Indexes can be created or dropped with no effect on the data.

--	The CREATE INDEX Command:
--		CREATE INDEX index_EID ON table_EID (column_EID);

-- we can create as many index we want 
-- Do not create unwanted index 

SELECT * FROM EMP
WHERE CITY = 'NEW DELHI';

CREATE INDEX EMPI1 ON EMP (CITY);
-- A paticular INDEX will be used only when we are feaching the data on the basis of their filed on which the INDEX has been created.

SELECT * FROM EMP 
WHERE ADDR = 'OKHLA';

CREATE INDEX EMPI2 ON EMP (ADDR);

-- Composite Indexes:
--	 Composite index is an index which is based on more than one filed .
--		CREATE INDEX index_EID on table_EID (column1, column2);

CREATE INDEX EMPI3 ON EMP (ADDR,CITY);


-- Implicit Indexes: Implicit indexes are indexes that are automatically created by the database server when an object is created. 
-- Indexes are automatically created for primarykey constraints and unique constraints.


-- DROP INDEX Command:
--		 DROP INDEX index_EID ON table_EID;

DROP INDEX EMPI1 ON EMP;
-- Droping the index will never impact on the data because while we are dropping the index, we are simpiliy removing the list of index



-- IMPLICIT - AUTOMATICALLY CREATED - PRIMARY KEY / UNIQUE 
-- EXPLICIT - WE CREATE

-- NON CLUSTERED 
-- CLUSTERED

CREATE CLUSTERED INDEX EMPI5 ON EMP (CITY);
-- will get an eror because when we apply a PRIMARY KEY Constraint  its autogenerated
-- Their is a less probability of creating a Cluster Index in comprasion to a Normal Index

----------------------------------------------------------------------------
						----> SQL VIEWS <----  
----------------------------------------------------------------------------

-- It's a different way looking at the table 
-- Views are the virtual table
	-- What is virtual table?
	-- Virtual table such a table. it does not have any rows & columns is known as virtual table

-- A view is nothing more than a SQL statement that is stored in the database with an associated ID.

-- A view can contain all rows of a table or select rows from a table. A view can be created from one or many 
-- tables which depends on the written SQL query to create a view.

-- Views which are kind of virtual tables, allow users to do the following:

-- Structure data in a way that users or classes of users find natural or intuitive. 
-- Restrict access to the data such that a user can see and (sometimes) modify exactly what they need and no more. 
-- Summarize data from various tables which can be used to generate reports.



-- Creating a view name DEMOV1:
CREATE VIEW DEMOV1
AS
SELECT *FROM EMP
WHERE CITY = 'NEW DELHI';

SELECT *FROM EMP;

-- select a view 
SELECT *FROM DEMOV1;

-- inserting new values to the EMP table:
INSERT INTO EMP
VALUES ('E0011', 'VALAB RANA', 'HNO 90, POCKET 1, RAJENDER NAGAR', 'NEW DELHI', '25-MAY-1989', '70113350432', 'VALABUI@GMAIL.COM');

-- Deleting the newly added record from the table EMP
DELETE FROM EMP WHERE EID = 'E0011';
-- if check found it deleted from both EMP & VIEW(DEMOV1)
	-- VIEW is the virtual table

-- inserting new values to the VIEW table:
INSERT INTO DEMOV1
VALUES ('E0011', 'VALAB RANA', 'HNO 90, POCKET 1, RAJENDER NAGAR', 'NEW DELHI', '25-MAY-1989', '70113350432', 'VALABUI@GMAIL.COM');

-- Deleting the newly added record from the table
DELETE FROM DEMOV1 WHERE EID = 'E0011';

-- inserting new values to the VIEW table NEW DELHI TO HARYANA:
INSERT INTO DEMOV1
VALUES ('E0011', 'VALAB RANA', 'HNO 90, POCKET 1, RAJENDER NAGAR', 'HARYANA', '25-MAY-1989', '70113350432', 'VALABUI@GMAIL.COM');
	-- we able to insert record 

-- QUESTION 
--	 How it is happening when the view has been created only for the NEW DELHI employes, 
--	 How are we able to insert the details of HARYANA employes using the view?

--	ANSWER
	-- This is because while creating the view whatever the condition we have written while the creation of the view this condition will only be used 
	-- This condition will only be checcked whenever we are featching the data from the view and not when we are doing the data manuplation using the view

------------

		-- CREATE VIEW view_EID AS
		-- (SELECT column1, column2..... 
		-- FROM table_EID
		-- WHERE [condition]
		-- );

		-- The WITH CHECK OPTION:
		-- The WITH CHECK OPTION is a CREATE VIEW statement option. The purpose of the WITH
		-- CHECK OPTION is to ensure that all UPDATE and INSERTs satisfy the condition(s) in the view definition.

		-- CREATE VIEW view_EID AS
		-- SELECT column1, column2..... 
		-- FROM table_EID
		-- WHERE [condition]
		-- WITH CHECK OPTION
		-- ;

-- Reather than typing a big big query again & again we can create a VIEW

CREATE VIEW DEMOV2
AS
	SELECT EID, NAME, CITY, PHONE,EMAIL, DOB
	FROM EMP;

SELECT * FROM DEMOV2;

CREATE VIEW DEMOVSAL
AS
	SELECT EMP.EID, NAME, CITY , DOJ, DEPT ,DESI, SALARY AS 'BASIC', SALARY * .15 AS 'HRA', SALARY *.09 AS'PF'
	FROM EMP
	INNER JOIN EMP_SAL
	ON EMP.EID = EMP_SAL.EID;

SELECT * FROM DEMOVSAL;

-- 			Updating a Views:

-- 			A view can be updated under certain conditions:
-- 			  The SELECT clause may not contain the keyword DISTINCT.
-- 			  The SELECT clause may not contain summary functions.
-- 			  The SELECT clause may not contain set operators.
-- 			  The FROM clause may not contain multiple tables.
-- 			  The query may not contain GROUP BY or HAVING.
-- 			  Calculated columns may not be updated.
-- 			  All NOT NULL columns from the base table must be included in the view in
-- 			order for the INSERT query to function.
-- 			  The SELECT clause may not contain an ORDER BY clause.

SELECT DISTINCT CITY FROM EMP;
-- we can not do data insertion if we creat a view

SELECT COUNT(EID) AS 'NO OF MEMBERS' FROM EMP;
-- we cannot do data manuplation on the view

SELECT DEPT, SUM(SALARY) AS 'TC'
FROM EMP_SAL
GROUP BY DEPT;
-- we can not do data insertion if we creat a view


CREATE VIEW DEMOV5
AS 
	SELECT * FROM EMP_SAL
	WHERE DEPT = 'HR'
	ORDER BY SALARY DESC;
-- we will not be able to create a view with ORDER BY


CREATE VIEW DEMOV5
AS 
	SELECT * FROM EMP_SAL
	WHERE DEPT = 'HR';
-- we will be able to create a view 

SELECT * FROM DEMOV5
ORDER BY SALARY DESC;
-- while EXECUTING a view i can use the order by 

-- this were the few rules regarding the view

--					Dropping Views
			
				DROP VIEW view_EID;

----------------------------------------------------------------------------
				 ----> SQL HAVING CLAUSE <----  
----------------------------------------------------------------------------

-- The HAVING clause enables we to specify conditions that filter which group results appear in the final results
-- The WHERE clause places conditions on the selected columns, whereas the HAVING clause places conditions 
-- on groups created by the GROUP BY clause

-- The following is the position of the HAVING clause in a query :

					SELECT
					FROM 
					WHERE 
					GROUP BY 
					HAVING 
					ORDER BY

-- The HAVING clause must follow the GROUP BY clause in a query and must also precede the ORDER BY clause if used. 
-- The following is the syntax of the SELECT statement, including the HAVING clause:

					SELECT column1, column2 
					FROM table1, table2 
					WHERE [ conditions ] 
					GROUP BY column1, column2 
					HAVING [ conditions ] 
					ORDER BY column1, column2


----------------------------------------------------------------------------

--			QUESTION TO THINK...?

-- 		Create a View for the below queries:
		
-- 		From the employee salary table, we need to see the total salary as  TOTAL COST  for each 
-- 		department arranged in the descending order of total salary .
		
-- 		Also just show only those departments where  TOTAL COST  is greater than 50000.

--			ANSWER

--		WE CANNOT USE ORDER BY WHILE CREATION OF THE VIEW THATs THE REASON

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 6 <--------------------------
----------------------------------------------------------------------------

-- 			1) CREATE A VIEW EMP_SAL_DETAILS TO GET EID NAME DOJ DEPT DESI SALARY 
-- 				AS BASIC. ALSO CALCULATE HRA (15% OF BASIC), PF (9% OF BASIC), 
-- 				NET(BASIC+HRA+PF), GROSS(NET-PF).
-- 			2) CREATE A VIEW TO DISPLAY EID,NAME, DOJ, DESI, DEPT OF ALL THE 
-- 				MANAGERS JOINED IN 2019.

-- 			3) CREATE A VIEW TO HOW MANY TEAM MEMBERS ARE THERE IN EACH 
-- 				DEPARTMENTS IN EACH CITY, ALONG WITH THERE TOTAL & AVERAGE SALARY.

-- 			4) IN THE INVENTORY STRUCTURE GENERATE A VIEW BILL. IT SHOULD DISPLAY
-- 				OID,ODATE,CNAME,ADDRESS,PHONE,PDESC, PRICE, OQTY, AMOUNT
----------------------------------------------------------------------------
					SELECT * FROM EMP;
					SELECT * FROM EMP_SAL;


-- 			1) CREATE A VIEW EMP_SAL_DETAILS TO GET EID NAME DOJ DEPT DESI SALARY 
-- 				AS BASIC. ALSO CALCULATE HRA (15% OF BASIC), PF (9% OF BASIC), 
-- 				NET(BASIC+HRA+PF), GROSS(NET-PF).

CREATE VIEW VEMP1
AS
	SELECT EMP.EID, NAME, DOJ, DEPT, DESI, SALARY AS 'BASIC',
			SALARY * .15  AS 'HRA', 
			SALARY * .09  AS 'PF',
			SALARY + 0.15 * SALARY + 0.09 * SALARY AS 'NET',
			(SALARY + 0.15 * SALARY + 0.09 * SALARY) - 0.09 * SALARY AS GROSS
	FROM EMP
	INNER JOIN EMP_SAL 
	ON EMP.EID = EMP_SAL.EID;
					
SELECT * FROM VEMP1;	

----------------------------------------------------------------------------

-- 			2) CREATE A VIEW TO DISPLAY EID,NAME, DOJ, DESI, DEPT OF ALL THE 
-- 				MANAGERS JOINED IN 1995.

CREATE VIEW VEMP2
AS
	SELECT EMP.EID,NAME, DOJ, DESI, DEPT
		FROM EMP 
		INNER JOIN EMP_SAL 
		ON EMP.EID = EMP_SAL.EID
			WHERE 
				DOJ BETWEEN '1995-01-01' AND '1995-12-31'
					AND DESI = 'MANAGER';

					
SELECT * FROM VEMP2;	

----------------------------------------------------------------------------

-- 			3) CREATE A VIEW TO HOW MANY TEAM MEMBERS ARE THERE IN EACH 
-- 				DEPARTMENTS IN EACH CITY, ALONG WITH THERE TOTAL & AVERAGE SALARY.

CREATE VIEW VEMP3
AS
	SELECT 
	DEPT AS Department,
    CITY AS City,
    COUNT(*) AS TeamMembers,
    SUM(SALARY) AS TotalSalary,
    AVG(SALARY) AS AverageSalary
FROM EMP
INNER JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID
GROUP BY DEPT, CITY;

SELECT * FROM VEMP3;

----------------------------------------------------------------------------
USE ELECTRONICS_INVENTORY;

	
					SELECT * FROM SUPPLIER;

					SELECT * FROM PRODUCT; 

					SELECT * FROM CUST;

					SELECT * FROM ORDERS;

					SELECT * FROM STOCK;

-- 			4) IN THE INVENTORY STRUCTURE GENERATE A VIEW BILL. IT SHOULD DISPLAY
-- 				OID,ODATE,CNAME,ADDRESS,PHONE,PDESC, PRICE, OQTY, AMOUNT

CREATE VIEW Bill 
AS
SELECT
    ORDERS.OID,
    ORDERS.ODATE,
	ORDERS.OQTY,
    CUST.CNAME,
    CUST.CADD,
    CUST.PHONE,
    PRODUCT.PDESC,
    PRODUCT.PRICE,
	(PRODUCT.PRICE * ORDERS.OQTY) AS AMOUNT
FROM
    ORDERS
    INNER JOIN CUST ON ORDERS.CID = CUST.CID
    INNER JOIN PRODUCT ON (ORDERS.CID = CUST.CID AND ORDERS.PID = PRODUCT .PID);

SELECT * FROM BILL;
 


----------------------------------------------------------------------------
----------------------------------------------------------------------------
--								SQL FUNCTIONS:-
----------------------------------------------------------------------------
	
--		 COUNT Function - The SQL Server COUNT aggregate function is used to count the number of rows in a database table. 
			
			SELECT COUNT(*) FROM EMP_SAL;

			SELECT COUNT(SALARY) FROM EMP_SAL;

--		 MAX Function - The SQL Server MAX aggregate function allows to select the highest (maximum) value for a certain column. 
	
			SELECT MAX(SALARY)
			FROM EMP_SAL;

--		 MIN Function - The SQL Server MIN aggregate function allows to select the lowest (minimum) value for a certain column. 

			SELECT MIN(SALARY)
			FROM EMP_SAL;

--		 AVG Function - The SQL Server AVG aggregate function selects the average value for certain table column. 

			SELECT AVG(SALARY)
			FROM EMP_SAL;
	
--		 SUM Function - The SQL Server SUM aggregate function allows selecting the total for a numeric column. 
	
			SELECT MAX(SALARY), MIN(SALARY), SUM(SALARY), AVG(SALARY)
			FROM EMP_SAL;

--		 SQRT Function - This is used to generate a square root of a given number. 

			SELECT SQRT(25);

--		 RAND Function - This is used to generate a random number using SQL command. 

			SELECT RAND();

--		 CONCAT Function - This is used to concatenate multiple parameters to a single parameter. 
	
			SELECT CONCAT('HELLO ', 'WORLD');

--		 RANK Function - This is used to assign the rank to each row 
	
			SELECT * FROM STU_MARKS;
	
--		 select RANK() over (ORDER BY MARKS DESC) 'POSITION', * from STU_MARKS;
	
			SELECT RNO, NAME, MARKS, 
			RANK() OVER (ORDER BY MARKS DESC) AS 'POSI'
			FROM STU_MARKS;
			-- in case of RANK two people are on the same rank ranking, The next rank will be skipped

--		 DENSE_RANK Function - This is used to assign the rank to each row without skipping the rank

			SELECT RNO, NAME, MARKS, 
			RANK() OVER (ORDER BY MARKS DESC) AS 'POSI',
			DENSE_RANK() OVER (ORDER BY MARKS DESC) AS 'POSI2'
			FROM STU_MARKS;
			-- However in case of DENSE_RANK two people are on the same rank ranking, The next rank will not be skipped
			-- It will be in the continuation 

--		 select DENSE_RANK() over (ORDER BY MARKS DESC) 'POSITION', * from STU_MARKS;
	
			SELECT RNO, NAME, MARKS, 
			RANK() OVER (ORDER BY MARKS DESC) AS 'POSI',
			DENSE_RANK() OVER (ORDER BY MARKS DESC) AS 'POSI2',
			ROW_NUMBER() OVER (ORDER BY MARKS DESC) AS 'POSI3'
			FROM STU_MARKS;

--		 ROW_NUMBER Function - This is used to add the row no to each row.
			
			
			SELECT RNO, NAME, MARKS, 
			RANK() OVER (ORDER BY MARKS DESC) AS 'POSI',
			DENSE_RANK() OVER (ORDER BY MARKS DESC) AS 'POSI2',
			ROW_NUMBER() OVER (ORDER BY MARKS DESC) AS 'POSI3'
			FROM STU_MARKS;
			-- In ROW_NUMBER it is arranging the data on the basis of the specified field and then simply giving the row number.
			-- In this case the two people on the same marks will be on differnt positions.

--		 select row_number() over (ORDER BY MARKS DESC) 'ROWNO', * from STU_MARKS;

----------------------------------------------------------------------------
--								SQL STRING FUNCTIONS :-
----------------------------------------------------------------------------


--		 ASCII() Ascii code value will come as output for a character expression.. 
			-- ASCII value is  
		SELECT ASCII ('A');

--		 CHAR() Character will come as output for given Ascii code or integer. 

			--  The reverse of ASCII is CHAR
			-- it wll give you the numeric equivalent of the respective character 
		SELECT ASCII ('A'), CHAR(65);

--		 CHARINDEX() Starting position for given search expression will come as output in a given string expression. 
				EX: Select CHARINDEX('G', 'KING')

		SELECT CHARINDEX ('L', 'WELCOME');
		
--		 LEFT() Left part of the given string till the specified number of characters

		SELECT LEFT ('WELCOME', 3); 

--		 RIGHT() Right part of the given string till the specified number of characters.
		
		SELECT RIGHT ('WELCOME', 4); 

--		LEN() Number of characters will come as output for a given string expression

		SELECT LEN ('WELCOME'); 

--		LOWER() Lowercase string will come as output for a given string data. 

		SELECT LOWER('WELCOME');

--		UPPER() Uppercase string will come as output for a given string data.

		SELECT UPPER('welcome');

--		SUBSTRING() Part of a string based on the start position value and length value. 
				Ex: Select SUBSTRING ('WORLD', 1,3)
		
		SELECT SUBSTRING('WELCOME', 4,3);
		--starting from the fourth position, I need three characters

--		REPLACE() String expression will come as output for a given string data after replacing all occurrences of specified character with specified character. 
				Ex: Select REPLACE('INDIA', 'I', 'K')

		SELECT REPLACE('WELCOME','E','A');

--		REVERSE() Reverse string expression will come as output for a given string data

		SELECT REVERSE('WELCOME');		

--		STUFF() String expression will come as output for a given string data after replacing from starting character till the specified length with specified character. 
				Ex: Select STUFF('ABCDEFGH', 2,4,'IJK') 

		SELECT STUFF('ABCDEFGHIJ', 3,6, 'XYZ');
----------------------------------------------------------------------------

-- EXAMPLE (dont have data will get an error)
SELECT EID, NAME, CONTACT(ADDRESS1,ADDRESS2, CITY) AS 'ADDRESS',
FROM EMP; 
-- there you find no space 

SELECT EID, NAME, CONTACT(ADDRESS1,' ',ADDRESS2,' ', CITY) AS 'ADDRESS',
FROM EMP; 
-- if you find the space between the two character so you can concatnate the space like this

--assuming if youy want to display the address in the UPPER case 
SELECT EID, NAME, UPPER (CONTACT(ADDRESS1,' ',ADDRESS2,' ', CITY)) AS 'ADDRESS',
FROM EMP; 

-- will get the first character of the name 
SELECT EID, NAME, UPPER (CONTACT(ADDRESS1,' ',ADDRESS2,' ', CITY)) AS 'ADDRESS',
LEFT (NAME,1) AS 'INITIAL',
FROM EMP; 

-- to find the position of the space in the employee NAME
SELECT EID, NAME, UPPER (CONTACT(ADDRESS1,' ',ADDRESS2,' ', CITY)) AS 'ADDRESS',
LEFT (NAME,1) AS 'INITIAL', CHARINDEX(' ', NAME) AS 'S',
FROM EMP; 
-- in the name Ramesh Gupta the position of the space is at 7

-- lets try to extract the first name 
SELECT EID, NAME, UPPER (CONTACT(ADDRESS1,' ',ADDRESS2,' ', CITY)) AS 'ADDRESS',
LEFT (NAME,1) AS 'INITIAL', CHARINDEX(' ', NAME) AS 'S',
LEFT (NAME,1), CHARINDEX(' ', NAME) AS 'FNAME',
FROM EMP; 

-- Now we want to get the last name 
SELECT EID, NAME, UPPER (CONTACT(ADDRESS1,' ',ADDRESS2,' ', CITY)) AS 'ADDRESS',
LEFT (NAME,1) AS 'INITIAL', CHARINDEX(' ', NAME) AS 'S',
LEFT (NAME,1), CHARINDEX(' ', NAME) AS 'FNAME',
RIGHT (NAME,1), CHARINDEX(' ', NAME) AS 'LNAME',
FROM EMP; 
-- we will not get the correct output because of the name length 

-- to get the length of the name 
SELECT EID, NAME, UPPER (CONTACT(ADDRESS1,' ',ADDRESS2,' ', CITY)) AS 'ADDRESS'
LEFT (NAME,1) AS 'INITIAL', CHARINDEX(' ', NAME) AS 'S', LEN(NAME) AS 'L',
LEFT (NAME, CHARINDEX(' ', NAME) AS 'FNAME',
RIGHT (NAME, LEN(NAME)-CHARINDEX(' ', NAME)) AS 'LNAME',
FROM EMP; 

-- i want to genrate a coperate email_id, 
-- which should contain then first character of the first name the last followed by the last three digit of the employee_ID
-- then followed by the @outlook.com 

SELECT EID, NAME, UPPER (CONTACT(ADDRESS1,' ',ADDRESS2,' ', CITY)) AS 'ADDRESS',
LEFT (NAME,1) AS 'INITIAL', CHARINDEX(' ', NAME) AS 'S', LEN(NAME) AS 'L',
LEFT (NAME, CHARINDEX(' ', NAME) AS 'FNAME',
RIGHT (NAME, LEN(NAME)-CHARINDEX(' ', NAME)) AS 'LNAME',
CONCAT(LEFT(NAME,1), RIGHT (NAME, LEN(NAME)-CHARINDEX(' ', NAME)), RIGHT (EID,3), '@OUTLOOK.COM') AS 'CROPMAIN' 
FROM EMP; 

-- IF YOU WNAT THIS IN UPPER CASE

SELECT EID, NAME, UPPER (CONTACT(ADDRESS1,' ',ADDRESS2,' ', CITY)) AS 'ADDRESS',
LEFT (NAME,1) AS 'INITIAL', CHARINDEX(' ', NAME) AS 'S', LEN(NAME) AS 'L',
LEFT (NAME, CHARINDEX(' ', NAME) AS 'FNAME',
RIGHT (NAME, LEN(NAME)-CHARINDEX(' ', NAME)) AS 'LNAME',
UPPER (CONCAT(LEFT(NAME,1), RIGHT (NAME, LEN(NAME)-CHARINDEX(' ', NAME)), RIGHT (EID,3), '@OUTLOOK.COM')) AS 'CROPMAIN' 
FROM EMP; 

-- In the above can observe we using the function in a nested manner one function under another. 
	-- In the real time scenario, these function are used in a nested manner.
	

----------------------------------------------------------------------------
--								SQL DATE FUNCTIONS :-
----------------------------------------------------------------------------
--								SQL DATE FUNCTIONS

--		Below are the commonly used DATE Functions:

--		FUNCTION:					SYNTAX:
	
--		GETDATE						GETDATE()
--		DATEADD						DATEADD (datepart , number , date )
--		DATEDIFF					DATEDIFF ( datepart , startdate , enddate )
--		DAY							DAY(DATE)
--		MONTH						MONTH(DATE)
--		YEAR						YEAR(DATE)
--		DATEPART					DATEPART(datepart, datecolumnEID)
--		CONVERT						CONVERT(datatype, expression, style)
--		FORMAT						FORMAT ( getdate(), 'D') -> Wednesday, September 6, 2017


--			Select CONVERT (varchar(19),getdate()) -> Sep 6 2017 11:24PM
--			Select CONVERT (varchar(19),getdate(),10) -> 09-06-17
--			Select CONVERT (varchar(19),getdate(),110) -> 09-06-2017

SELECT GETDATE();
-- we will get the system date & time

SELECT GETDATE(), DATEADD (D,90,GETDATE());
-- what will be see the date from 90days from today
	-- this date add three arguments, 
		-- which are the (datepart which you want to work with = D) 
			-- (number which needs to be added = 90)
				-- 
-- another example 
SELECT GETDATE(), DATEADD (D,90, GETDATE()), DATEADD (M,2, GETDATE());
	-- what will be the date after TWO months from today

SELECT GETDATE(), DATEADD (D,90, GETDATE()), DATEADD (M,2, GETDATE()), DATEADD (YY,3,GETDATE());
	-- what will be the date after THREE months from today

SELECT EID, NAME, DOB, DATEDIFF(D,DOJ,GETDATE()) AS 'TENURE'
FROM EMP_SAL;
-- TENURE of the company DAY

SELECT EID, NAME, DOB, DATEDIFF(M,DOJ,GETDATE()) AS 'TENURE'
FROM EMP_SAL;
-- TENURE of the company MONTH

SELECT EID, NAME, DOB, DATEDIFF(YY,DOJ,GETDATE()) AS 'TENURE'
FROM EMP_SAL;
-- TENURE of the company YEAR

SELECT GETDATE(), DAY(GETDATE()) AS 'DAY';
-- it will reflect the today DAY of the month

SELECT GETDATE(), DAY(GETDATE()) AS 'DAY', MONTH (GETDATE()) AS 'MONTH';
-- it will reflect the today DAY & MONTH going on

SELECT GETDATE(), DAY(GETDATE()) AS 'DAY', MONTH (GETDATE()) AS 'MONTH', YEAR(GETDATE());
-- it will reflect the today DAY , MONTH & YEAR going on

SELECT GETDATE(), DATEPART(D,GETDATE()) AS 'DAY';
-- it will extracting the DAY from the DATE

SELECT GETDATE(), DATEPART(D,GETDATE()) AS 'DAY', DATEPART (M, GETDATE()) AS 'MTH';
-- it will extracting the DAY from the DATE & MONTH

SELECT GETDATE(), DATEPART(D,GETDATE()) AS 'DAY', DATEPART (M, GETDATE()) AS 'MTH', DATEPART (YY,GETDATE()) AS 'YEAR';
-- it will extracting the DAY from the DATE , MONTH & YEAR

SELECT GETDATE(), CONVERT(VARCHAR(20), GETDATE());
-- DATE has been convert to the string 
	-- this function takes the special arrugment which is known as STYLE NUMBER

SELECT GETDATE(), CONVERT(VARCHAR(20), GETDATE()), GETDATE(), CONVERT(VARCHAR(20), GETDATE(), 10);
-- style number	overhere is 10, if observe output comes in diffrent format
SELECT GETDATE(), CONVERT(VARCHAR(20), GETDATE()), GETDATE(), CONVERT(VARCHAR(20), GETDATE(), 111);
	-- format of the date getting change 
SELECT GETDATE(), CONVERT(VARCHAR(20), GETDATE()), GETDATE(), CONVERT(VARCHAR(20), GETDATE(), 121);

SELECT GETDATE(), FORMAT (GETDATE(), 'D');
-- we put the "D" means DAY , so it is focusing towards the day.

SELECT GETDATE(), FORMAT (GETDATE(), 'D'), FORMAT (GETDATE(), 'M');
-- we put the "M" means month , so it is focusing towards the day.

SELECT GETDATE(), FORMAT (GETDATE(), 'D'), FORMAT (GETDATE(), 'M'), FORMAT (GETDATE(), 'Y');
-- we put the "y" means years , so it is focusing towards the day.
	-- only the FORMAT function takes the year as 'Y' else every where it take it as a 'YY'

SELECT EID, NAME, DOJ
FROM EMP
WHERE YEAR (DOJ) = 2020;
-- it will give you the DOJ of employee 2020

SELECT EID, NAME, DOJ, DATEADD(D,90, DOJ) AS 'CONFIRMATION DATE'
FROM EMP;

-- I want to get the list of the people having the birthday in the month of Febuary.
SELECT * FROM EMP 
WHERE MONTH (DOB) = 2;

-- How many joining has been done each year 
SELECT YEAR(DOJ) AS 'JOINING YEAR', COUNT(EID) AS 'NO OF JOININSG' 
FROM EMP
GROUP BY YEAR (DOJ);

SELECT YEAR(DOJ) AS 'JOINING YEAR', COUNT(EID) AS 'NO OF JOININSG' 
FROM EMP
GROUP BY YEAR (DOJ)
ORDER BY COUNT(EID) DESC;


-- if we want to show a specific date 
SELECT DATEADD(D,10, '13-FEB-2023');


----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 7 <--------------------------
----------------------------------------------------------------------------

-- A-1: DEPARTMENT WISE TEAM SIZE AND AVERAGE SALARY OF ALL EMPLOYEES. 
-- A-2: COUNT OF MANAGERS IN THE COMPANY.
-- A-3: MAXIMUM & MINIMUM SALARY OF AN ASSOCIATE.
-- A-4: DEPARTMENT WISE TEAM SIZE AND AVERAGE SALARY OF DELHI EMPLOYEES.
-- A-5: GENERATE OFFICIAL EMAIL OF THE EMPLOYEE TAKING 1ST CHARATCET OF FIRST 
-- 		NAME , 1ST CHARATCER OF LAST NAME , LAST 3 DIGITS OF EID, FOLLED BY  RCG.COM . 
-- 		EMAIL SHOULD BE IN A UPPER CASE.
-- A-6: NAME,CITY , PHNO & EMAIL OF THE EMPLOYEES WHOSE AGE >=40.
-- A-7: EID, NAME DOJ OF EMPLOYEES WHO HAVE COMPLETED 5 YEARS IN THE COMPANY
-- A-8: DETAILS OF THE MANAGERS HAVING BIRTHDAY IN THE CURRENT MONTH
-- A-9: EID, DEPT , DESI , SALARY OF THE EMPLOYEE WHO IS GETTING THE MAXIMUM SALARY
-- A-10: EID, NAME OF EMPLOYEE WHO HAS LONGEST NAME
----------------------------------------------------------------------------
SELECT * FROM EMP;
SELECT * FROM EMP_SAL;



----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------





----------------------------------------------------------------------------
--							USER DEFINED FUNCTIONS :-
----------------------------------------------------------------------------
-- User define functions - it is the name given to a pre-written code. 

-- User Defined functions can be used to perform a complex logic, can accept parameters and return data. 

-- SQL Server supports two types of User Defined Functions as mentioned below 

-- Scalar Functions   The function which returns a Scalar/Single value.

-- 			CREATE FUNCTION MYSUM (@A INT, @B INT )
-- 			RETURNS INT 
-- 			AS 
--			BEGIN
--			DECALRE @C AS INT;
--			SET @C=@A+@B;
--			RETURN @C;
--			END;
--			SELECT DBO.MYSUM(10,20);
--			DROP FUNCTION MYSUM;
----------------------------------------------------------------------------
		-- When you put @ then only SQL will be recognize that thing as a variable..

CREATE FUNCTION MYSUM (@A AS INT, @B AS INT)
RETURNS INT
AS
BEGIN
	DECLARE @Z AS INT;
	SET @Z = @A + @B;
	RETURN @Z;
END;


-- first line		-- CREATE FUNCTION MYSUM (@A AS INT, @B AS INT)
	
		-- create function the name of the function within the pernthisis. i have writen @A	as INT and @B as INT
		-- in SQL whenever you put @ in front of anything, it will be considered as a variable
		-- In the first line saying that i wanted to create a function within the name of MYSUM which will be taking the two interger value as
		--	an argument as a parameter the value which we provide to function while using the function is known as the parameter or the argument  
			
-- second line		-- RETURN INT
		
		-- in this line i am specifi to SQL that whenever my funcion will be used 
		-- finally, it will be returning one interger value as an output
		-- it will return a single vaue it will never give more than one value

-- third line		-- AS BEGIN
		
		-- whatever functionallity you want, it will enclosed between beginning and the end
		-- Between beginning and END is the body of the function 

-- fourth			-- DECLARE @R AS INT

		-- here we declare is a keyword to create a variable

-- fifith			-- SET @R = @A + @B;
			
		-- SET is a keyword to assing a value to a variable 
		-- SUM of @A and @B will be assigned to the variable Z

-- sixth			-- RETURN @Z;


		-- the value of variable @Z will be returned as an output to the user.
		 
SELECT  MYSUM (10,20);
-- WILL GET AN ERROR ('MYSUM' is not a recognized built-in function name.)

	-- SQL is searching this option in this default enviorment, where the other functions exist.
	-- But it is a user defined function but SQL dont know 
	-- so how do we tell SQL it is a user defined function 
	-- By usnig a KEYWORD DBO.

SELECT  DBO.MYSUM (10,20);
	
	-- Will get the result 
	-- DBO stands for -- Data Based Object 
	-- which means this function is an object, which has been declared within  the current data base in our case its DEMO


			55 min




----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 8 <--------------------------
----------------------------------------------------------------------------

-- A-1: CREATE A FUNCTION CALC TO PERFORM THE SPECIFIED OPERATION ON THE GIVEN TWO NUMBERS .

-- A-2: FUNCTION TO GENERATE THE EMAIL ID BY ACCEPTING NAME & EID. EMAIL SHOULD CONTAIN 1ST CHARACTER OF 1ST NAME ,
--		1ST CHARACTER OF LAST NAME, LAST 3 DIGITS OF EMP ID FOLLOWED BY @RCG.COM; 

-- A-3: FUNCTION TO RETURN EID, NAME, DESI, DEPT ,SALARY OF THE EMPLOYEES OF A SPECIFIED DEPARTMENT.

-- A-4: FUNCTION TO DISPLAY THE NAME , DEPT . DESI , CITY OF THE EMPLOYEES WHO HAVE THE BIRTHDAY IN THE CURRENT MONTH.

-- A-5: FUNCTION TO DISPLAY THE NAME, DEPT & DOJ OF EMPLOYEES WHO HAVE COMPLETED 5 YEARS IN THE COMPANY.


----------------------------------------------------------------------------


----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------
----------------------------------------------------------------------------

----------------------------------------------------------------------------

-- Some assingement left complete before starting the new module 



----------------------------------------------------------------------------
-- Quick References for Database & Tables 

	USE LEARN37;
					
					SELECT * FROM STU;

	USE DEMO;
					
					SELECT * FROM EMP;
					SELECT * FROM EMP_SAL;


	USE ELECTRONICS_INVENTORY;

	
					SELECT * FROM SUPPLIER;

					SELECT * FROM PRODUCT; 

					SELECT * FROM CUST;

					SELECT * FROM ORDERS;

					SELECT * FROM STOCK;

----------------------------------------------------------------------------
--**************************************************************************



----------********************----------------
---- My Problems


ALTER TABLE EMP
ADD CONSTRAINT R4 CHECK (DOB < '01-JAN-2000');

-- 
-- if you want Total Salary to get in arranged in a desending order 
SELECT DEPT, SUM(SALARY) AS 'TOTAL SALARY'
FROM EMP_SAL
GROUP BY DEPT
ORDER BY SUM(SALARY) DESC;

-- Now we want to see only those department where the total salary being distributed more than 1900,000
SELECT DEPT, SUM(SALARY) AS 'TOTAL SALARY'
FROM EMP_SAL
GROUP BY DEPT
HAVING SUM(SALARY) > 1900000 ;
-- Incorrect syntax near the keyword 'HAVING'.

-- if you want put some lable as column name TOTAL SALARY 
			-- (This is not the name of the column we giving a lable )
			-- (We will not able to use it for calculaton  )
SELECT DEPT, SUM(SALARY) AS 'TOTAL SALARY'
FROM EMP_SAL
GROUP BY DEPT; ----- More Clarification 


-- Do we really use the SELF Join in the real world problem - EXPLAIN Again - understood 50% only

-- INDEX NOT WORKING (CITY) ADDR....



select * from emp, emp_sal






