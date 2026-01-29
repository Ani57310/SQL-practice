drop table product;

REM Q1: Create PRODUCT table with primary key constraint
CREATE TABLE product(
      pid VARCHAR(15) CONSTRAINT prod_pk PRIMARY KEY,
      food CHAR(20),
      flavour CHAR(20),
      price NUMBER(6,2)
);

REM Q1: Insert first row without specifying column names
INSERT INTO product VALUES(
    '20-BC-C-10',
    'Chocolate',
    'Cake',
    8.95
);

REM Q2: Insert second row by explicitly listing column names
INSERT INTO product (pid, food, flavour, price)
VALUES (
    '20-BC-L-10',
    'Lemon',
    'Cake',
    8.95
);

REM Q2: Insert third row by explicitly listing column names
INSERT INTO product (pid, food, flavour, price)
VALUES (
     '20-CA-7.5',
     'Casino',
     'Cake',
     15.95
);

REM Q4 & Q5: Execute script to load next seven rows
@C:\Users\AniruthSSN\Documents\4thSem\DBMS\A2\loadproduct.sql;

REM Q3 & Q5: Display populated tuples
SELECT * FROM product;

REM Q6: Update price of product with pid = '24-8x10'
UPDATE product 
SET price = 32.00 
WHERE pid = '24-8x10';

REM Q6: Verify updated price
SELECT * FROM product 
WHERE pid = '24-8x10';

REM Q7 (incorrect attempt – retained for learning): Update Eclair products ending with C
UPDATE product 
SET price = price * 1.10 
WHERE flavour = 'Eclair' AND food LIKE '%C';

REM Q7: Correct update – increase price by 10% for Eclair products starting with C
UPDATE product 
SET price = price * 1.10 
WHERE flavour = 'Eclair' AND food LIKE 'C%';

REM Q7: Verify updated Eclair products
SELECT * FROM product 
WHERE flavour = 'Eclair' AND food LIKE 'C%';

REM Q8: Delete all Blueberry food items
DELETE FROM product 
WHERE food = 'Blueberry';

REM Q9: Confirm changes to the table
SELECT * FROM product;

REM Q10: Commit all changes so far
COMMIT;

REM Q11: Insert last row using script file
@C:\Users\AniruthSSN\Documents\4thSem\DBMS\A2\loadproduct1.sql;

REM Q12: Confirm insertion of last row
SELECT * FROM product 
WHERE pid = '90-CH-PF';

REM Q13: Rollback to discard the recently inserted row
ROLLBACK;

REM Q13: Verify rollback
SELECT * FROM product 
WHERE pid = '90-CH-PF';

REM Q14: Repeat insertion of last row
@C:\Users\AniruthSSN\Documents\4thSem\DBMS\A2\loadproduct1.sql;

REM Q14 (explicit insert shown again)
INSERT INTO PRODUCT 
VALUES ('90-CH-PF', 'Chocolate', 'Tart', 3.75);

REM Q14: Verify insertion
SELECT * FROM PRODUCT 
WHERE pid = '90-CH-PF';

REM Q15: Create a SAVEPOINT
SAVEPOINT sp1;

REM Q16: Delete all rows from PRODUCT table
DELETE FROM product;

REM Q17: Confirm table is empty
SELECT * FROM PRODUCT;

REM Q18: Rollback DELETE operation using SAVEPOINT
ROLLBACK TO sp1;

REM Q18: Confirm restored rows
SELECT * FROM product;

REM Q20: Commit the restored data
COMMIT;

REM Q21: Display products with price 3.25 OR Apple Tart
SELECT * FROM product 
WHERE price = 3.25 
OR (food = 'Apple' AND flavour = 'Tart');

REM Q22: Products with price 3.25 and food containing letter 'e'
SELECT * FROM product 
WHERE price = 3.25 
AND food LIKE '%e%';

REM Q23: Products whose food name starts with V, N, or T
SELECT * FROM product 
WHERE food LIKE 'V%' 
OR food LIKE 'N%' 
OR food LIKE 'T%';

REM Q24: Display unique flavours
SELECT DISTINCT flavour 
FROM product;

REM Q25: Display products in ascending order of price
SELECT * FROM product 
ORDER BY price ASC;

REM Q26: Add expiry_date column to PRODUCT table
ALTER TABLE PRODUCT 
ADD expiry_date DATE;

REM Q26: Update expiry date to 5 days from system date
UPDATE PRODUCT 
SET expiry_date = SYSDATE + 5;

REM Q26: Display final table with expiry date
SELECT * FROM PRODUCT;

REM Q26: Commit final changes
COMMIT;
