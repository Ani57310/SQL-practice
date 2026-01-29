create table boat(
boat_id varchar2(4) constraint bid_pk primary key constraint bid_b check (boat_id like 'B%'),
boat_name varchar2(20),
type varchar2(3) constraint boat_type check(type in ('LUX','CAR','CRU')),
capacity number(4),
price number(6),
color varchar2(10));

desc boat;

create table sailor(
sailor_id varchar2(4) constraint sid_pk primary key constraint sid_s check (sailor_id like 'S%'),
sailor_name varchar2(10),
rating varchar(2) constraint rating_abc check (rating in ('A','B','C')),
sailor_dob date);

desc sailor;

create table tourist(
tourist_id varchar2(4) constraint tid_pk primary key constraint tid_t check (tourist_id like 'T%'),
tourist_name varchar2(10),
address varchar2(20),
phone number(10) constraint ph_uni unique );

desc tourist;

CREATE TABLE RESERVATION(
RESV_ID VARCHAR2(5) CONSTRAINT RESV_PK PRIMARY KEY CONSTRAINT RESV_CHK CHECK(RESV_ID LIKE 'R%'),
BOAT_ID VARCHAR2(5) CONSTRAINT BID_FK REFERENCES BOAT(BOAT_ID) ON DELETE CASCADE,
SAILOR_ID VARCHAR2(5) CONSTRAINT SID_FK REFERENCES SAILOR(SAILOR_ID) ON DELETE CASCADE,
TOURIST_ID VARCHAR2(5) CONSTRAINT TID_FK REFERENCES TOURIST(TOURIST_ID) ON DELETE CASCADE,
RESV_DATE DATE ,
SAIL_DATE DATE CONSTRAINT SDATE_NN NOT NULL,
NO_OF_PEOPLE NUMBER(3),
NO_OF_CHILDREN NUMBER(3),
CONSTRAINT ADVBOOK_CHK CHECK(SAIL_DATE <= RESV_DATE+12),
CONSTRAINT UNI_BOOK UNIQUE(BOAT_ID, SAILOR_ID,SAIL_DATE)
);

desc reservation;

create table payment(
p_id varchar2(4) constraint pid_pk primary key constraint pid_c check (p_id like 'P%'),
resv_id varchar2(4) constraint rid_fk references reservation(resv_id),
amount decimal(10,2),
p_date DATE,
p_mode varchar2(10),
p_status varchar2(10));

desc payment;