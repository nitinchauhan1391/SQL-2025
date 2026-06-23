----------------------------------------------------------------------------
USE DEMO2025;
----------------------------------------------------------------------------
SELECT * FROM EMP; 
SELECT * FROM EMP_SAL;



----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 1 <--------------------------
----------------------------------------------------------------------------
	-- 1. Create a database DEMO
	-- 2. Create table EMP with the following fields: 
	--	  EID NAME ADDR CITY DOB PHONE NO. EMAIL, EID should be like  E0001' 
	-- 3. Insert 10 appropriate records in the Emp table 
	-- 4. Use SELECT command to view the contents of emp table
--------------------------------------------------------------------------


CREATE DATABASE DEMO2025;

USE DEMO2025;

CREATE TABLE EMP
(
EID CHAR (5),
NAME VARCHAR (30),
ADDR VARCHAR (40),
CITY VARCHAR (20),
DOB DATE,
PHONE CHAR (15),
EMAIL VARCHAR (50)
);

SELECT * FROM EMP;

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0001', 'NITIN CHAUHAN', 'HNO 8A, KHATU SHYAM ENCLAVE', 'GREATER NOIDA WEST', '13-NOV-1991', '8802435219', 'nitinchauhan1391@gmail.com');

INSERT INTO EMP VALUES 
('E0002', 'RAJEEV GARG', '45, Defence Colony', 'DELHI', '12-AUG-1985', '+91 9811543210', 'rg85@gmail.com');

			-- Trying to insert multiple rows

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES
('E0003', 'Priya Singh', 'Tower B, Flat 304, DLF Cyber City', 'Gurgaon', '21-DEC-1993', '+91 98765-12340', 'priya.singh92@outlook.com'),
('E0004', 'Rohan Kapoor', 'Sector 62, Block C-12', 'Noida', ' 03-JUN-1980', '+91 90123-45678', 'rohan.kapoor@yahoo.com'),
('E0005', 'Sunita Reddy', '78, Jubilee Hills', 'Hyderabad', '29-SEP-1989', '+91 9701234567', 'sunita.reddy95@gmail.com'),
('E0006', 'Vikram Malhotra', '12, Pedder Road, Cuffe Parade', 'Mumbai', '23-APR-1992', '+91 9920212345', 'vikram.m@hotmail.com'),
('E0007', 'Ananya Patel', 'HSR Layout, Sector 7', 'Bangalore', '05-NOV-1988', '+91 8861543210', 'ananya.patel@live.com'),
('E0008', 'Karan Mehta', '223, Karol Bagh', 'Delhi', '30-JAN-1995', '+91 9999988877', 'karan.mehta87@gmail.com'),
('E0009', 'Neha Gupta', ' Sector 45, Sohna Road', 'Gurgaon', '17-JUL-1982', '+91 7777712345', 'neha.g93@outlook.com'),
('E0010', 'Deepika Joshi', 'Flat 501, Prestige Lakeside Habitat', 'Bangalore', '14-OCT-1990', '+91 8008054321', 'deepika.joshi89@gmail.com');


SELECT * FROM EMP;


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

SELECT * FROM EMP
WHERE NAME LIKE '%GARG';

UPDATE EMP_SAL SET SALARY =	SALARY + SALARY * 0.1
WHERE DESI = 'MANAGER';

----------------------------------------------------------------------------
SELECT * FROM EMP;
SELECT * FROM EMP_SAL;

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 3 <--------------------------
----------------------------------------------------------------------------				
		-->	CREATE TWO TABLES EMP & EMP_SAL AS PER THE BELOW STRUCTURE: 

--							EMP
--				Field EID		Constraints
				----------		-------------
--				EMP EID			Primary Key
--				NAME			NOT NULL
--				ADDR			No employee from UTTAM NAGAR
--				CITY			DEL, GGN, FBD, NOIDA
--				PHNO			UNIQUE
--				EMAIL			Should be on Gmail / Yahoo Domain
--				DOB				<= '1-Jan-2000'

				---------------------------------------------------

--						 EMP_SAL
--				Field EID		Constraints
				----------		------------
--				EMP_SAL EID			Foreign Key
--				DEPT			HR, MIS, OPS , IT ADMIN, TEMP
--				DESI			ASSO, MGR, VP, DIR
--				BASIC			>=20000
--				DOJ -
--				By default DEPT should be TEMP

----++++----++++----++++----++++----++++----++++----++++----++++----	

 					---->   (TABLE - EMP)	<----

--> Q. Trying to add the constraint PRIMARY KEY at EMP table on the colunm EID

ALTER TABLE EMP
ADD CONSTRAINT PKID PRIMARY KEY(EID);	
			-- Getting an error, because of conflict between PRIMARY KEY & NOT NULL,
			-- so in order to implement the primary key we need to resolve this conflict


--> How to resolve this conflict by making it as NOT NULL

ALTER TABLE EMP
ALTER COLUMN EID CHAR (5) NOT NULL;

--> Now can run the above primary key command conflict resolved

ALTER TABLE EMP
ADD CONSTRAINT PKID PRIMARY KEY (EID);

					-- Commands completed successfully.

----	----	----	----	----	----	----	----	----	
--> Q. ADDING CONSTRAINT AS NAME NOT NULL

ALTER TABLE EMP
ALTER COLUMN NAME VARCHAR (20) NOT NULL;		
			-- Should be done at creation of table 

----	----	----	----	----	----	----	----	----	
--> Q. In order to proceed whith the question, 
--     we don't have any entry in the address so manuplating one of them

	UPDATE EMP SET ADDR = 'Hno.120, Street no. 6, Uttam Nagar West'
	WHERE EID = 'E0008';

--> ADDING A CHECK CONSTRAINT WITH NOT LIKE OPERATOR

ALTER TABLE EMP
ADD CONSTRAINT ADDR1 
CHECK (ADDR NOT LIKE '%UTTAM%' AND ADDR NOT LIKE '%NAGAR%');
	-- Getting an error (The conflict occurred in database, Uttam Nagar is alredy present in the database )

--> Find violating rows

SELECT * FROM EMP
WHERE ADDR LIKE '%UTTAM%' OR ADDR LIKE '%NAGAR%';

--> Updating the violating row 

UPDATE EMP SET ADDR = '223, Karol Bagh'
WHERE EID = 'E0008';

--> Then again re-run: ADDING A CHECK CONSTRAINT

ALTER TABLE EMP
ADD CONSTRAINT ADDR1 
CHECK (ADDR NOT LIKE '%UTTAM%' AND ADDR NOT LIKE '%NAGAR%');

					-- Commands completed successfully.

----	----	----	----	----	----	----	----	----	
--> Q. ADDING A CHECK CONSTRAINT WITH IN OPERATOR RESTRICTING THE CITY SHOULD BE ONLY DEL, GGN, FBD, NOIDA

ALTER TABLE EMP
ADD CONSTRAINT CITY1 
CHECK (CITY IN ('DELHI', 'GURGAON', 'FARIDABAD', 'NOIDA'));
	-- Getting an error (conflicted with the CHECK constraint "CITY1", Some other city is alredy present in the database)

--> Find invalid CITY values

SELECT DISTINCT CITY FROM EMP
WHERE CITY NOT IN ('DELHI', 'GURGAON', 'FARIDABAD', 'NOIDA');

SELECT EID, CITY
FROM EMP
WHERE CITY NOT IN ('DELHI', 'GURGAON', 'FARIDABAD', 'NOIDA') OR CITY IS NULL;


--> Updating the violating row (UPDAING THE THE 5 VOILATING CITY)

UPDATE EMP SET CITY = 'NOIDA'
WHERE EID = 'E0001';

UPDATE EMP SET CITY = 'GURGAON'
WHERE EID = 'E0005';

UPDATE EMP SET CITY = 'FARIDABAD'
WHERE EID = 'E0006';

UPDATE EMP SET CITY = 'GURGAON'
WHERE EID = 'E0007';

UPDATE EMP SET CITY = 'NOIDA'
WHERE EID = 'E0010';

--> Again re-run: ADDING A CHECK CONSTRAINT

ALTER TABLE EMP
ADD CONSTRAINT CITY1 
CHECK (CITY IN ('DELHI', 'GURGAON', 'FARIDABAD', 'NOIDA'));

					-- Commands completed successfully.

----	----	----	----	----	----	----	----	----	
--> Q. ADDING A UNIQUE CONSTRAINT ON PHONE SHOULD BE UNIQUE

ALTER TABLE EMP
ADD CONSTRAINT PH1 UNIQUE (PHONE);

----	----	----	----	----	----	----	----	----	
--> Q. ADDING A CHECK CONSTRAINT WITH LIKE OPERATOR ON EMAIL SHOULD BE GEMAIL / YAHOO DOMAIN ONLY

ALTER TABLE EMP
ADD CONSTRAINT EM1 
CHECK (EMAIL LIKE '%GMAIL.COM' OR EMAIL LIKE '%YAHOO%' );
	-- Getting an error (conflicted with the CHECK constraint "EM1", Some other EMAIL is alredy present in the database)

--> Find invalid EMAIL values

SELECT EID, EMAIL
FROM EMP
WHERE EMAIL NOT LIKE '%GMAIL.COM' AND EMAIL NOT LIKE '%YAHOO%';

--> Updating the violating row (UPDAING THE THE 4 VOILATING EMAIL)

UPDATE EMP SET EMAIL = 'PRIYA.SINGH92@YAHOO.COM'
WHERE EID = 'E0003';

UPDATE EMP SET EMAIL = 'VIKARAM.M@YAHOO.CO.IN'
WHERE EID = 'E0006';

UPDATE EMP SET EMAIL = 'ANANYA.PAT12@YAHOO.LIVE'
WHERE EID = 'E0007';

UPDATE EMP SET EMAIL = 'NEHA.G93@GMAIL.COM'
WHERE EID = 'E0009';

--> Again re-run: ADDING A CHECK CONSTRAINT

ALTER TABLE EMP
ADD CONSTRAINT EM1 
CHECK (EMAIL LIKE '%GMAIL.COM' OR EMAIL LIKE '%YAHOO%' );

					-- Commands completed successfully.

----	----	----	----	----	----	----	----	----	
--> Q. ADDING A DATE CONSTRAINT DOB SHOULD BE <= '1-Jan-2000'

ALTER TABLE EMP 
ADD CONSTRAINT D1
CHECK (DOB <= '1-Jan-2000');  

----++++----++++----++++----++++----++++----++++----++++----++++----	
 					---->   (TABLE - EMP_SAL)	<----

--> Q. Trying to add the constraint FOREIGN KEY at EMP_SAL table on the colunm EID

ALTER TABLE EMP_SAL
ADD CONSTRAINT FKID 
FOREIGN KEY (EID) REFERENCES EMP(EID);

----	----	----	----	----	----	----	----	----	
--> Q. Trying to add the CHECK constraint on DEPT where HR, MIS, OPS , IT ADMIN, TEMP

ALTER TABLE EMP_SAL
ADD CONSTRAINT DG1 CHECK (DEPT IN ('HR', 'MIS', 'OPS', 'IT ADMIN', 'TEMP'));
	-- Getting an error (conflicted with the CHECK constraint "DG1", Some other DEPT is alredy present in the database)

--> Find invalid DEPT values

SELECT EID, DEPT
FROM EMP_SAL
WHERE DEPT NOT IN ('HR', 'MIS', 'OPS', 'IT ADMIN', 'TEMP');

--> Updating the violating row (UPDAING THE THE ALL 5 VOILATING DEPT RECORDS)

UPDATE EMP_SAL SET DEPT = 'MIS'
WHERE EID = 'E0003';

UPDATE EMP_SAL SET DEPT = 'HR'
WHERE EID = 'E0004';

UPDATE EMP_SAL SET DEPT = 'TEMP'
WHERE EID = 'E0005';

UPDATE EMP_SAL SET DEPT = 'IT ADMIN'
WHERE EID = 'E0006';

UPDATE EMP_SAL SET DEPT = 'HR'
WHERE EID = 'E0007';

--> Again re-run: ADDING A CHECK CONSTRAINT

ALTER TABLE EMP_SAL
ADD CONSTRAINT DG1 CHECK (DEPT IN ('HR', 'MIS', 'OPS', 'IT ADMIN', 'TEMP'));

					-- Commands completed successfully.

----	----	----	----	----	----	----	----	----	
--> Q. Trying to add the CHECK constraint & ON OPERATOR at DESI where ASSO, MGR, VP, DIR

ALTER TABLE EMP_SAL
ADD CONSTRAINT DES1 CHECK (DESI IN ('ASSO', 'MGR', 'VP', 'DIR'));
	-- Getting an error (conflicted with the CHECK constraint "DES1", given DESI is not present in the database)

--> Find invalid DESI values

SELECT EID, DESI
FROM EMP_SAL
WHERE DESI NOT IN ('ASSO', 'MGR', 'VP', 'DIR');

--> Updating the violating row (UPDAING THE THE ALL 7 VOILATING DESI RECORDS)

UPDATE EMP_SAL SET DESI = 'DIR'
WHERE EID = 'E0001';

UPDATE EMP_SAL SET DESI = 'VP'
WHERE EID = 'E0002';

UPDATE EMP_SAL SET DESI = 'ASSO'
WHERE EID = 'E0003';

UPDATE EMP_SAL SET DESI = 'MGR'
WHERE EID = 'E0004';

UPDATE EMP_SAL SET DESI = 'MGR'
WHERE EID = 'E0005';

UPDATE EMP_SAL SET DESI = 'ASSO'
WHERE EID = 'E0006';

UPDATE EMP_SAL SET DESI = 'VP'
WHERE EID = 'E0007';

--> Again re-run: ADDING A CHECK CONSTRAINT

ALTER TABLE EMP_SAL
ADD CONSTRAINT DES1 CHECK (DESI IN ('ASSO', 'MGR', 'VP', 'DIR'));

					-- Commands completed successfully.

----	----	----	----	----	----	----	----	----	
--> Q. ADDING A CHECK CONSTRAINT ON SALARY SHOULD BE (SALARY >= 20000)

ALTER TABLE EMP_SAL
ADD CONSTRAINT BS1 CHECK (SALARY >= 20000);

----	----	----	----	----	----	----	----	----	
--> Q. ADDING A DEFAULT CONSTRAINT - By default DEPT should be TEMP

ALTER TABLE EMP_SAL
ADD CONSTRAINT TM1
DEFAULT 'TEMP' FOR DEPT;

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 4 <--------------------------
----------------------------------------------------------------------------
	-- In the EMP table display : 

	-- CITY WISE COUNT OF EMPLOYEES ARRANGED IN DESCENDING ORDER

	-- DETAILS OF THE EMPLOYEES WHO DOES NOT HAVE AN ACCOUNT ON YAHOO DOMAIN

	-- From the Emp_Sal table display:
	-- DESIGNATION WISE TOTAL COST AND NUMBER OF MEMBERS ARRANGED IN DESCENDING ORDER OF THE TOTAL COST
----------------------------------------------------------------------------

--> Q. CITY WISE COUNT OF EMPLOYEES ARRANGED IN DESCENDING ORDER

SELECT CITY, COUNT (*) AS EMP_COUNT
FROM EMP
GROUP BY CITY
ORDER BY EMP_COUNT DESC;

----	----	----	----	----	----	----	----	----	
--> Q. DETAILS OF THE EMPLOYEES WHO DOES NOT HAVE AN ACCOUNT ON YAHOO DOMAIN

SELECT * FROM EMP
WHERE EMAIL NOT LIKE '%YAHOO%';  

----	----	----	----	----	----	----	----	----	
-->	Q.	From the Emp_Sal table display:
-->     DESIGNATION WISE TOTAL COST AND NUMBER OF MEMBERS ARRANGED IN DESCENDING ORDER OF THE TOTAL COST

SELECT DEPT, DESI, COUNT(EID) AS 'TEAM MEMBER',
SUM(SALARY) AS 'TOTAL COST'
FROM EMP_SAL
GROUP BY DEPT, DESI
ORDER BY SUM(SALARY) DESC;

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
--> Q.1 WRITE A QUERY, EID NAME CITY DOJ DEPT DESI SALARY OF THE DELHI EMPLOYEES	

SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP
INNER JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID
WHERE CITY = 'DELHI';


--> Q.2 WRITE A QUERY, DETAILS OF ALL THE EMPLOYEES WHOSE SALARY DETAILS ARE NOT AVAILABLE. 

-- Along with the all records whose salary details are not available. 

SELECT EMP.EID, NAME, CITY, DOJ, DEPT, DESI, SALARY
FROM EMP
LEFT JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID;

-- All records whose salary details are not available.

SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP
LEFT JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID
WHERE SALARY IS NULL;

--  THOSE RECORDS WHICH ARE IN THE EMP BUT NOT IN THE EMP-SAL

SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP.DOB, EMP.PHONE, EMP.EMAIL, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP
LEFT JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID
EXCEPT
SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP.DOB, EMP.PHONE, EMP.EMAIL, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP
RIGHT JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID;



----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 6 <--------------------------
----------------------------------------------------------------------------

-- 			1) CREATE A VIEW EMP_SAL_DETAILS TO GET EID NAME DOJ DEPT DESI SALARY 
-- 				AS BASIC. ALSO CALCULATE HRA (15% OF BASIC), PF (9% OF BASIC), 
-- 				NET(BASIC+HRA+PF), GROSS(NET-PF).

-- 			2) CREATE A VIEW TO DISPLAY EID, NAME, DOJ, DESI, DEPT OF ALL THE 
-- 				MANAGERS JOINED IN 2019.

-- 			3) CREATE A VIEW TO HOW MANY TEAM MEMBERS ARE THERE IN EACH 
-- 				DEPARTMENTS IN EACH CITY, ALONG WITH THERE TOTAL & AVERAGE SALARY.

-- 			4) IN THE INVENTORY STRUCTURE GENERATE A VIEW BILL. IT SHOULD DISPLAY
-- 				OID,ODATE,CNAME,ADDRESS,PHONE,PDESC, PRICE, OQTY, AMOUNT

----------------------------------------------------------------------------

--> Q.1) CREATE A VIEW EMP_SAL_DETAILS TO GET EID NAME DOJ DEPT DESI SALARY AS BASIC.
--		 ALSO CALCULATE HRA (15% OF BASIC), PF (9% OF BASIC), NET(BASIC+HRA+PF), GROSS(NET-PF).

CREATE VIEW VEMP1
AS
	SELECT EMP.EID, NAME, DOJ, DEPT, DESI, 
		SALARY AS 'BASIC',
		SALARY * 0.15 AS 'HRA',
		SALARY * 0.9 AS 'PF',
		SALARY + (SALARY * 0.15) + (SALARY * 0.9) AS 'NET',
		(SALARY + (SALARY * 0.15) + (SALARY * 0.9)) - (SALARY * 0.9) AS GROSS
	FROM EMP
	INNER JOIN EMP_SAL
	ON EMP.EID = EMP_SAL.EID;

----	----	----	----	----	----	----	----	----	
-->	Q.2) CREATE A VIEW TO DISPLAY EID, NAME, DOJ, DESI, DEPT OF ALL THE MANAGERS JOINED IN 2019.
			-- (I'm taking a year of 2001 insted of 2019)

CREATE VIEW VEMP2
AS
	SELECT EMP.EID, NAME, DOJ, DESI, DEPT
	FROM EMP
	INNER JOIN EMP_SAL
	ON EMP.EID = EMP_SAL.EID
	WHERE
		DOJ BETWEEN '2001-01-01' AND '2001-12-31'
		AND DESI = 'MGR';
		
----	----	----	----	----	----	----	----	----	
-->	Q.3) CREATE A VIEW TO SHOW HOW MANY TEAM MEMBERS ARE THERE IN EACH DEPARTMENTS IN EACH CITY,
--		 ALONG WITH THERE TOTAL & AVERAGE SALARY.

CREATE VIEW VEMP3
AS 
	SELECT 
		DEPT AS DEPARTMENT,
		CITY,
		COUNT (*) AS TEAM_MEMBERS,
		SUM(SALARY) AS TOTAL_SALARY,
		AVG(SALARY) AS AVERAGE_SALARY
	FROM EMP
	INNER JOIN EMP_SAL
	ON EMP.EID = EMP_SAL.EID
	GROUP BY CITY, DEPT;

----	----	----	----	----	----	----	----	----	
-->	Q.4) IN THE INVENTORY STRUCTURE GENERATE A VIEW BILL. IT SHOULD DISPLAY
--		 OID,ODATE,CNAME,ADDRESS,PHONE,PDESC, PRICE, OQTY, AMOUNT

------> COMPLETE AND UPDATED IN INVENTORY_2025 DATABASE

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 7 <--------------------------
----------------------------------------------------------------------------
-- A-1: DEPARTMENT WISE TEAM SIZE AND AVERAGE SALARY OF ALL EMPLOYEES. 
-- A-2: COUNT OF MANAGERS IN THE COMPANY.
-- A-3: MAXIMUM & MINIMUM SALARY OF AN ASSOCIATE.
-- A-4: DEPARTMENT WISE TEAM SIZE AND AVERAGE SALARY OF DELHI EMPLOYEES.
-- A-5: GENERATE OFFICIAL EMAIL OF THE EMPLOYEE TAKING 1ST CHARATCER OF FIRST 
-- 		NAME , 1ST CHARATCER OF LAST NAME , LAST 3 DIGITS OF EID, FOLLED BY  RCG.COM . 
-- 		EMAIL SHOULD BE IN A UPPER CASE.
-- A-6: NAME, CITY, PHNO & EMAIL OF THE EMPLOYEES WHOSE AGE >=40.
-- A-7: EID, NAME, DOJ OF EMPLOYEES WHO HAVE COMPLETED 5 YEARS IN THE COMPANY
-- A-8: DETAILS OF THE MANAGERS HAVING BIRTHDAY IN THE CURRENT MONTH
-- A-9: EID, DEPT , DESI , SALARY OF THE EMPLOYEE WHO IS GETTING THE MAXIMUM SALARY
-- A-10: EID, NAME OF EMPLOYEE WHO HAS LONGEST NAME

----------------------------------------------------------------------------
-- A-1: DEPARTMENT WISE TEAM SIZE AND AVERAGE SALARY OF ALL EMPLOYEES. 

SELECT DEPT, 
COUNT (EID) AS 'TEAM_SIZE',
AVG(SALARY) AS 'AVERAGE_SALARY'
FROM EMP_SAL
GROUP BY DEPT;

-----------------
-- A-2: COUNT OF MANAGERS IN THE COMPANY.

SELECT COUNT (*) AS 'MANAGER COUNT' 
FROM EMP_SAL 
WHERE DESI = 'MGR';

-----------------
-- A-3: MAXIMUM & MINIMUM SALARY OF AN ASSOCIATE.

SELECT 
	MIN (SALARY) AS 'MIN SALARY',
	MAX (SALARY) AS 'MAX SALARY'
FROM EMP_SAL
WHERE DESI = 'ASSO';

-----------------
-- A-4: DEPARTMENT WISE TEAM SIZE AND AVERAGE SALARY OF DELHI EMPLOYEES.

	SELECT DEPT, 
	COUNT (EMP.EID) AS 'TEAM SIZE',
	AVG (EMP_SAL.SALARY) AS 'AVERAGE SALARY'
	FROM EMP_SAL
	INNER JOIN 
	EMP ON EMP.EID = EMP_SAL.EID
	WHERE EMP.CITY = 'DELHI'
	GROUP BY DEPT;

-----------------
-- A-5: GENERATE OFFICIAL EMAIL OF THE EMPLOYEE TAKING 1ST CHARATCER OF FIRST NAME,
--		1ST CHARATCER OF LAST NAME , LAST 3 DIGITS OF EID, FOLLED BY  RCG.COM . 
-- 		EMAIL SHOULD BE IN A UPPER CASE.

SELECT EID, NAME,
    UPPER(
        LEFT(NAME, 1) + 
        RIGHT(NAME, 1) + 
        RIGHT(CAST(EID AS VARCHAR), 3) + 
        '@RCG.COM'
    ) AS OFFICIAL_EMAIL
FROM 
    EMP;

-----------------			-----------------

SELECT EID , NAME ,
UPPER (CONCAT (LEFT (NAME,1), RIGHT (NAME, LEN (NAME) - CHARINDEX (' ', NAME)),
RIGHT (EID,3), '@RCG.COM')) AS 'OFFICAL EMAIL'
FROM EMP;

-----------------			-----------------

SELECT 
    EID,
    NAME,
    UPPER(
        LEFT(NAME, 1) +                                -- First letter of first name
        SUBSTRING(NAME, CHARINDEX(' ', NAME) + 1, 1) + -- First letter of last name
        RIGHT(EID, 3) +                                -- Last 3 digits of EID
        '@RCG.COM'                                      -- Domain
    ) AS [OFFICIAL_EMAIL]
FROM EMP;

-----------------
-- A-6: NAME, CITY, PHNO & EMAIL OF THE EMPLOYEES WHOSE AGE >=40.

SELECT 
NAME, CITY, PHONE, EMAIL
FROM EMP
WHERE DATEDIFF(YEAR ,DOB, GETDATE()) >= 40;

-----------------			-----------------

SELECT 
NAME, CITY, PHONE, EMAIL
FROM EMP
WHERE DATEDIFF(YEAR ,DOB, GETDATE()) >= 30;

-----------------
-- A-7: EID, NAME, DOJ OF EMPLOYEES WHO HAVE COMPLETED 5 YEARS IN THE COMPANY

SELECT EMP.EID, NAME, EMP_SAL.DOJ
FROM EMP
JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID
WHERE  DATEDIFF(YEAR, DOB, GETDATE()) >= 5;

-----------------			-----------------

SELECT EMP.EID, NAME, EMP_SAL.DOJ
FROM EMP
JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID
WHERE DOJ <= DATEADD(YEAR, -5, GETDATE());

-----------------
-- A-8: DETAILS OF THE MANAGERS HAVING BIRTHDAY IN THE CURRENT MONTH

SELECT EMP_SAL.EID, DEPT, DESI, SALARY, EMP.NAME, CITY, ADDR, PHONE, DOB
FROM EMP_SAL
JOIN EMP
ON EMP.EID = EMP_SAL.EID
WHERE DESI = 'MGR'
AND MONTH(DOB) = MONTH(GETDATE());
-----------------
-- A-9: EID, DEPT , DESI , SALARY OF THE EMPLOYEE WHO IS GETTING THE MAXIMUM SALARY

SELECT EMP_SAL.EID, DEPT, DESI, SALARY, EMP.NAME
FROM EMP_SAL
JOIN EMP
ON EMP.EID = EMP_SAL.EID
WHERE EMP_SAL.SALARY = (SELECT MAX(SALARY) 
FROM EMP_SAL);

-----------------
-- A-10: EID, NAME OF EMPLOYEE WHO HAS LONGEST NAME

SELECT EID, NAME, LEN (NAME) AS 'NAME_LENGTH'
FROM EMP
WHERE LEN(NAME) = (SELECT MAX(LEN(NAME)) FROM EMP);

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 8 <--------------------------
----------------------------------------------------------------------------

-- A-1: CREATE A FUNCTION CALC TO PERFORM THE SPECIFIED OPERATION ON THE GIVEN TWO NUMBERS .

-- A-2: FUNCTION TO GENERATE THE EMAIL ID BY ACCEPTING NAME & EID. EMAIL SHOULD CONTAIN 1ST CHARACTER OF 1ST NAME ,
--		1ST CHARACTER OF LAST NAME, LAST 3 DIGITS OF EMP ID FOLLOWED BY @RCG.COM; 

-- A-3: FUNCTION TO RETURN EID, NAME, DESI, DEPT, SALARY OF THE EMPLOYEES OF A SPECIFIED DEPARTMENT.

-- A-4: FUNCTION TO DISPLAY THE NAME, DEPT, DESI, CITY OF THE EMPLOYEES WHO HAVE THE BIRTHDAY IN THE CURRENT MONTH.

-- A-5: FUNCTION TO DISPLAY THE NAME, DEPT & DOJ OF EMPLOYEES WHO HAVE COMPLETED 5 YEARS IN THE COMPANY.


----------------------------------------------------------------------------

-- A-1: CREATE A FUNCTION CALC TO PERFORM THE SPECIFIED OPERATION ON THE GIVEN TWO NUMBERS .

CREATE FUNCTION CALC (@X AS INT, @Y AS INT, @O AS CHAR(1))
RETURNS INT
AS
BEGIN
	DECLARE @Z AS INT;

	IF @O = '+'
		SET @Z = @X + @Y;
	ELSE IF @O = '-'
		SET @Z = @X - @Y;
	ELSE IF @O = '*'
		SET @Z = @X * @Y;
	ELSE IF @O = '/'
		SET @Z = @X / @Y;
	ELSE IF @O = '%'
		SET @Z = @X % @Y;
	ELSE
		SET @Z = 0;
	
	RETURN @Z;
END;

SELECT DBO.CALC (55,55, '+');
SELECT DBO.CALC (12,34, '-');
SELECT DBO.CALC (85,2, '*');
SELECT DBO.CALC (15,3, '/');
SELECT DBO.CALC (12,3, '%');
SELECT DBO.CALC (49,3, '%');

-----------------

-- A-2: FUNCTION TO GENERATE THE EMAIL ID BY ACCEPTING NAME & EID. EMAIL SHOULD CONTAIN 1ST CHARACTER OF 1ST NAME ,
--		1ST CHARACTER OF LAST NAME, LAST 3 DIGITS OF EMP ID FOLLOWED BY @RCG.COM; 


-- OFFICEMAIL = FUNCTION NAME (CONTAINING THREE CHARACTER VALUE AS AN ARRGUMENT)
								-- @ID = EID
								-- @N  = NAME
								-- @D  = DOMAIN

-- (BEGIN)   (END)  USE TO CREATE A BLOCK OF CODE

CREATE FUNCTION OFFICEMAIL (@ID AS CHAR(5), @N AS VARCHAR(30), @D AS VARCHAR(40))
RETURNS VARCHAR (100)           -- RETURNING A VARCHAR VALUE AS AN 100
AS								-- AS  BEGIN  END (IS THE BODY WHERE THE FUNCTION LIES)
BEGIN
	DECLARE @EM AS VARCHAR(100);			-- @EM = EMAIL
	DECLARE @LN AS VARCHAR(20);				-- @LN = STORE THE LAST NAME
	DECLARE @L AS INT;						-- @L = VARIABLE TO STORE THE LENGTH OF THE NAME
	DECLARE @S AS INT;						-- @S = VARIABLE TO STORE THE POSITION OF THE SPACE WITHIN THE NAME

	SET @S = CHARINDEX(' ', @N);			-- WANT TO FIND THE POSITION OF THE SPACE WITHIN THE NAME
	SET @L = LEN(@N);						-- LENGTH OF THE NAME & STORING INTO THE VARIABLE @L TO FETCH THE LAST NAME 

	SET @LN = RIGHT (@N, @L-@S);			
	SET @EM = UPPER(CONCAT(LEFT(@N, 1), @LN, RIGHT(@ID,4), '@', @D, '.COM'));

	RETURN @EM;	 							-- RETURNING @EM 

END;

-----------------			-----------------
SELECT DBO.OFFICEMAIL ('E0001', 'NITIN CHAUHAN', 'INTUIT')
-----------------			-----------------
SELECT EID, NAME, DBO.OFFICEMAIL(EID, NAME, 'LEARNBAY') AS 'CROP MAIL'
FROM EMP;
-----------------			-----------------
SELECT EID, NAME, DBO.OFFICEMAIL(EID, NAME, 'RCG') AS 'OFFICE MAIL' FROM EMP;


-----------------

-- A-3: FUNCTION TO RETURN EID, NAME, DESI, DEPT ,SALARY OF THE EMPLOYEES OF A SPECIFIED DEPARTMENT.

-- EXAMPLE OF SCALAR FUNCTION / SINGLE VALUED / TABLE VALUED FUNCTION

CREATE FUNCTION DEPTFUN()
RETURNS TABLE
AS 
	RETURN 
	(SELECT EMP.EID, NAME, DESI, DEPT, SALARY
	FROM EMP
	INNER JOIN EMP_SAL
	ON EMP.EID = EMP_SAL.EID
	WHERE DEPT = 'HR' );  
	
-- REMBEMBER WHENEVER YOU FETCHING A DATA FROM A TABLE VALUED FUNCTION YOU HAVE TO SAY 
-- (SELECT * FROM)

SELECT * FROM DBO.DEPTFUN();
-----------------			-----------------

-- CREATING A PARAMETERIZED FUNCTION

CREATE FUNCTION DEPTFUN1(@DEPT AS VARCHAR(20))
RETURNS TABLE
AS 
	RETURN 
	(SELECT EMP.EID, NAME, DESI, DEPT, SALARY
	FROM EMP
	INNER JOIN EMP_SAL
	ON EMP.EID = EMP_SAL.EID
	WHERE DEPT = @DEPT);  

SELECT * FROM DBO.DEPTFUN1('OPS');

SELECT * FROM DBO.DEPTFUN1('MIS');

SELECT * FROM DBO.DEPTFUN1('HR');

SELECT * FROM DBO.DEPTFUN1('TEMP');

-----------------

-- A-4: FUNCTION TO DISPLAY THE NAME , DEPT . DESI , CITY OF THE EMPLOYEES WHO HAVE THE BIRTHDAY IN THE CURRENT MONTH.

CREATE FUNCTION BIRTHFUN (@DOB DATE)
RETURNS VARCHAR(20)
AS
BEGIN
    DECLARE @RESULT VARCHAR(20);

    IF MONTH(@DOB) = MONTH(GETDATE())
        SET @RESULT = 'BIRTHDAY THIS MONTH';
    ELSE 
        SET @RESULT = 'NO BIRTHDAY THIS MONTH';

    RETURN @RESULT;
END;

--**************************
CREATE FUNCTION BIRTHDAY ()
RETURNS TABLE
AS
	RETURN(SELECT EMP.EID, NAME, DEPT, DESI, CITY, DOB
			FROM EMP
			INNER JOIN EMP_SAL  
			ON EMP.EID = EMP_SAL.EID
			WHERE MONTH(DOB) = MONTH(GETDATE()));


sELECT * FROM dbo.BIRTHDAY();
--**************************
SELECT EMP.NAME, DEPT, DESI, CITY
FROM EMP
INNER JOIN EMP_SAL
ON
EMP.EID = EMP_SAL.EID
WHERE DBO.BIRTHFUN(DOB) = 'BIRTHDAY THIS MONTH';


-----------------

-- A-5: FUNCTION TO DISPLAY THE NAME, DEPT & DOJ OF EMPLOYEES WHO HAVE COMPLETED 5 YEARS IN THE COMPANY.

CREATE FUNCTION DOJFUN (@YEARS INT)
RETURNS TABLE
AS 
RETURN 
	(
		SELECT EMP.EID, DEPT, DOJ
		FROM EMP
		INNER JOIN EMP_SAL
		ON EMP.EID = EMP_SAL.EID
		WHERE DATEDIFF(YEAR, DOJ, GETDATE()) >= @YEARS
	);

SELECT * FROM DOJFUN(5);  -- Employees with 5+ years

SELECT * FROM DOJFUN(10);  -- Employees with 10+ years

SELECT * FROM DOJFUN(15);  -- Employees with 15+ years

SELECT * FROM DOJFUN(2);  -- Employees with 2+ years

SELECT * FROM DOJFUN(4);  -- Employees with 4+ years

-----------------			-----------------
-- NOT EXECUTED YET 

CREATE FUNCTION E5YR()
RETURNS TABLE
AS
RETURN 
	(SELECT EMP.EID, EMP.NAME, EMP_SAL.DEPT, EMP_SAL.DOJ
	FROM EMP
	INNER JOIN EMP_SAL
	ON 
	EMP.EID = EMP_SAL.EID
	WHERE DATEDIFF(YEAR, DOJ, GETDATE()) >= 5);

SELECT * FROM DBO.E5YR();

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 9 <--------------------------
----------------------------------------------------------------------------
-- A-1 : EID, NAME, CITY OF GURGAON EMPLOYEES
-- A-2 : EID, NAME , DOJ ,DEPT, DESI & SALARY  OF ALL MANAGERS
-- A-3:  REDUCE THE SALARY OF ALL DELHI EMPLOYEES BY 10%.
-- A-4 : DISPLAY THE EID, NAME , CITY,  DOJ ,DEPT, DESI & SALARY OF THE TEAM MEMBERS OF DAVID & RAMESH GUPTA.
-- A-5:  CREATE A TRAINING TABLE CONTAINING EID, NAME, DEPT. INSERT THE DETAILS OF  OPS TEAM MEMBERS IN THE TRAINING TABLE.
-- A-6:  DETAILS OF DIRECTORS SHOULD BE DELETED FROM THE TRAINING TABLE.
-- A-7:  DISPLAY THE SALARY DETAILS OFF ALL EMPLOYES IF ANY OF THE TEAM MEMBER HAS SALARY MORE THAN 200000
----------------------------------------------------------------------------
-- A-1 : EID, NAME, CITY OF GURGAON EMPLOYEES

SELECT EID, NAME, CITY FROM EMP
WHERE CITY = 'GURGAON';

-----------------			-----------------
SELECT * FROM EMP
WHERE EID IN (SELECT EID FROM EMP WHERE CITY = 'GURGAON');   -- SUB QUERY

----------------------------------------------------------------------------
-- A-2 : EID, NAME , DOJ ,DEPT, DESI & SALARY  OF ALL MANAGERS

SELECT EMP.EID, NAME, DOJ, DEPT, DESI, SALARY
FROM EMP_SAL
INNER JOIN EMP
ON 
EMP.EID = EMP_SAL.EID
WHERE DESI = 'MGR';

----------------------------------------------------------------------------
-- A-3:  REDUCE THE SALARY OF ALL DELHI EMPLOYEES BY 10%.

UPDATE EMP_SAL
SET EMP_SAL.SALARY = EMP_SAL.SALARY * 0.9
FROM EMP_SAL
JOIN EMP
ON EMP_SAL.EID = EMP.EID
WHERE EMP.CITY = 'DELHI';

SELECT * FROM EMP_SAL;

---------------------------------------------------------------------------
-- A-4 : DISPLAY THE EID, NAME, CITY, DOJ, DEPT, DESI & SALARY OF THE TEAM MEMBERS OF DAVID (RAJEEV GARG) & RAMESH GUPTA (NITIN CHAUHAN).


-- USE THREE LEVEL SUB-QUERY TO SOLVE THIS	
	--> FIND THE EID OF DAVID & RAMESH
	--> FETCH DEPT 
	--> EMP ID 


SELECT EMP.EID, NAME, CITY, DOJ, DEPT, DESI, SALARY
FROM EMP_SAL
INNER JOIN EMP
ON EMP.EID = EMP_SAL.EID
WHERE EMP.EID IN (SELECT EID FROM EMP_SAL
WHERE DEPT IN (SELECT DEPT FROM EMP_SAL
WHERE EID IN (SELECT EID FROM EMP WHERE NAME IN ('RAJEEV GARG', 'NITIN CHAUHAN')
)));

----------------------------------------------------------------------------
-- A-5: CREATE A TRAINING TABLE CONTAINING EID, NAME, DEPT. INSERT THE DETAILS OF OPS TEAM MEMBERS IN THE TRAINING TABLE.

CREATE TABLE TRAINING 
(
EID CHAR (5),
NAME VARCHAR (30),
DEPT VARCHAR (20)
);

INSERT INTO TRAINING (EID, NAME, DEPT)
VALUES ('E0020', 'GOVIND', 'OPS');

INSERT INTO TRAINING 
VALUES('E0021', 'VIKRAM RAJPUT', 'OPS');

INSERT INTO TRAINING 
VALUES('E0022', 'MANOJ AGGRAWAL', 'DIRECTOR');

SELECT * FROM TRAINING;

----------------------------------------------------------------------------
-- A-6: DETAILS OF DIRECTORS SHOULD BE DELETED FROM THE TRAINING TABLE.

	--> Optional Safety Check Before Deleting:

    SELECT EID, NAME, DEPT 
    FROM TRAINING
    WHERE DEPT = 'DIRECTOR';

	--> SQL Server Query to Delete Directors from TRAINING

DELETE FROM TRAINING WHERE DEPT = 'DIRECTOR';

-- OR

DELETE FROM TRAINING WHERE EID = 'E0022';

SELECT * FROM TRAINING;

----------------------------------------------------------------------------

-- A-7: DISPLAY THE SALARY DETAILS OFF ALL EMPLOYES IF ANY OF THE TEAM MEMBER HAS SALARY MORE THAN 200000

SELECT EMP.EID, NAME, CITY, DOJ, DEPT, DESI, SALARY
FROM EMP_SAL
JOIN EMP
ON EMP.EID = EMP_SAL.EID
WHERE EXISTS (SELECT 1 FROM EMP_SAL WHERE SALARY > 200000);

-----------------			-----------------

SELECT E.EID, E.NAME, E.CITY, S.DOJ, S.DEPT, S.DESI, S.SALARY
FROM EMP E
JOIN EMP_SAL S
ON E.EID = S.EID
WHERE EXISTS (SELECT 1 FROM EMP_SAL WHERE SALARY > 200000);

----------------------------------------------------------------------------

----------------------------------------------------------------------------
SELECT * FROM EMP; 
SELECT * FROM EMP_SAL;
----------------------------------------------------------------------------
USE DEMO2025;
----------------------------------------------------------------------------

-- SOME QUESTION TO BE ASKED 
-- 1.  
-- 2. 

----------------------------------------------------------------------------
-- IMPORTANT INTERVIEW QUESTIONS:-

-- Q .) WHAT IS THE DIFFERENCE BETWEEN RETURNS AND RETURN ?
-- A .) RETURNS SPECIFY THE TYPE OF DATA TO BE RETURNED , WHERE AS RETURN IS SPECIFY THE EXACT VALUE TO BE RETURN 
--		FOR EXAMPLE: 
--			IT PRODUCT WILL GIVEN TO IF SOME RECOMMENDED THE TRANING, BUT DID'nt TELL YOU WHAT WILL GIVEN (RETURNS)
--			WHEN WE GIVE YOU A SPECIFIC PRODUCT LIKE BT-MOUSE IS (RETURN)		

----------------------------------------------------------------------------








