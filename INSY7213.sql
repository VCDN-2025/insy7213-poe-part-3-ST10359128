-- Q1 Setup 
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE DONATION CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE BIKE CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE DONOR CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE VOLUNTEER CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
ALTER SESSION SET NLS_DATE_FORMAT = 'DD-MON-YYYY';

CREATE TABLE VOLUNTEER (
  VOL_ID     VARCHAR2(10) CONSTRAINT PK_VOL PRIMARY KEY,
  VOL_FNAME  VARCHAR2(30) CONSTRAINT NN_VOL_FNAME NOT NULL,
  VOL_SNAME  VARCHAR2(30) CONSTRAINT NN_VOL_SNAME NOT NULL,
  CONTACT    VARCHAR2(15) CONSTRAINT NN_VOL_CONTACT NOT NULL,
  ADDRESS    VARCHAR2(100),
  EMAIL      VARCHAR2(50)
);

CREATE TABLE DONOR (
  DONOR_ID     VARCHAR2(10) CONSTRAINT PK_DONOR PRIMARY KEY,
  DONOR_FNAME  VARCHAR2(30) CONSTRAINT NN_DONOR_FNAME NOT NULL,
  DONOR_LNAME  VARCHAR2(30) CONSTRAINT NN_DONOR_LNAME NOT NULL,
  CONTACT_NO   VARCHAR2(15) CONSTRAINT NN_DONOR_CONTACT NOT NULL,
  EMAIL        VARCHAR2(50)
);

CREATE TABLE BIKE (
  BIKE_ID       VARCHAR2(10) CONSTRAINT PK_BIKE PRIMARY KEY,
  DESCRIPTION   VARCHAR2(50) CONSTRAINT NN_BIKE_DESC NOT NULL,
  BIKE_TYPE     VARCHAR2(30) CONSTRAINT NN_BIKE_TYPE NOT NULL,
  MANUFACTURER  VARCHAR2(30) CONSTRAINT NN_BIKE_MFR  NOT NULL
);


CREATE TABLE DONATION (
  DONATION_ID    NUMBER        CONSTRAINT PK_DONATION PRIMARY KEY,
  DONOR_ID       VARCHAR2(10)  CONSTRAINT NN_DONATION_DONOR   NOT NULL,
  BIKE_ID        VARCHAR2(10)  CONSTRAINT NN_DONATION_BIKE    NOT NULL,
  VALUE          NUMBER(10,2)  CONSTRAINT CK_DONATION_VALUE   CHECK (VALUE > 0),
  VOLUNTEER_ID   VARCHAR2(10)  CONSTRAINT NN_DONATION_VOL     NOT NULL,
  DONATION_DATE  DATE          CONSTRAINT NN_DONATION_DATE    NOT NULL,
  CONSTRAINT FK_DONATION_DONOR  FOREIGN KEY (DONOR_ID)     REFERENCES DONOR(DONOR_ID),
  CONSTRAINT FK_DONATION_BIKE   FOREIGN KEY (BIKE_ID)      REFERENCES BIKE(BIKE_ID),
  CONSTRAINT FK_DONATION_VOL    FOREIGN KEY (VOLUNTEER_ID) REFERENCES VOLUNTEER(VOL_ID)
);

INSERT INTO VOLUNTEER VALUES ('VOL101','Kenny','Temba','0677277521','10 Sands Road','kennyt@bikerus.com');
INSERT INTO VOLUNTEER VALUES ('VOL102','Mamelodi','Marks','0737377522','20 Langes Street','mamelodim@bikerus.com');
INSERT INTO VOLUNTEER VALUES ('VOL103','Ada','Andrews','0817117523','31 Williams Street','adanyaa@bikerus.com');
INSERT INTO VOLUNTEER VALUES ('VOL104','Evans','Tambala','0697215244','1 Free Road','evanst@bikerus.com');
INSERT INTO VOLUNTEER VALUES ('VOL105','Xolani','Samson','0727122255','12 Main Road','xolanis@bikerus.com');


INSERT INTO DONOR VALUES ('DID11','Jeff','Wanya','0827172250','wanyajeff@ymail.com');
INSERT INTO DONOR VALUES ('DID12','Sthembeni','Pisho','0837865670','sthepisho@ymail.com');
INSERT INTO DONOR VALUES ('DID13','James','Temba','0878978650','jimmy@ymail.com');
INSERT INTO DONOR VALUES ('DID14','Luramo','Misi','0826575650','luramoM@ymail.com');
INSERT INTO DONOR VALUES ('DID15','Abraham','Xolani','0797656430','axolani@ymail.com');
INSERT INTO DONOR VALUES ('DID16','Rumi','Jones','0668899221','rjones@true.com');
INSERT INTO DONOR VALUES ('DID17','Xolani','Redo','0614553389','xredo@ymail.com');
INSERT INTO DONOR VALUES ('DID18','Tenny','Stars','0824228870','tenstars@true.com');
INSERT INTO DONOR VALUES ('DID19','Tiny','Rambo','0715554333','trambo@ymail.com');
INSERT INTO DONOR VALUES ('DID20','Yannick','Leons','0615554323','yleons@true.com');

INSERT INTO BIKE VALUES ('B001','BMX AX1','Road Bike','BMX');
INSERT INTO BIKE VALUES ('B002','Giant Domain 1','Road Bike','Giant');
INSERT INTO BIKE VALUES ('B003','Ascent 26In','Mountain Bike','Raleigh');
INSERT INTO BIKE VALUES ('B004','Canyon 6X','Kids Bike','Canyon');
INSERT INTO BIKE VALUES ('B005','Marvel','Gravel Road Bike','BMX');
INSERT INTO BIKE VALUES ('B006','Mountain 21 Speed','Mountain Bike','BMX');
INSERT INTO BIKE VALUES ('B007','Canyon Roadster','Road Bike','Canyon');
INSERT INTO BIKE VALUES ('B008','Legion 101','Hybrid Bike','BMX');
INSERT INTO BIKE VALUES ('B009','Madonna 9','Road Bike','Trek');
INSERT INTO BIKE VALUES ('B010','Comp 2022','Mountain Bike','Trek');
INSERT INTO BIKE VALUES ('B011','BMX AX15','Road Bike','BMX');


INSERT INTO DONATION VALUES (1,'DID11','B001',1500,'VOL101',DATE '2023-05-01');
INSERT INTO DONATION VALUES (2,'DID12','B002',2500,'VOL101',DATE '2023-05-03');
INSERT INTO DONATION VALUES (3,'DID13','B003',1000,'VOL103',DATE '2023-05-03');
INSERT INTO DONATION VALUES (4,'DID14','B004',1750,'VOL105',DATE '2023-05-05');
INSERT INTO DONATION VALUES (5,'DID15','B006',2000,'VOL105',DATE '2023-05-07');
INSERT INTO DONATION VALUES (6,'DID16','B007',1800,'VOL103',DATE '2023-05-09');
INSERT INTO DONATION VALUES (7,'DID17','B008',1500,'VOL105',DATE '2023-05-15');
INSERT INTO DONATION VALUES (8,'DID18','B009',1500,'VOL103',DATE '2023-05-19');
INSERT INTO DONATION VALUES (9,'DID20','B010',3500,'VOL103',DATE '2023-05-25');
INSERT INTO DONATION VALUES (10,'DID19','B011',2500,'VOL105',DATE '2023-05-30');

-- Display all columns and rows from VOLUNTEER
SELECT * FROM VOLUNTEER;
-- Display all columns and rows from DONOR
SELECT * FROM DONOR;
-- Display all columns and rows from BIKE
SELECT * FROM BIKE;
-- Display all columns and rows from DONATION
SELECT * FROM DONATION;
-- VOLUNTEER: full table 
SELECT * FROM VOLUNTEER;

-- VOLUNTEER: constraints 
-- DONOR: full table
SELECT * FROM DONOR;

-- VOLUNTEER: data 
SELECT * FROM VOLUNTEER;

-- VOLUNTEER: constraints
WITH cols AS (
  SELECT constraint_name,
         LISTAGG(column_name, ', ') WITHIN GROUP (ORDER BY position) AS columns
  FROM   user_cons_columns
  WHERE  table_name = 'VOLUNTEER'
  GROUP  BY constraint_name
)
SELECT
  c.constraint_name,
  CASE c.constraint_type
    WHEN 'P' THEN 'PRIMARY KEY'
    WHEN 'R' THEN 'FOREIGN KEY'
    WHEN 'U' THEN 'UNIQUE'
    WHEN 'C' THEN 'CHECK'
    ELSE c.constraint_type
  END AS constraint_type,
  cols.columns,
  c.search_condition_vc AS search_condition
FROM user_constraints c
LEFT JOIN cols ON cols.constraint_name = c.constraint_name
WHERE c.table_name = 'VOLUNTEER'
ORDER BY constraint_type, c.constraint_name;

-- DONOR: data
SELECT * FROM DONOR;

-- DONOR: constraints
WITH cols AS (
  SELECT constraint_name,
         LISTAGG(column_name, ', ') WITHIN GROUP (ORDER BY position) AS columns
  FROM   user_cons_columns
  WHERE  table_name = 'DONOR'
  GROUP  BY constraint_name
)
SELECT
  c.constraint_name,
  CASE c.constraint_type
    WHEN 'P' THEN 'PRIMARY KEY'
    WHEN 'R' THEN 'FOREIGN KEY'
    WHEN 'U' THEN 'UNIQUE'
    WHEN 'C' THEN 'CHECK'
    ELSE c.constraint_type
  END AS constraint_type,
  cols.columns,
  c.search_condition_vc AS search_condition
FROM user_constraints c
LEFT JOIN cols ON cols.constraint_name = c.constraint_name
WHERE c.table_name = 'DONOR'
ORDER BY constraint_type, c.constraint_name;

-- BIKE: data
SELECT * FROM BIKE;

-- BIKE: constraints
WITH cols AS (
  SELECT constraint_name,
         LISTAGG(column_name, ', ') WITHIN GROUP (ORDER BY position) AS columns
  FROM   user_cons_columns
  WHERE  table_name = 'BIKE'
  GROUP  BY constraint_name
)
SELECT
  c.constraint_name,
  CASE c.constraint_type
    WHEN 'P' THEN 'PRIMARY KEY'
    WHEN 'R' THEN 'FOREIGN KEY'
    WHEN 'U' THEN 'UNIQUE'
    WHEN 'C' THEN 'CHECK'
    ELSE c.constraint_type
  END AS constraint_type,
  cols.columns,
  c.search_condition_vc AS search_condition
FROM user_constraints c
LEFT JOIN cols ON cols.constraint_name = c.constraint_name
WHERE c.table_name = 'BIKE'
ORDER BY constraint_type, c.constraint_name;

-- DONATION: data
SELECT * FROM DONATION;

-- DONATION: constraints
WITH cols AS (
  SELECT constraint_name,
         LISTAGG(column_name, ', ') WITHIN GROUP (ORDER BY position) AS columns
  FROM   user_cons_columns
  WHERE  table_name = 'DONATION'
  GROUP  BY constraint_name
)
SELECT
  c.constraint_name,
  CASE c.constraint_type
    WHEN 'P' THEN 'PRIMARY KEY'
    WHEN 'R' THEN 'FOREIGN KEY'
    WHEN 'U' THEN 'UNIQUE'
    WHEN 'C' THEN 'CHECK'
    ELSE c.constraint_type
  END AS constraint_type,
  cols.columns,
  c.search_condition_vc AS search_condition
FROM user_constraints c
LEFT JOIN cols ON cols.constraint_name = c.constraint_name
WHERE c.table_name = 'DONATION'
ORDER BY constraint_type, c.constraint_name;

-- DONATION: FK targets (what each FK references)
SELECT
  c.constraint_name AS fk_name,
  r.table_name      AS references_table,
  LISTAGG(rc.column_name, ', ') WITHIN GROUP (ORDER BY rc.position) AS referenced_columns
FROM user_constraints c
JOIN user_constraints r
  ON r.constraint_name = c.r_constraint_name
JOIN user_cons_columns rc
  ON rc.constraint_name = r.constraint_name
WHERE c.table_name = 'DONATION'
  AND c.constraint_type = 'R'
GROUP BY c.constraint_name, r.table_name
ORDER BY fk_name;


-- Q2: Display donor ID, bike type, bike description, and value of all donations >1500

SELECT 
    d.DONOR_ID,
    b.BIKE_TYPE,
    b.DESCRIPTION AS BIKE_DESCRIPTION,
    d.VALUE AS BIKE_VALUE
FROM DONATION d
JOIN BIKE b
    ON d.BIKE_ID = b.BIKE_ID
WHERE d.VALUE > 1500
ORDER BY d.VALUE DESC;

-- Q3: Calculate VAT (15%)


WITH VAT_RATE AS (
    SELECT 0.15 AS VAT_CONST FROM DUAL
)
SELECT
    b.DESCRIPTION           AS "BIKE DESCRIPTION",
    b.MANUFACTURER          AS "BIKE MANUFACTURER",
    b.BIKE_TYPE             AS "BIKE TYPE",
    'R ' || TO_CHAR(d.VALUE, '9999')          AS "VALUE",
    'R ' || TO_CHAR(ROUND(d.VALUE * v.VAT_CONST, 0), '9999')  AS "VAT",
    'R ' || TO_CHAR(ROUND(d.VALUE * (1 + v.VAT_CONST), 0), '9999') AS "TOTAL AMNT"
FROM BIKE b
JOIN DONATION d
  ON b.BIKE_ID = d.BIKE_ID
JOIN VAT_RATE v
  ON 1 = 1
WHERE b.BIKE_TYPE = 'Road Bike'
ORDER BY b.DESCRIPTION;

-- Q4: Create view for donors assisted by VOL105
SELECT COUNT(*) AS cnt_vol105
FROM DONATION
WHERE UPPER(VOLUNTEER_ID) = 'VOL105';

CREATE OR REPLACE VIEW vwBikerus AS
SELECT
  (dn.DONOR_FNAME || ', ' || dn.DONOR_LNAME) AS DONOR_NAME,
  dn.CONTACT_NO                               AS CONTACT_NO,
  bk.BIKE_TYPE                                AS BIKE_TYPE,
  d.DONATION_DATE                             AS DONATION_DATE
FROM DONATION d
JOIN DONOR   dn ON dn.DONOR_ID = d.DONOR_ID
JOIN BIKE    bk ON bk.BIKE_ID  = d.BIKE_ID
WHERE UPPER(d.VOLUNTEER_ID) = 'VOL105';



-- Run the view
ALTER SESSION SET NLS_DATE_FORMAT = 'DD/MON/YY';

SELECT DONOR_NAME, CONTACT_NO, BIKE_TYPE, DONATION_DATE
FROM vwBikerus
ORDER BY DONATION_DATE;

-- The view helps make things simpler and safer for the company. It only shows the information that’s needed without giving access to the whole database. This keeps things secure and makes it easier for users who don’t know SQL to still get the right data.

-- Another big benefit is that it keeps everything consistent. The view is already set up with the correct joins and filters, so anyone who uses it will always get the same, correct results. It also saves time because you don’t have to rewrite the full query every time, you just select from the view instead.


SET SERVEROUTPUT ON

-- Q5: Stored Procedure - spDonorDetails
-- Prints donor info + all donations for that donor.
-- Includes exception handling for NO_DATA_FOUND, TOO_MANY_ROWS, and OTHERS.
CREATE OR REPLACE PROCEDURE spDonorDetails (
  p_donor_id IN DONOR.DONOR_ID%TYPE
) IS
  v_fname    DONOR.DONOR_FNAME%TYPE;
  v_lname    DONOR.DONOR_LNAME%TYPE;
  v_contact  DONOR.CONTACT_NO%TYPE;
  v_cnt      NUMBER;
BEGIN
  -- Get donor’s basic info (raises NO_DATA_FOUND if ID doesn’t exist)
  SELECT DONOR_FNAME, DONOR_LNAME, CONTACT_NO
  INTO   v_fname,     v_lname,     v_contact
  FROM   DONOR
  WHERE  DONOR_ID = p_donor_id;

  -- Count their donations
  SELECT COUNT(*)
  INTO   v_cnt
  FROM   DONATION
  WHERE  DONOR_ID = p_donor_id;

  -- Header
  DBMS_OUTPUT.PUT_LINE('===== DONOR DETAILS =====');
  DBMS_OUTPUT.PUT_LINE('Donor ID     : ' || p_donor_id);
  DBMS_OUTPUT.PUT_LINE('Name         : ' || v_fname || ' ' || v_lname);
  DBMS_OUTPUT.PUT_LINE('Contact No   : ' || v_contact);
  DBMS_OUTPUT.PUT_LINE('Donations    : ' || v_cnt);

  IF v_cnt = 0 THEN
    DBMS_OUTPUT.PUT_LINE('No donations found for this donor.');
  ELSE
    DBMS_OUTPUT.PUT_LINE('----- DONATION LIST -----');
    FOR r IN (
      SELECT d.DONATION_ID,
             b.DESCRIPTION AS BIKE_DESCRIPTION,
             b.BIKE_TYPE,
             d.VALUE,
             d.DONATION_DATE,
             d.VOLUNTEER_ID
      FROM   DONATION d
      JOIN   BIKE b ON b.BIKE_ID = d.BIKE_ID
      WHERE  d.DONOR_ID = p_donor_id
      ORDER  BY d.DONATION_DATE
    ) LOOP
      DBMS_OUTPUT.PUT_LINE(
        'Donation ' || r.DONATION_ID ||
        ' | ' || r.BIKE_DESCRIPTION || ' (' || r.BIKE_TYPE || ')' ||
        ' | Value: R ' || TO_CHAR(r.VALUE, 'FM999G999G990') ||
        ' | Date: ' || TO_CHAR(r.DONATION_DATE, 'DD-MON-YYYY') ||
        ' | Volunteer: ' || r.VOLUNTEER_ID
      );
    END LOOP;
  END IF;

EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Error: Donor ID "' || p_donor_id || '" does not exist.');
  WHEN TOO_MANY_ROWS THEN
    DBMS_OUTPUT.PUT_LINE('Error: Duplicate donor ID "' || p_donor_id || '" exists.');
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
END;
/

ALTER SESSION SET NLS_DATE_FORMAT = 'DD-MON-YYYY';

EXEC spDonorDetails('DID12');

EXEC spDonorDetails('DID19');

EXEC spDonorDetails('BADID'); -- used to show exception handling

SET SERVEROUTPUT ON

-- Q6: Function fnTotalDonation
-- Calculates total donation value for a given donor.
-- Includes exception handling.

CREATE OR REPLACE FUNCTION fnTotalDonation(
    p_donor_id IN DONATION.DONOR_ID%TYPE
)
RETURN NUMBER
IS
    v_total NUMBER := 0;
BEGIN
    -- Sum up all the values for this donor
    SELECT NVL(SUM(VALUE), 0)
    INTO v_total
    FROM DONATION
    WHERE DONOR_ID = p_donor_id;

    RETURN v_total;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No donation records found for donor ' || p_donor_id);
        RETURN 0;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
        RETURN 0;
END;
/

-- Q6 Step 3: Run and display function results
SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE('Total for donor DID12: ' || fnTotalDonation('DID12'));
    DBMS_OUTPUT.PUT_LINE('Total for donor DID19: ' || fnTotalDonation('DID19'));
    DBMS_OUTPUT.PUT_LINE('Total for invalid donor BADID: ' || fnTotalDonation('BADID'));
END;
/

SELECT 
    d.DONOR_ID,
    d.DONOR_FNAME || ' ' || d.DONOR_LNAME AS DONOR_NAME,
    fnTotalDonation(d.DONOR_ID) AS TOTAL_DONATED
FROM DONOR d
ORDER BY TOTAL_DONATED DESC;

SET SERVEROUTPUT ON

-- Q7: Status per bike using IF...ELSIF in PL/SQL
-- Rules:
--   0 to 1500       -> *
--   >1500 to 3000   -> **
--   >3000           -> ***

DECLARE
  CURSOR c_bikes IS
    SELECT b.BIKE_ID,
           b.BIKE_TYPE,
           b.MANUFACTURER,
           d.VALUE
    FROM   DONATION d
    JOIN   BIKE b ON b.BIKE_ID = d.BIKE_ID
    ORDER  BY b.BIKE_ID;

  v_status  VARCHAR2(3);
BEGIN
  FOR r IN c_bikes LOOP
    -- IF...ELSIF required by Q7
    IF r.VALUE BETWEEN 0 AND 1500 THEN
      v_status := '*';
    ELSIF r.VALUE > 3000 THEN
      v_status := '***';
    ELSE
      v_status := '**'; -- covers >1500 and <=3000
    END IF;

    -- Print in the exact block style shown in the brief
    DBMS_OUTPUT.PUT_LINE('BIKE ID:         ' || r.BIKE_ID);
    DBMS_OUTPUT.PUT_LINE('BIKE TYPE:       ' || r.BIKE_TYPE);
    DBMS_OUTPUT.PUT_LINE('BIKE MANUFACTURER: ' || r.MANUFACTURER);
    DBMS_OUTPUT.PUT_LINE('BIKE VALUE:      ' || r.VALUE);
    DBMS_OUTPUT.PUT_LINE('STATUS:          ' || v_status);
    DBMS_OUTPUT.PUT_LINE(''); -- blank line between bikes
  END LOOP;
END;
/


-- Q8: Status per bike using a CASE expression 

SELECT
  b.BIKE_ID        AS "BIKE_ID",
  b.BIKE_TYPE      AS "BIKE_TYPE",
  b.MANUFACTURER   AS "MANUFACTURER",
  d.VALUE          AS "VALUE",
  CASE
    WHEN d.VALUE BETWEEN 0 AND 1500 THEN '*'
    WHEN d.VALUE > 3000              THEN '***'
    ELSE                                '**'     -- covers >1500 and <=3000
  END             AS "STATUS"
FROM DONATION d
JOIN BIKE b
  ON b.BIKE_ID = d.BIKE_ID
ORDER BY b.BIKE_ID;

-- Q9.1: Prevent deletes from DONATION
CREATE OR REPLACE TRIGGER trg_donation_no_delete
BEFORE DELETE ON DONATION
FOR EACH ROW
BEGIN
  RAISE_APPLICATION_ERROR(-20001, 'Deletion from DONATION is not allowed.');
END;
/

-- Test: this should FAIL and show our custom error
DELETE FROM DONATION WHERE DONATION_ID = 1;

ROLLBACK;  -- just to be neat after the failed delete

-- Q9.2: Ensure updated VALUE is > 0
CREATE OR REPLACE TRIGGER trg_donation_check_value
BEFORE UPDATE OF VALUE ON DONATION
FOR EACH ROW
BEGIN
  IF :NEW.VALUE IS NULL OR :NEW.VALUE <= 0 THEN
    RAISE_APPLICATION_ERROR(-20002, 'Invalid VALUE. VALUE must be greater than 0.');
  END IF;
END;
/

-- FAILING update (should raise our error)
UPDATE DONATION
   SET VALUE = -10
 WHERE DONATION_ID = 2;

-- SUCCESS update (valid positive value)
UPDATE DONATION
   SET VALUE = VALUE + 10
 WHERE DONATION_ID = 2;

-- Optional: revert the change so your data stays as provided
ROLLBACK;










