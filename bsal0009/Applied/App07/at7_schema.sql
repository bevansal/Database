SET ECHO ON
SPOOL at7_schema_output.txt

/*
Databases Applied 7
applied7_schema.sql

student id: 34960686
student name: Bevan Saldanha
last modified date: 26/04/2026

*/

-- DDL for SALES model (using ALTER TABLE)
--

--
-- Place DROP commands at head of schema file
--
DROP TABLE salesrep CASCADE CONSTRAINTS PURGE;

DROP TABLE drug CASCADE CONSTRAINTS PURGE;

DROP TABLE salesrep_drug CASCADE CONSTRAINTS PURGE;

-- Create Tables
-- Here using both table and column constraints
--

CREATE TABLE salesrep (
    slsrep_id     NUMBER(3) NOT NULL,
    slsrep_name  VARCHAR2(50) NOT NULL,
    slsrep_mobile CHAR(10) NOT NULL
);

COMMENT ON COLUMN salesrep.slsrep_id IS
    'Sales reps id';

COMMENT ON COLUMN salesrep.slsrep_name IS
    'Sales reps name';

COMMENT ON COLUMN salesrep.slsrep_mobile IS
    'Sales reps mobile number';


/* SALESREP constraints here */
ALTER TABLE salesrep
ADD CONSTRAINT salesrep_pk 
PRIMARY KEY (slsrep_id);

ALTER TABLE salesrep 
ADD CONSTRAINT uq_slsrep_mobile 
UNIQUE (slsrep_mobile);

/* DRUG table */
CREATE TABLE drug (
    drug_code   CHAR(6) NOT NULL,
    drug_name   VARCHAR2(50),
    drug_pbs   CHAR(1) NOT NULL
);

COMMENT ON COLUMN drug.drug_code IS
    'Drug code';

COMMENT ON COLUMN drug.drug_name IS
    'Drug name';

COMMENT ON COLUMN drug.drug_pbs IS
    'Drug is either PBS or non-PBS';

/* DRUG constraints here */
ALTER TABLE drug
ADD CONSTRAINT drug_pk 
PRIMARY KEY (drug_code);

ALTER TABLE drug
ADD CONSTRAINT chk_drug_pbs
CHECK (drug_pbs IN ('Y', 'N'));

/* SALESREP_DRUG table */
CREATE TABLE salesrep_drug (
    drug_code     CHAR(6) NOT NULL,
    slsrep_id     NUMBER(3) NOT NULL,
    sd_date_assigned DATE NOT NULL
);

COMMENT ON COLUMN salesrep_drug.drug_code IS
    'Sales rep drug code';

COMMENT ON COLUMN salesrep_drug.slsrep_id IS
    'Sales rep id';

COMMENT ON COLUMN salesrep_drug.sd_date_assigned IS
    'sales rep drug date assigned';


/* SALESREP constraints here */
ALTER TABLE salesrep_drug
ADD CONSTRAINT salesrep_drug_pk
PRIMARY KEY (drug_code, slsrep_id);

ALTER TABLE salesrep_drug
ADD CONSTRAINT salesrep_drug_fk1
FOREIGN KEY (drug_code)
REFERENCES drug (drug_code);

ALTER TABLE salesrep_drug
ADD CONSTRAINT salesrep_drug_fk2
FOREIGN KEY (slsrep_id)
REFERENCES salesrep (slsrep_id);

SPOOL OFF
SET ECHO OFF