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

use demo;

create table EMP

(EID CHAR (5),
NAME VARCHAR (30),
ADDR VARCHAR (40),
CITY VARCHAR (20),
DOB DATE,
PHONE CHAR (15),
EMAIL VARCHAR (50));

SELECT * FROM EMP;

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0001', 'NITIN CHAUHAN', '8A, KHATU SHYAM ENCLAVE, NOIDA', 'UTTAR PARDESH', '1991-11-13', '8802435219', 'nitinchauhan1391@gmail.com');

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0002', 'JHON WICK', '8B, CANAL COLONY, OKHLA', 'NEW DELHI', '1990-02-19', '9354599147', 'csjhonwick@gmail.com');

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0003', 'THOR AUDIN', '123 NIRALA ASPIRE, SEC-16, GR.NOIDA', 'UTTAR PARDESH', '2000-05-22', '9856321478', 'thoeavengers@gmail.com');

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0004', 'HARSH JEENA', '420 SUPERTECH VILLAGE, SEC-16, GR.NOIDA', 'UTTAR PARDESH', '2002-09-15', '9123456789', 'harshjeenzy@gmail.com');

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0005', 'GAURAV BHARDWAJ', '786 PANSHEEL GREEN, NOIDA', 'UTTAR PARDESH', '2012-07-02', '9123778965', 'gaurav123@gmail.com');

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0006', 'ROHIT CHAUDHARY', '76 EASTERN HIGHTES', 'BANGLORE', '2008-05-11', '9888778965', 'rohitmav78@gmail.com');

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0007', 'KOMAL SHARMA', '23 B-BLOCK DWARKA', 'NEW DELHI', '1998-02-15', '9888712345', 'komals69@gmail.com');

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0008', 'RUCHIKA TENDULKAR', '45A, A-BLOCK, TULIP LEMON', 'GURGAON', '1999-04-20', '9812378965', 'ruchi987@gmail.com');

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0009', 'AARUSH CHAUHAN', '65 SONAI, HIYMAT BAHG', 'AURANGABAD', '2000-07-04', '9888725468', 'aarushshh7@gmail.com');

INSERT INTO EMP (EID, NAME, ADDR, CITY, DOB, PHONE, EMAIL)
VALUES ('E0010', 'SHARJIL AHMED', 'H-56, DARBANGA ', 'BIHAR', '2002-08-21', '9159778965', 'sharjilahm123@gmail.com');


SELECT * FROM EMP;

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 2 <--------------------------
----------------------------------------------------------------------------
	-- In the DEMO database create table EMP_SAL with the following fields: 
	--		  EID DEPT DESI DOJ SALARY
	--		  Insert 7 appropriate records in the EMP _SAL table 
	--		  Use SELECT command to view the contents of EMP _SAL table

	-- From the EMP table list all the employees with last name as Sharma.

	-- Increase the salary of all Managers by 10%
----------------------------------------------------------------------------

create table EMP_SAL

(EID CHAR(5),
DEPT VARCHAR(10),
DESI VARCHAR(20), 
DOJ DATE, 
SALARY INT
);

INSERT INTO EMP_SAL
VALUES ('E0001', 'OPS', 'DIRECTOR', '1998-01-01', '50000');

INSERT INTO EMP_SAL 
VALUES('E0002', 'OPS', 'HR', '1999-02-02', '40000');

INSERT INTO EMP_SAL 
VALUES('E0003', 'IT ADMIN', 'Associate', '1999-05-09', '35000');

INSERT INTO EMP_SAL 
VALUES('E0004', 'HR', 'Vice President', '2000-03-02', '30000');

INSERT INTO EMP_SAL 
VALUES('E0005', 'TEMP', 'Manager', '2002-06-04', '38000');

INSERT INTO EMP_SAL 
VALUES('E0006', 'MIS', 'Associate', '2001-08-09', '34000');

INSERT INTO EMP_SAL 
VALUES('E0007', 'TEMP', 'Manager', '2000-01-25', '38000');

SELECT * FROM EMP_SAL;

SELECT * FROM EMP
WHERE NAME LIKE '%SHARMA';

UPDATE EMP_SAL SET SALARY =	SALARY + SALARY * 0.1
WHERE DESI = 'MANAGER';

SELECT DISTINCT DEPT FROM EMP_SAL;

SELECT * FROM EMP_SAL;
SELECT * FROM EMP;

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 3 <--------------------------
----------------------------------------------------------------------------
-- CREATE TWO  TABLES EMP & EMP_SAL AS PER THE BELOW STRUCTURE: --
----------------------------------------------------------------------------
--              |---EMP---|
      -----------         --------------
--     Field EID    --     Constraints
      -----------         --------------
--       EMPID      --     Primary Key
--       NAME       --     NOT NULL
--       ADDR       --     No employee from UTTAM NAGAR
--       CITY       --     DEL, GGN, FBD, NOIDA
--       PHNO       --     UNIQUE
--       EMAIL      --     Should be on Gmail / Yahoo Domain
--       DOB        --     <= '1-Jan-2000'
----------------------------------------------------------------------------
--            |---EMP_SAL---|
      -----------           ------------
--     Field EID     --     Constraints
      -----------           ------------
--       EMPID       --     Foreign Key
--       DEPT        --     HR, MIS, OPS , IT ADMIN, TEMP
--       DESI        --     ASSO, MGR, VP, DIR
--       BASIC       --     >=20000
--       DOJ         --        --

-- By default DEPT should be TEMP
----------------------------------------------------------------------------

ALTER TABLE EMP
ADD CONSTRAINT PKID PRIMARY KEY (EID); 

ALTER TABLE EMP
ALTER COLUMN EID CHAR (5) NOT NULL;

ALTER TABLE EMP
ALTER COLUMN NAME VARCHAR (30) NOT NULL;

ALTER TABLE EMP
ADD CONSTRAINT AD1 CHECK (ADDR NOT LIKE '%UTTAM NAGAR%');
----------------------------------------------------------------------------
-- To add the city constraint need to update the address in the EMP TABLE as it is conflict the constraint

UPDATE EMP SET CITY = 'NOIDA'
WHERE EID = 'E0001';

UPDATE EMP SET CITY ='NOIDA'
WHERE EID = 'E0003';

UPDATE EMP SET CITY ='NOIDA'
WHERE EID = 'E0004';

UPDATE EMP SET CITY ='NOIDA'
WHERE EID = 'E0005';

UPDATE EMP SET CITY ='DELHI'
WHERE EID = 'E0002';

UPDATE EMP SET CITY ='DELHI'
WHERE EID = 'E0007';

UPDATE EMP SET CITY ='FARIDABAD'
WHERE EID = 'E0006';

UPDATE EMP SET CITY ='GURGAON'
WHERE EID = 'E0009';

UPDATE EMP SET CITY ='FARIDABAD'
WHERE EID = 'E0010';
----------------------------------------------------------------------------
-- Adding constraints for CITY after update the city 

ALTER TABLE EMP
ADD CONSTRAINT CTY1 CHECK (CITY	IN ('DELHI', 'GURGAON', 'FARIDABAD', 'NOIDA'));

ALTER TABLE EMP
ADD CONSTRAINT UNQ1 UNIQUE (PHONE);

ALTER TABLE EMP
ADD CONSTRAINT EM1 CHECK (EMAIL LIKE '%GMAIL%'OR EMAIL LIKE '%YAHOO%'); 
----------------------------------------------------------------------------
-- To add the DOB constraint need to update the DATE in the EMP TABLE as it is conflict the constraint

UPDATE EMP SET DOB = '1997-05-22'
WHERE EID = 'E0003';

UPDATE EMP SET DOB = '1996-09-15'
WHERE EID = 'E0004';

UPDATE EMP SET DOB = '1994-07-02'
WHERE EID = 'E0005';

UPDATE EMP SET DOB = '1998-05-11'
WHERE EID = 'E0006';

UPDATE EMP SET DOB = '1999-07-04'
WHERE EID = 'E0009';

UPDATE EMP SET DOB = '1992-08-21'
WHERE EID = 'E0010';

----------------------------------------------------------------------------
ALTER TABLE EMP
ADD CONSTRAINT DB1 CHECK (DOB <= '1-Jan-2000');
----------------------------------------------------------------------------
ALTER TABLE EMP_SAL
ADD CONSTRAINT FKID FOREIGN KEY (EID) REFERENCES EMP (EID); 

ALTER TABLE EMP_SAL
ADD CONSTRAINT DT1 CHECK (DEPT IN ('HR', 'MIS', 'OPS', 'IT ADMIN', 'TEMP'));

UPDATE EMP_SAL SET DESI = 'Associate'
WHERE EID = 'E0002';

ALTER TABLE EMP_SAL
ADD CONSTRAINT DG1 CHECK (DESI IN ('Associate', 'DIRECTOR', 'Vice President', 'Manager'));

ALTER TABLE EMP_SAL
ADD CONSTRAINT BS1 CHECK (SALARY >= 20000);
----------------------------------------------------------------------------
-- GETTING ERROR FOR BELOW QUEARY
-- ********************************************************************************
ALTER TABLE EMP_SAL
ADD CONSTRAINT DT2 DEFAULT 'DEPT' FOR TEMP;

ALTER TABLE EMP_SAL
ADD DEPT VARCHAR(20) DEFAULT 'TEMP';

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 4 <--------------------------
----------------------------------------------------------------------------
	-- In the EMP table display : 

	-- CITY WISE COUNT OF EMPLOYEES ARRANGED IN DESCENDING ORDER

	-- DETAILS OF THE EMPLOYEES WHO DOES NOT HAVE AN ACCOUNT ON YAHOO DOMAIN

	-- From the Emp_Sal table display:
	-- DESIGNATION WISE TOTAL COST AND NUMBER OF MEMBERS ARRANGED IN DESCENDING ORDER OF THE TOTAL COST
----------------------------------------------------------------------------

SELECT CITY, COUNT (EID) AS 'CITY COUNT'
FROM EMP
GROUP BY CITY 
ORDER BY COUNT (EID) DESC;

SELECT * FROM EMP 
WHERE EMAIL NOT LIKE '%YAHOO.COM';

SELECT DEPT, DESI, COUNT(EID) AS 'TEAM MEMBER', SUM(SALARY) AS 'TOTAL COST'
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
SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP
INNER JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID
WHERE CITY = 'DELHI';

SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP
LEFT JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID
WHERE SALARY IS NULL;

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
CREATE VIEW EMP_SAL_DETAILS
AS
	SELECT EMP.EID, NAME, DOJ, DEPT, DESI, SALARY AS 'BASIC',
		SALARY * .15 AS 'HRA',
			SALARY * .09 AS 'PF',
				(SALARY + (SALARY * .15) + (SALARY * .09)) AS 'NET',
					((SALARY + (SALARY * .15) + (SALARY * .09)) - (SALARY * .09)) AS GROSS
						FROM EMP
						INNER JOIN EMP_SAL
						ON EMP.EID = EMP_SAL.EID;

SELECT * FROM EMP_SAL_DETAILS;
					
-----------------
-- 			2) CREATE A VIEW TO DISPLAY EID,NAME, DOJ, DESI, DEPT OF ALL THE 
-- 				MANAGERS JOINED IN YEAR 2000.

CREATE VIEW VEMP1 
AS
	SELECT EMP.EID, NAME, DOJ, DESI, DEPT
		FROM EMP
		INNER JOIN EMP_SAL
		ON EMP.EID = EMP_SAL.EID
			WHERE 
			DOJ BETWEEN '2000-01-01' AND '2000-12-31'
				AND DESI = 'MANAGER';

SELECT * FROM VEMP1;
-----------------
-- 			3) CREATE A VIEW TO HOW MANY TEAM MEMBERS ARE THERE IN EACH 
-- 				DEPARTMENTS IN EACH CITY, ALONG WITH THERE TOTAL & AVERAGE SALARY.

CREATE VIEW VEMP2
AS
	SELECT 
	DEPT AS DEPARTMENTS,
	CITY AS CITY,
	COUNT(*) AS TEAM_MEMBERS,
	SUM(SALARY) AS TOTAL_SALARY,
	AVG(SALARY) AS AVERAGE_SALARY
		FROM EMP
		INNER JOIN EMP_SAL
		ON EMP.EID = EMP_SAL.EID
		GROUP BY DEPT, CITY;

SELECT * FROM VEMP2;
-----------------
-- 			4) IN THE INVENTORY STRUCTURE GENERATE A VIEW BILL. IT SHOULD DISPLAY
-- 				OID,ODATE,CNAME,ADDRESS,PHONE,PDESC, PRICE, OQTY, AMOUNT

-->	--> -->  UPDATE IN THE PROJECT INVENTORY .

--			CREATE VIEW BILL
--			AS
--			SELECT
--				ORDERS.OID,
--				ORDERS.ODATE,
--				CUST.CNAME,
--				CUST.CADDRESS,
--				CUST.PHONE,
--				PRODUCT.PDESC, 
--				PRODUCT.PRICE, 
--				ORDERS.OQTY, 
--				(PRODUCT.PRICE * ORDERS.OQTY) AS AMOUNT
--				FROM ORDERS
--				INNER JOIN CUST ON ORDERS.CID = CUST.CID
--				INNER JOIN PRODUCT ON ORDERS.PID = PRODUCT.PID;

-->			SELECT * FROM BILL;
----------------------------------------------------------------------------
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

SELECT DEPT, COUNT(EID) AS 'TEAM SIZE' ,
AVG (SALARY) AS 'AVERAGE SALARY'
FROM EMP_SAL
GROUP BY
DEPT;

-----------------
-- A-2: COUNT OF MANAGERS IN THE COMPANY.

SELECT COUNT (*) AS MANAGER_COUNT 
FROM EMP_SAL 
WHERE DESI = 'MANAGER';

-----------------
-- A-3: MAXIMUM & MINIMUM SALARY OF AN ASSOCIATE.
	
SELECT 
	MIN (SALARY) AS 'MIN SALARY',
	MAX (SALARY) AS 'MAX SALARY'
FROM 
	EMP_SAL
WHERE 
	DESI = 'ASSOCIATE';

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
-- A-5: GENERATE OFFICIAL EMAIL OF THE EMPLOYEE TAKING 1ST CHARATCER OF FIRST 
-- 		NAME , 1ST CHARATCER OF LAST NAME , LAST 3 DIGITS OF EID, FOLLED BY  RCG.COM . 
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

-----------------			-----------------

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
WHERE DESI = 'MANAGER'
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

-- A-1: CREATE A FUNCTION CALC TO PERFORM THE SPECIFIED OPERATION ON THE GIVEN TWO NUMBERS .

CREATE FUNCTION MYCAL (@A AS INT, @B AS INT)
RETURNS INT
AS 
BEGIN 
	DECLARE @Z AS INT;
	SET @Z = @A + @B;
	RETURN @Z
	END;

SELECT DBO.MYCAL (50,20);
-----------------			-----------------

CREATE FUNCTION CAL (@X AS INT, @Y AS INT, @O AS CHAR(1))
RETURNS INT
AS
BEGIN
	DECLARE @Z AS INT;

	IF @O =	'+'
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
		SET @Z = '0';

	RETURN @Z;
END;

SELECT DBO.CAL (50,2, '+');
SELECT DBO.CAL (50,2, '-');
SELECT DBO.CAL (50,2, '*');
SELECT DBO.CAL (50,2, '/');
SELECT DBO.CAL (50,2, '%');


-----------------
-- A-2: FUNCTION TO GENERATE THE EMAIL ID BY ACCEPTING NAME & EID. EMAIL SHOULD CONTAIN 1ST CHARACTER OF 1ST NAME ,
--		1ST CHARACTER OF LAST NAME, LAST 3 DIGITS OF EMP ID FOLLOWED BY @RCG.COM; 

CREATE FUNCTION CMAIL (@ID AS CHAR(5), @N AS VARCHAR(30), @D AS VARCHAR(20))
RETURNS VARCHAR (100)
AS
BEGIN 
	DECLARE @EM AS VARCHAR (100);
	DECLARE @L AS INT;
	DECLARE @S AS INT;
	DECLARE @LN AS VARCHAR (20);

	SET @L = LEN(@N);
	SET @S = CHARINDEX(' ', @N);

	SET @LN = RIGHT (@N, @L - @S);

	SET @EM = UPPER (CONCAT(LEFT(@N,1), @LN, RIGHT(@ID,4), '@', @D, '.COM'));

	RETURN @EM;
END;

SELECT DBO.CMAIL ('E0001', 'NITIN CHAUHAN', 'OUTLOOK');

SELECT EID, NAME, DBO.CMAIL(EID, NAME, 'OUTLOOK') AS 'CORPMAIL'
FROM EMP;


-----------------
-- A-3: FUNCTION TO RETURN EID, NAME, DESI, DEPT ,SALARY OF THE EMPLOYEES OF A SPECIFIED DEPARTMENT.
	
	CREATE FUNCTION ESAL1(@D AS VARCHAR(30))
	RETURNS TABLE 
	AS
	RETURN 
		(SELECT EMP.EID, EMP.NAME, EMP_SAL.DESI, EMP_SAL.DEPT , EMP_SAL.SALARY
		FROM EMP
		INNER JOIN EMP_SAL
		ON 
		EMP.EID = EMP_SAL.EID
		WHERE EMP_SAL.DEPT = @D);

SELECT * FROM DBO.ESAL1('OPS');

-----------------
-- A-4: FUNCTION TO DISPLAY THE NAME , DEPT . DESI , CITY OF THE EMPLOYEES WHO HAVE THE BIRTHDAY IN THE CURRENT MONTH.

CREATE FUNCTION EBDAY()
	RETURNS TABLE 
	AS
	RETURN 
		(SELECT EMP.EID, EMP.NAME,EMP.CITY, EMP_SAL.DESI, EMP_SAL.DEPT 
		FROM EMP
		INNER JOIN EMP_SAL
		ON 
		EMP.EID = EMP_SAL.EID
		WHERE MONTH(DOB) = MONTH(GETDATE()));

SELECT * FROM DBO.EBDAY();

-----------------
-- A-5: FUNCTION TO DISPLAY THE NAME, DEPT & DOJ OF EMPLOYEES WHO HAVE COMPLETED 5 YEARS IN THE COMPANY.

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

SELECT EMP.EID, EMP.NAME, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP_SAL
INNER JOIN
EMP
ON
EMP.EID = EMP_SAL.EID
WHERE EMP_SAL.DESI = 'MANAGER';

-----------------			-----------------
SELECT 
    e.EID, 
    e.NAME, 
    s.DOJ, 
    s.DEPT, 
    s.DESI, 
    s.SALARY
FROM EMP e
JOIN EMP_SAL s 
    ON e.EID = s.EID
WHERE s.DESI = 'MANAGER';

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
-- A-4 : DISPLAY THE EID, NAME, CITY, DOJ, DEPT, DESI & SALARY OF THE TEAM MEMBERS OF DAVID (THOR) & RAMESH GUPTA (KOMAL).


-- USE THREE LEVEL SUB-QUERY TO SOLVE THIS
-- FIND THE EID OF DAVID & RAMESH
-- FETCH DEPT -- EMP ID 

SELECT EMP.EID, NAME, CITY, DOJ, DEPT, DESI, SALARY
FROM EMP 
INNER JOIN EMP_SAL
ON EMP.EID = EMP_SAL.EID
WHERE EMP.EID IN (SELECT EID FROM EMP_SAL 
WHERE DEPT IN (SELECT DEPT FROM EMP_SAL 
		WHERE EID IN (SELECT EID FROM EMP WHERE NAME IN ('THOR AUDIN' , 'KOMAL SHARMA'))));

----------------------------------------------------------------------------
-- A-5: CREATE A TRAINING TABLE CONTAINING EID, NAME, DEPT. INSERT THE DETAILS OF OPS TEAM MEMBERS IN THE TRAINING TABLE.

CREATE TABLE TRANING 
(
EID CHAR(20),
NAME VARCHAR (30),
DEPT VARCHAR (20)
);

INSERT INTO TRANING (EID, NAME, DEPT)
VALUES('E0020', 'GOVIND', 'OPS');

INSERT INTO TRANING 
VALUES('E0021', 'VIKRAM RAJPUT', 'OPS');

INSERT INTO TRANING 
VALUES('E0022', 'MANOJ AGGRAWAL', 'DIRECTOR');

SELECT * FROM TRANING;

----------------------------------------------------------------------------
-- A-6: DETAILS OF DIRECTORS SHOULD BE DELETED FROM THE TRAINING TABLE.

	--> Optional Safety Check Before Deleting:

SELECT EMP.EID, EMP.NAME, EMP.CITY, EMP_SAL.DOJ, EMP_SAL.DEPT, EMP_SAL.DESI, EMP_SAL.SALARY
FROM EMP 
INNER JOIN EMP_SAL ON EMP.EID = EMP_SAL.EID
WHERE EMP.EID IN (
    SELECT EID 
    FROM EMP_SAL 
    WHERE DESI = 'DIRECTOR'
);


	--> SQL Server Query to Delete Directors from TRANING

DELETE FROM TRANING WHERE DEPT = 'DIRECTOR';
SELECT * FROM TRANING;

----------------------------------------------------------------------------
-- A-7: DISPLAY THE SALARY DETAILS OFF ALL EMPLOYES IF ANY OF THE TEAM MEMBER HAS SALARY MORE THAN 200000

SELECT E.EID, E.NAME, E.CITY, S.DOJ, S.DEPT, S.DESI, S.SALARY
FROM EMP E
JOIN EMP_SAL S
ON E.EID = S.EID
WHERE EXISTS (SELECT 1 FROM EMP_SAL WHERE SALARY > 200000);

-----------------			-----------------

SELECT E.EID, E.NAME, E.CITY, S.DOJ, S.DEPT, S.DESI, S.SALARY
FROM EMP E
JOIN EMP_SAL S
ON E.EID = S.EID
WHERE EXISTS (SELECT 1 FROM EMP_SAL WHERE SALARY < 200000);


----------------------------------------------------------------------------
----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 10 <--------------------------
----------------------------------------------------------------------------
-- A-1 :  CREATE BELOW PROCEDURES IN THE INVENTORY DATABASE AS SPECIFIED :

--			ADDSUPPLIER – SHOULD ADD THE SUPPLIER IN THE SUPLIER TABLE AND  
-- 			DISPLAY THE DETAILS OF THE NEW SUPPLIER ADDED.
			
--			ADDPRO – SHOULD ADD THE PRODUCT IN THE PRODUCT TABLE AND  DISPLAY THE  
--			DETAILS OF THE NEW PRODUCT ADDED.
			
--			ADDCUST – SHOULD ADD THE CUSTOMER IN THE CUSTOMER TABLE AND  DISPLAY THE  
--			DETAILS OF THE NEW CUSTOMER ADDED.
			
--			ADDORDER – SHOULD ADD THE ORDER IN THE ORDERS TABLE AND  DISPLAY THE  DETAILS 
--			OF THE ORDER. ORDER DATE  SHOULD BE CURRENT DATE AND SHOULD COME AUTOMATICALLY.

----------------------------------------------------------------------------
----------------------------------------------------------------------------
--	ADDSUPPLIER – SHOULD ADD THE SUPPLIER IN THE SUPLIER TABLE AND DISPLAY THE DETAILS OF THE NEW SUPPLIER ADDED.
----------------------------------------------------------------------------

CREATE PROCEDURE ADDSUPPLIER 
@SID AS INT, 
@SN AS VARCHAR (50), 
@SAD AS VARCHAR (50), 
@SCT AS VARCHAR (50), 
@SPH AS CHAR (20), 
@SEM AS VARCHAR (50)
AS
BEGIN
SET NOCOUNT ON 

	INSERT INTO SUPPLIER
	VALUES (@SID, @SN, @SAD, @SCT, @SPH, @SEM);

SELECT * FROM SUPPLIER WHERE SID = @SID ;
END;

-----------------			-----------------
ALTER PROCEDURE ADDSUPPLIER 
@SID AS VARCHAR (10), 
@SN AS VARCHAR (50), 
@SAD AS VARCHAR (50), 
@SCT AS VARCHAR (50), 
@SPH AS CHAR (20), 
@SEM AS VARCHAR (50)
AS
BEGIN
SET NOCOUNT ON 

	INSERT INTO SUPPLIER
	VALUES (@SID, @SN, @SAD, @SCT, @SPH, @SEM);

SELECT * FROM SUPPLIER WHERE SID = @SID ;
END;
-----------------			-----------------
			-- INSERTING RECORDS 

ADDSUPPLIER
'S0011', 
'UFAIRIA STORE', 
'12, UFAIRIA NOIDA EXTENTION', 
'NOIDA', 
'9866325147', 
'ufi1233@yahoo.com';

ADDSUPPLIER 'S0012', 'OLIAN', '21, 43 STREET TOWN CENTRAL', 'GURUGRAM', '7896541239', 'olian456@gmail.com';

----------------------------------------------------------------------------
-- ADDPRO – SHOULD ADD THE PRODUCT IN THE PRODUCT TABLE AND DISPLAY DETAILS OF THE NEW PRODUCT ADDED.
----------------------------------------------------------------------------

CREATE PROCEDURE ADDPRO
@PID AS VARCHAR (10),
@PDESC AS VARCHAR (30),
@PRICE AS VARCHAR (40),
@PCAT AS VARCHAR (20),
@PSID AS VARCHAR (10)
AS
BEGIN 
SET NOCOUNT ON 

	INSERT INTO PRODUCT 
	VALUES (@PID, @PDESC, @PRICE, @PCAT, @PSID);

SELECT * FROM PRODUCT WHERE PID = @PID;
END;

-----------------			-----------------
			-- INSERTING RECORDS 

ADDPRO 'P0011', 'OLED DISPLAY', '25000', 'IT', 'S0011';

ADDPRO
'P0012',
'i7 PROCESSOR',
'45000',
'HC',
'S0012';

----------------------------------------------------------------------------
-- ADDCUST – SHOULD ADD THE CUSTOMER IN THE CUSTOMER TABLE AND  DISPLAY THE DETAILS OF THE NEW CUSTOMER ADDED.
----------------------------------------------------------------------------

CREATE PROCEDURE ADDCUST
@CID AS VARCHAR (10),
@CNAME AS VARCHAR (30),
@CADD AS VARCHAR (50),
@CCITY AS VARCHAR (30),
@CPH AS VARCHAR (20),
@CEM AS VARCHAR (50),
@CDOB AS DATE 
AS
BEGIN
SET NOCOUNT ON 

	INSERT INTO CUST
	VALUES (@CID, @CNAME, @CADD, @CCITY, @CPH, @CEM, @CDOB);

	SELECT * FROM CUST WHERE CID = @CID;
END;

-----------------			-----------------
			-- INSERTING RECORDS 

ADDCUST 
'C0011',
'AKASHITA TRIVEDI',
'K-5, ELDICO ARENA',
'BANGALORE',
'9988776655',
'akaluv786@gmail.com',
'1999-09-14';

ADDCUST 'C0012', 'GUNJAN', 'M-12/5, SHIVAJI INSTITUTE', 'PUNE', '9966554488', 'gunanaya852@yahoo.com', '1995-12-31';

----------------------------------------------------------------------------
-- ADDORDER – SHOULD ADD THE ORDER IN THE ORDERS TABLE AND DISPLAY THE DETAILS OF THE ORDER. 
-- ORDER DATE SHOULD BE CURRENT DATE AND SHOULD COME AUTOMATICALLY.
----------------------------------------------------------------------------

CREATE PROCEDURE ADDORDER 
    @OID VARCHAR(10),
    @OPID VARCHAR(10),
    @OCID VARCHAR(10), 
    @OQTY INT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO ORDERS (OID, PID, CID, OQTY, ODATE)
    VALUES (@OID, @OPID, @OCID, @OQTY, GETDATE());

    SELECT * FROM ORDERS WHERE OID = @OID;
END;
-----------------			-----------------
			-- INSERTING RECORDS 

ADDORDER 
'O0006',
'P0006',
'C0011',
'15';

ADDORDER 'O0007', 'P0011', 'C0012', '7';

----------------------------------------------------------------------------
-------------------------> ASSIGNMENT - 11 <--------------------------
----------------------------------------------------------------------------
-- A-1 : CREATE A FUNCTION FOR AUTOGENERATION OF 5 CHARACTERS ALPHA NUMERIC ID. IT
--		 SHOULD ACCEPT 2 PARAMETERS A CHARACTER AND THE NUMBER AND RETURN THE ID BY
--		 CONCANATING THE CHARACTER , REQUIRED ZEROS AND THE SPECIFIED NUMBER.
	
--		 RECREATE BELOW PROCEDURES IN THE INVENTORY DATABASE AS SPECIFIED (ALL THE ID s SHOULD BE
--		 AUTOMATICALLY GENERATED USING ABOVE CREATED FUNCTION AND SEQUENCES) :

--		 ADDSUPPLIER– SHOULD ADD THE SUPPLIER IN THE SUPLIER TABLE AND DISPLAY THE DETAILS OFTHE
--		 NEW SUPPLIER ADDED.

--		 ADDPRO– SHOULD ADD THE PRODUCT IN THE PRODUCT TABLE AND DISPLAY THE DETAILS OF THE
--		 NEW PRODUCT ADDED.

--		 ADDCUST– SHOULD ADD THE CUSTOMER IN THE CUSTOMER TABLE AND DISPLAY THE DETAILS OF
--		 THE NEW CUSTOMER ADDED.

--		 ADDORDER– SHOULD ADD THE ORDER IN THE ORDERS TABLE AND DISPLAY THE DETAILS OF THE
--		 ORDER. ORDER DATE SHOULD BE CURRENT DATE AND SHOULD COME AUTOMATICALLY
----------------------------------------------------------------------------





----------------------------------------------------------------------------
USE DEMO;

SELECT * FROM EMP_SAL;
SELECT * FROM EMP;

----------------------------------------------------------------------------
