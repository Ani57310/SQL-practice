REM ============================
REM BEFORE ALTER
REM ============================
DESC Reservations;

REM Add new column
ALTER TABLE Reservations ADD No_kids NUMBER;

REM ============================
REM AFTER ALTER
REM ============================
DESC Reservations;

UPDATE Reservations
SET No_kids = 4
WHERE Res_ID = 'R1';

UPDATE Reservations
SET No_kids = 20
WHERE Res_ID = 'R2';

SELECT * FROM Reservations;

REM ============================
REM BEFORE ALTER
REM ============================
DESC Tourist;

ALTER TABLE Tourist RENAME COLUMN Phone TO Contact_Number;

DESC Tourist;

ALTER TABLE Tourist MODIFY Name CHAR(50);

DESC Tourist;

ALTER TABLE Tourist DROP COLUMN DOB;

DESC Tourist;

REM ============================
REM AFTER ALTER
REM ============================
DESC Tourist;

SELECT * FROM Tourist;

REM ============================
REM BEFORE CONSTRAINT CHANGE
REM ============================
DESC Sailor;

ALTER TABLE Sailor DROP CONSTRAINT s_chk2;

DESC Sailor;

REM Trying to add rating D
INSERT INTO Sailor VALUES ('S3','Rahul','D','10-mar-1992');

ALTER TABLE Sailor
ADD CONSTRAINT s_chk2
CHECK (Rating IN ('A','B','C','D'));

INSERT INTO Sailor VALUES ('S3','Rahul','D','10-mar-1992');

REM ============================
REM AFTER CONSTRAINT CHANGE
REM ============================
DESC Sailor;

SELECT * FROM Sailor;

REM ============================
REM BEFORE CHANGE
REM ============================
DESC Payment;

SELECT * FROM Payment;

REM Drop old constraint
ALTER TABLE Payment DROP CONSTRAINT p_chk3;

REM Modify column size
ALTER TABLE Payment MODIFY Status CHAR(10);

REM Update existing values FIRST
UPDATE Payment SET Status = 'Pending' WHERE Status = 'PEND';
UPDATE Payment SET Status = 'Paid' WHERE Status = 'PAID';

REM Add new CHECK constraint
ALTER TABLE Payment
ADD CONSTRAINT p_chk3
CHECK (Status IN ('Paid','Cancelled','Pending','Refunded'));

REM ============================
REM AFTER CHANGE
REM ============================
DESC Payment;
SELECT * FROM Payment;

REM ============================
REM BEFORE CHANGE
REM ============================
DESC Reservations;

REM Attempt to delete parent reservation
DELETE FROM Boat WHERE Boat_ID = 'B1';

ALTER TABLE Reservations DROP CONSTRAINT r_fk1; 
ALTER TABLE Reservations DROP CONSTRAINT r_fk2; 
ALTER TABLE Reservations ADD CONSTRAINT r_fk1 FOREIGN KEY(Sailor_ID) REFERENCES Sailor(Sailor_ID) ON DELETE CASCADE; 
ALTER TABLE Reservations ADD CONSTRAINT r_fk2 FOREIGN KEY(Boat_ID) REFERENCES Boat(Boat_ID) ON DELETE CASCADE; 

REM ============================
REM AFTER CHANGE
REM ============================
DESC Reservations;
DELETE FROM Boat WHERE Boat_ID = 'B1';

REM ============================
REM BEFORE CHANGE
REM ============================
DESC Payment;

SELECT * FROM Boat;
SELECT * FROM Reservations;
SELECT * FROM Payment;

ALTER TABLE Payment DROP CONSTRAINT p_fk; 
ALTER TABLE Payment ADD CONSTRAINT p_fk FOREIGN KEY(Reservation_ID) REFERENCES Reservations(Res_ID) ON DELETE SET NULL;

REM ============================
REM AFTER CHANGE
REM ============================
DESC Payment;

DELETE FROM Boat WHERE Boat_ID = 'B1';

SELECT * FROM Boat;
SELECT * FROM Reservations;
SELECT * FROM Payment;

desc boat;
desc sailor;
desc tourist;
desc reservations; 
desc payment; 

select * from boat; 
select * from sailor; 
select * from tourist; 
select * from reservations; 
select * from payment;
