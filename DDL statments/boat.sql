DROP TABLE Payment;
DROP TABLE Reservations;
DROP TABLE Tourist;
DROP TABLE Sailor;
DROP TABLE Boat;

REM =========================================================
REM TABLE: BOAT
REM =========================================================
CREATE TABLE Boat(
    Boat_ID VARCHAR(2)
        CONSTRAINT b_pk PRIMARY KEY
        CONSTRAINT b_chk1 CHECK (Boat_ID LIKE 'B%'),
    Name CHAR(10),
    Type CHAR(4)
        CONSTRAINT b_chk2 CHECK (Type IN ('LUX','CAR','CRU')),
    Max_capacity NUMBER,
    Price_per_seat NUMBER,
    Colour CHAR(10)
);

REM Describe table structure
DESC Boat;

REM ---------------------------------------------------------
REM Valid Insertions into Boat
REM ---------------------------------------------------------


INSERT INTO Boat VALUES ('B1','Dutchman','CRU',120,350,'Brown');



INSERT INTO Boat VALUES ('B2','BlackPearl','LUX',57,799,'Black');

REM Verify insertion


SELECT * FROM Boat;

REM ---------------------------------------------------------
REM Constraint Violations on Boat
REM ---------------------------------------------------------
REM PRIMARY KEY violation (duplicate key)
INSERT INTO Boat VALUES ('B2','Papaya','LUX',57,799,'Red');

REM NOT NULL violation (PRIMARY KEY implies NOT NULL)
INSERT INTO Boat VALUES (NULL,'Papaya','LUX',57,799,'Red');

REM CHECK constraint violation (invalid Type)
INSERT INTO Boat VALUES ('B3','Papaya','MAT',57,799,'Red');



REM =========================================================
REM TABLE: SAILOR
REM =========================================================
CREATE TABLE Sailor(
    Sailor_ID VARCHAR(2)
        CONSTRAINT s_pk PRIMARY KEY
        CONSTRAINT s_chk1 CHECK (Sailor_ID LIKE 'S%'),
    Name CHAR(10),
    Rating CHAR(1)
        CONSTRAINT s_chk2 CHECK (Rating IN ('A','B','C')),
    DOB DATE
);

REM Describe table structure
DESC Sailor;

REM ---------------------------------------------------------
REM Valid Insertions into Sailor
REM ---------------------------------------------------------



INSERT INTO Sailor VALUES ('S2','Kumar','B','01-feb-2000');




INSERT INTO Sailor VALUES ('S1','Kuldeep','A','13-mar-1992');

REM Verify insertion
SELECT * FROM Sailor;

REM ---------------------------------------------------------
REM Constraint Violations on Sailor
REM ---------------------------------------------------------
REM PRIMARY KEY violation (duplicate key)
INSERT INTO Sailor VALUES ('S1','Kuldeep','A','13-mar-1992');

REM CHECK constraint violation (invalid Rating)
INSERT INTO Sailor VALUES ('S3','Kuldeep','Z','13-mar-1992');

REM CHECK constraint violation (pattern mismatch)
INSERT INTO Sailor VALUES ('K1','Kuldeep','B','13-mar-1992');

REM NOT NULL violation (PRIMARY KEY)
INSERT INTO Sailor VALUES (NULL,'Kuldeep','B','13-mar-1992');



REM =========================================================
REM TABLE: TOURIST
REM =========================================================
CREATE TABLE Tourist(
    Tourist_No VARCHAR(2)
        CONSTRAINT t_pk PRIMARY KEY
        CONSTRAINT t_chk CHECK (Tourist_No LIKE 'T%'),
    Name CHAR(20),
    Address VARCHAR(50),
    DOB DATE,
    Phone INT CONSTRAINT t_uq UNIQUE
);

REM Describe table structure
DESC Tourist;

REM ---------------------------------------------------------
REM Valid Insertions into Tourist
REM ---------------------------------------------------------



INSERT INTO Tourist VALUES ('T1','Adam','17th cross, NYC','12-dec-1987',9893031229);




INSERT INTO Tourist VALUES ('T2','Manny','4th avenue, IST','01-feb-1993',9995584220);

REM Verify insertion
SELECT * FROM Tourist;

REM ---------------------------------------------------------
REM Constraint Violations on Tourist
REM ---------------------------------------------------------
REM NOT NULL / PRIMARY KEY violation
INSERT INTO Tourist VALUES (NULL,'Adam','17th cross, NYC','12-dec-1987',9893031229);

REM PRIMARY KEY violation (duplicate)
INSERT INTO Tourist VALUES ('T1','Adam','17th cross, NYC','12-dec-1987',9893031229);

REM CHECK constraint violation (pattern mismatch)
INSERT INTO Tourist VALUES ('C1','Adam','17th cross, NYC','12-dec-1987',9893031229);

REM UNIQUE constraint violation
INSERT INTO Tourist VALUES ('T3','Watts','12th cross, NYC','11-nov-1987',9893031229);



REM =========================================================
REM TABLE: RESERVATIONS
REM =========================================================
CREATE TABLE Reservations(
    Res_ID VARCHAR2(2)
        CONSTRAINT r_pk PRIMARY KEY
        CONSTRAINT r_chk CHECK (Res_ID LIKE 'R%'),
    Boat_ID VARCHAR2(2)
        CONSTRAINT r_fk1 REFERENCES Boat(Boat_ID),
    Sailor_ID VARCHAR2(2)
        CONSTRAINT r_fk2 REFERENCES Sailor(Sailor_ID),
    Tourist_ID VARCHAR(2)
	CONSTRAINT r_fk3 REFERENCES Tourist(Tourist_No),
    Sail_Date DATE CONSTRAINT r_nn1 NOT NULL,
    Reserve_Date DATE CONSTRAINT r_nn2 NOT NULL,
    No_People NUMBER,
    CONSTRAINT r_unique_booking UNIQUE (Boat_ID, Sailor_ID, Sail_Date),
    CONSTRAINT r_advance CHECK (Sail_Date - Reserve_Date >= 12)
);

REM Describe table structure
DESC Reservations;

REM ---------------------------------------------------------
REM Valid Insertions into Reservations
REM ---------------------------------------------------------



INSERT INTO Reservations VALUES ('R1','B2','S1','T1','30-may-2026','12-jan-2026',12);



INSERT INTO Reservations VALUES ('R2','B1','S2','T2','20-may-2026','12-jan-2026',67);

REM Verify insertion
SELECT * FROM Reservations;

REM ---------------------------------------------------------
REM Constraint Violations on Reservations
REM ---------------------------------------------------------
REM CHECK constraint (advance booking violation)
INSERT INTO Reservations VALUES ('R3','B1','S2','T1','23-may-2026','20-may-2026',67);

REM PRIMARY KEY / NOT NULL violation
INSERT INTO Reservations VALUES (NULL,'B1','S2','T1','20-may-2026','12-jan-2026',67);

REM CHECK constraint (pattern mismatch)
INSERT INTO Reservations VALUES ('D1','B1','S2','T1','20-may-2026','12-jan-2026',67);

REM UNIQUE constraint violation (same boat, sailor, date)
INSERT INTO Reservations VALUES ('R4','B1','S2','T1','20-may-2026','12-jan-2026',67);

REM FOREIGN KEY violation (invalid Boat_ID)
INSERT INTO Reservations VALUES ('R5','B3','S2','T1','20-may-2026','12-jan-2026',67);

REM FOREIGN KEY violation (invalid Sailor_ID)
INSERT INTO Reservations VALUES ('R6','B1','S3','T1','20-may-2026','12-jan-2026',67);

REM NOT NULL violation
INSERT INTO Reservations VALUES ('R7','B1','S1','T1',NULL,NULL,67);



REM =========================================================
REM TABLE: PAYMENT
REM =========================================================
CREATE TABLE Payment(
    Payment_ID VARCHAR2(2)
        CONSTRAINT p_pk PRIMARY KEY
        CONSTRAINT p_chk1 CHECK (Payment_ID LIKE 'P%'),
    Reservation_ID VARCHAR2(2)
        CONSTRAINT p_fk REFERENCES Reservations(Res_ID),
    Amount NUMBER(8,2),
    Payment_Date DATE CONSTRAINT p_nn NOT NULL,
    Pay_mode VARCHAR2(10)
        CONSTRAINT p_chk2 CHECK (Pay_mode IN ('Cash','Card','UPI','Online')),
    Status CHAR(4)
        CONSTRAINT p_chk3 CHECK (Status IN ('PAID','PEND','FAIL')),
    CONSTRAINT p_uq UNIQUE (Reservation_ID)
);

REM Describe table structure
DESC Payment;

REM ---------------------------------------------------------
REM Valid Insertions into Payment
REM ---------------------------------------------------------



INSERT INTO Payment VALUES ('P1','R1',9588,'12-apr-2026','Card','PEND');



INSERT INTO Payment VALUES ('P2','R2',23450,'01-apr-2026','Online','PAID');

REM Verify insertion
SELECT * FROM Payment;

REM ---------------------------------------------------------
REM Constraint Violations on Payment
REM ---------------------------------------------------------
REM CHECK constraint violation (pattern mismatch)
INSERT INTO Payment VALUES ('D2','R2',23450,'01-apr-2026','Online','PAID');

REM PRIMARY KEY violation
INSERT INTO Payment VALUES ('P2','R2',23450,'01-apr-2026','Online','PAID');

REM NOT NULL violation (PRIMARY KEY)
INSERT INTO Payment VALUES (NULL,'R2',23450,'01-apr-2026','Online','PAID');

REM UNIQUE constraint violation
INSERT INTO Payment VALUES ('P3','R2',23450,'01-apr-2026','Online','PAID');

REM FOREIGN KEY violation
INSERT INTO Payment VALUES ('P4','R9',23450,'01-apr-2026','Online','PAID');

REM NOT NULL violation
INSERT INTO Payment VALUES ('P5','R1',23450,NULL,'Online','PAID');

REM CHECK constraint violation (invalid pay mode)
INSERT INTO Payment VALUES ('P6','R1',23450,'01-apr-2026','Netbank','PAID');

REM CHECK constraint violation (invalid status)
INSERT INTO Payment VALUES ('P7','R1',23450,'01-apr-2026','Online','DONE');
